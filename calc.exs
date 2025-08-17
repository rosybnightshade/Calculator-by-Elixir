defmodule Calculator do
  def calc(num1, op, num2) do
    case op do
      "+" ->
        num1 + num2
      "-" ->
        num1 - num2
      "*" ->
        num1 * num2
      "/" ->
        if(num2 == 0) do
          "You cannot divide by zero"
        else
          div(num1, num2)
        end # if num == 0
      _ ->
        "Invalid op"
      end #case op
  end #calc

  IO.puts("~~~Elixir Calc~~~")
  IO.puts("You may use: +, -, *, /")

  def run do

  num1 =
    IO.gets("Enter your first number: ")
    |> String.trim()
    |> parse_number()

  op =
    IO.gets("Enter your operator: ")
    |> String.trim()

  num2 =
    IO.gets("Enter your second number: ")
    |> String.trim()
    |> parse_number()

  result =
    Calculator.calc(num1, op, num2)
    |> Float.round(2)
  IO.puts("Result = #{result}")
  end #run

  defp parse_number(str) do
    case Float.parse(str) do
      {num, ""} -> num
      _ ->
        case Integer.parse(str) do
          {num, ""} -> num
          _ ->
            IO.puts("Invalid number: #{str}")
        end
    end
  end
end #module Calculator

Calculator.run()
