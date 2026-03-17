require 'rails_helper'

RSpec.describe "Employees", type: :request do
  let!(:employees) { create_list(:employee, 3) }
  let(:employee_id) { employees.first.id }

  describe "GET /employees" do
    it "returns all employees" do
      get "/employees"

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(3)
    end
  end

  describe "GET /employees/:id" do
    it "returns the employee" do
      get "/employees/#{employee_id}"

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["id"]).to eq(employee_id)
    end

    it "returns 404 if not found" do
      get "/employees/999999"

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "POST /employees" do
    let(:valid_params) do
      {
        employee: {
          full_name: "John Doe",
          job_title: "Engineer",
          country: "India",
          salary: 1000
        }
      }
    end

    it "creates an employee" do
      expect {
        post "/employees", params: valid_params
      }.to change(Employee, :count).by(1)

      expect(response).to have_http_status(:created)
    end

    it "returns errors for invalid input" do
      post "/employees", params: { employee: { full_name: nil } }

      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe "PUT /employees/:id" do
    it "updates the employee" do
      put "/employees/#{employee_id}", params: {
        employee: { full_name: "Updated Name" }
      }

      expect(response).to have_http_status(:ok)
      expect(Employee.find(employee_id).full_name).to eq("Updated Name")
    end

    it "returns errors for invalid update" do
      put "/employees/#{employee_id}", params: {
        employee: { salary: -100 }
      }

      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe "DELETE /employees/:id" do
    it "deletes the employee" do
      expect {
        delete "/employees/#{employee_id}"
      }.to change(Employee, :count).by(-1)

      expect(response).to have_http_status(:no_content)
    end
  end

  describe "GET /employees/:id/calculate_salary" do
    it "calculates salary for India" do
      employee = create(:employee, country: "India", salary: 1000)

      get "/employees/#{employee.id}/calculate_salary"

      json = JSON.parse(response.body)

      expect(response).to have_http_status(:ok)
      expect(json["employee_id"]).to eq(employee.id)
      expect(json["gross_salary"]).to eq(1000.0)
      expect(json["deductions"]).to eq(100.0)
      expect(json["net_salary"]).to eq(900.0)
      expect(json["country"]).to eq("India")
    end

    it "calculates salary for United States" do
      employee = create(:employee, country: "United States", salary: 1000)

      get "/employees/#{employee.id}/calculate_salary"

      json = JSON.parse(response.body)

      expect(json["deductions"]).to eq(120.0)
      expect(json["net_salary"]).to eq(880.0)
    end

    it "applies no deductions for other countries" do
      employee = create(:employee, country: "Germany", salary: 1000)

      get "/employees/#{employee.id}/calculate_salary"

      json = JSON.parse(response.body)

      expect(json["deductions"]).to eq(0.0)
      expect(json["net_salary"]).to eq(1000.0)
    end

    it "returns 404 if employee not found" do
      get "/employees/999999/calculate_salary"

      expect(response).to have_http_status(:not_found)
    end
  end
end
