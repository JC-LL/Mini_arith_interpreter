
# Visitor interface
class Visitor
  def visit_root(node)
    raise NotImplementedError
  end

  def visit_assign(node)
    raise NotImplementedError
  end

  def visit_binary(node)
    raise NotImplementedError
  end

  def visit_unary(node)
    raise NotImplementedError
  end

  def visit_ident(node)
    raise NotImplementedError
  end

  def visit_number(node)
    raise NotImplementedError
  end
end

# Concrete Visitor 1: Pretty Printer
class PrettyPrinter < Visitor
  def initialize
    @output = []
    @indent = 0
  end

  def visit_root(node)
    @output << "Program:"
    @indent += 2
    node.assignments.each { |assign| assign.accept(self) }
    @indent -= 2
  end

  def visit_assign(node)
    @output << "#{' ' * @indent}Assignment:"
    @indent += 2
    @output << "#{' ' * @indent}LHS:"
    @indent += 2
    node.lhs.accept(self)
    @indent -= 2
    @output << "#{' ' * @indent}RHS:"
    @indent += 2
    node.rhs.accept(self)
    @indent -= 4
  end

  def visit_binary(node)
    @output << "#{' ' * @indent}BinaryOp: #{node.op}"
    @indent += 2
    @output << "#{' ' * @indent}Left:"
    @indent += 2
    node.lhs.accept(self)
    @indent -= 2
    @output << "#{' ' * @indent}Right:"
    @indent += 2
    node.rhs.accept(self)
    @indent -= 4
  end

  def visit_unary(node)
    @output << "#{' ' * @indent}UnaryOp: #{node.op}"
    @indent += 2
    node.expr.accept(self)
    @indent -= 2
  end

  def visit_ident(node)
    @output << "#{' ' * @indent}Identifier: #{node.name}"
  end

  def visit_number(node)
    @output << "#{' ' * @indent}Number: #{node.value}"
  end

  def result
    @output.join("\n")
  end
end

# Concrete Visitor 2: Interpreter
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

  def visit_binary(node)
    lhs_val = node.lhs.accept(self)
    rhs_val = node.rhs.accept(self)

    case node.op
    when '+' then lhs_val + rhs_val
    when '-' then lhs_val - rhs_val
    when '*' then lhs_val * rhs_val
    when '/' then lhs_val / rhs_val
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
