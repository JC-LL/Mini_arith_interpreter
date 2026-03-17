require_relative "meta_model"
require_relative "pretty_printer"
require_relative "interpreter"

#=========================================
#  val = 7;
#  x   = 5;
#  y = -x + 13;
#  if x < y then
#     val = 17 + val
#   else
#     val = x * 12
#  end
#=========================================

ast = Root.new([
  Assign.new(Ident.new('val'), Number.new(7)),
  Assign.new(Ident.new('x'), Number.new(5)),
  Assign.new(Ident.new('y'),
    Binary.new(Unary.new('-', Ident.new('x')),'+',Number.new(13))
  ),
  IfStmt.new(
    Binary.new(Ident.new('x'), '<', Ident.new('y')),
    Assign.new(Ident.new('val'), Binary.new(Number.new(17),'+',Ident.new('val'))),
    Assign.new(Ident.new('val'), Binary.new(Ident.new('x'),'*',Number.new(12))),
  )
])

# Use Pretty Printer visitor
puts "=== AST Structure ==="
printer = PrettyPrinter.new
ast.accept(printer)
puts printer.result

# Use Interpreter visitor
puts "\n=== Interpretation ==="
interpreter = Interpreter.new
ast.accept(interpreter)
interpreter.variables.each do |name, value|
  puts "#{name} = #{value}"
end
