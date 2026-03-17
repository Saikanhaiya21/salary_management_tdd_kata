require 'rails_helper'

RSpec.describe "Metrics", type: :request do
  describe "GET /metrics/country/:country" do
    context "when employees exist for the country" do
      before do
        create(:employee, country: "India", salary: 100)
        create(:employee, country: "India", salary: 200)
        create(:employee, country: "India", salary: 300)
      end

      it "returns min, max and avg salary" do
        get "/metrics/country/India"

        json = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(json["min"]).to eq(100)
        expect(json["max"]).to eq(300)
        expect(json["avg"]).to eq(200.0)
      end
    end

    context "when no employees exist for the country" do
      it "returns nil values" do
        get "/metrics/country/USA"

        json = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(json["min"]).to be_nil
        expect(json["max"]).to be_nil
        expect(json["avg"]).to be_nil
      end
    end

    context "when salaries are decimals" do
      before do
        create(:employee, country: "India", salary: 100.5)
        create(:employee, country: "India", salary: 200.5)
      end

      it "calculates average correctly" do
        get "/metrics/country/India"

        json = JSON.parse(response.body)

        expect(json["avg"]).to eq(150.5)
      end
    end
  end

  describe "GET /metrics/job_title/:job_title" do
    context "when employees exist for the job title" do
      before do
        create(:employee, job_title: "Engineer", salary: 100)
        create(:employee, job_title: "Engineer", salary: 300)
        create(:employee, job_title: "Manager", salary: 500) # should not count
      end

      it "returns average salary for that job title" do
        get "/metrics/job_title/Engineer"

        json = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(json["avg"]).to eq(200.0)
      end
    end

    context "when no employees exist for the job title" do
      it "returns nil avg" do
        get "/metrics/job_title/Designer"

        json = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(json["avg"]).to be_nil
      end
    end
  end
end