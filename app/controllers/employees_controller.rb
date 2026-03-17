class EmployeesController < ApplicationController
  before_action :set_employee, only: %i[show update destroy calculate_salary]

	def index
    render json: Employee.all
  end

	def show
    render json: @employee
  end

	def create
    employee = Employee.new(employee_params)
    if employee.save
      render json: employee, status: :created
    else
      render json: { errors: employee.errors }, status: :unprocessable_content
    end
  end

	def update
    if @employee.update(employee_params)
      render json: @employee
    else
      render json: { errors: @employee.errors }, status: :unprocessable_content
    end
  end

  def destroy
    @employee.destroy
    head :no_content
  end

	def calculate_salary
		result = SalaryCalculator.new(@employee).call
		render json: result
	end

  private

  def set_employee
    @employee = Employee.find(params[:id])
  end

	def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
