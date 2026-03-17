require 'rails_helper'

RSpec.describe Employee, type: :model do
  it "is valid with valid attributes" do
    expect(build(:employee)).to be_valid
  end

  it "is invalid without full_name" do
    expect(build(:employee, full_name: nil)).not_to be_valid
  end

  it "is invalid without job_title" do
    expect(build(:employee, job_title: nil)).not_to be_valid
  end

  it "is invalid without country" do
    expect(build(:employee, country: nil)).not_to be_valid
  end

  it "is invalid without salary" do
    expect(build(:employee, salary: nil)).not_to be_valid
  end

  it "is invalid with negative salary" do
    employee = build(:employee, salary: -100)

    expect(employee).not_to be_valid
    expect(employee.errors[:salary]).to include("must be greater than or equal to 0")
  end

  it "is valid with zero salary" do
    employee = build(:employee, salary: 0)

    expect(employee).to be_valid
  end

  it "is invalid with non-numeric salary" do
    employee = build(:employee, salary: "abc")

    expect(employee).not_to be_valid
  end
end
