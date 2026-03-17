require_relative "visitor"

class Interpreter < Visitor
  attr_reader :variables

  def initialize
    @variables = {}
  end

  def visit_root(node)
    node.assignments.each { |assign| assign.accept(self) }
  end

  def visit_assign(node)
    rhs_value = node.rhs.accept(self)
    @variables[node.lhs.name] = rhs_value
  end

  def visit_if_stmt(node)
    condition_value = node.condition.accept(self)

    if condition_value
      node.then_branch.accept(self)
    elsif node.else_branch
      node.else_branch.accept(self)
    end
  end

  def visit_binary(node)
    lhs_val = node.lhs.accept(self)
    rhs_val = node.rhs.accept(self)

    case node.op
    when '+' then lhs_val + rhs_val
    when '-' then lhs_val - rhs_val
    when '*' then lhs_val * rhs_val
    when '/' then lhs_val / rhs_val
    when '<' then lhs_val < rhs_val
    else raise "Unknown operator: #{node.op}"
    end
  end

  def visit_unary(node)
    val = node.expr.accept(self)
    case node.op
    when '+' then +val
    when '-' then -val
    else raise "Unknown unary operator: #{node.op}"
    end
  end

  def visit_ident(node)
    @variables[node.name]
  end

  def visit_number(node)
    node.value
  end
end
