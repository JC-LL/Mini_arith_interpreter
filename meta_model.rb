# AST Nodes
class Node
  def accept(visitor)
    visitor.visit(self)
  end
end

class Root < Node
  attr_reader :assignments

  def initialize(assignments)
    @assignments = assignments
  end

  def accept(visitor)
    visitor.visit_root(self)
  end
end

class Assign < Node
  attr_reader :lhs, :rhs

  def initialize(lhs, rhs)
    @lhs = lhs
    @rhs = rhs
  end

  def accept(visitor)
    visitor.visit_assign(self)
  end
end

class IfStmt < Node
  attr_reader :condition, :then_branch, :else_branch

  def initialize(condition, then_branch, else_branch = nil)
    @condition = condition
    @then_branch = then_branch
    @else_branch = else_branch
  end

  def accept(visitor)
    visitor.visit_if_stmt(self)
  end
end

class Binary < Node
  attr_reader :lhs, :op, :rhs

  def initialize(lhs, op, rhs)
    @lhs = lhs
    @op = op
    @rhs = rhs
  end

  def accept(visitor)
    visitor.visit_binary(self)
  end
end

class Unary < Node
  attr_reader :op, :expr

  def initialize(op, expr)
    @op = op
    @expr = expr
  end

  def accept(visitor)
    visitor.visit_unary(self)
  end
end

class Ident < Node
  attr_reader :name

  def initialize(name)
    @name = name
  end

  def accept(visitor)
    visitor.visit_ident(self)
  end
end

class Number < Node
  attr_reader :value

  def initialize(value)
    @value = value
  end

  def accept(visitor)
    visitor.visit_number(self)
  end
end

# Example usage
if __FILE__ == $0
  # Build AST: x = 5; y = -x + 10
  pp ast = Root.new([
    Assign.new(Ident.new('x'), Number.new(5)),
    Assign.new(Ident.new('y'),
      Binary.new(
        Unary.new('-', Ident.new('x')),
        '+',
        Number.new(10)
      )
    )
  ])
end
