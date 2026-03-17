require_relative "visitor"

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

  def visit_if_stmt(node)
    @output << "#{' ' * @indent}If Statement:"
    @indent += 2

    @output << "#{' ' * @indent}Condition:"
    @indent += 2
    node.condition.accept(self)
    @indent -= 2

    @output << "#{' ' * @indent}Then:"
    @indent += 2
    node.then_branch.accept(self)
    @indent -= 2

    if node.else_branch
      @output << "#{' ' * @indent}Else:"
      @indent += 2
      node.else_branch.accept(self)
      @indent -= 2
    end

    @indent -= 2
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
