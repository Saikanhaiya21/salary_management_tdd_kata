class SalaryCalculator
  TDS_RATES = {
    'India' => 0.10,
    'United States' => 0.12
  }.freeze

  def initialize(employee)
    @employee = employee
  end

  def call
    gross = @employee.salary
    tax_rate = TDS_RATES[@employee.country] || 0.0
    deductions = gross * tax_rate
    net_salary = gross - deductions

    {
      employee_id: @employee.id,
      gross_salary: gross.to_f,
      deductions: deductions.to_f,
      net_salary: net_salary.to_f,
      country: @employee.country
    }
  end
end