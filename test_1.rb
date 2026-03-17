require_relative "meta_model"
require_relative "pretty_printer"
require_relative "interpreter"

# Build AST: x = 5; y = -x + 10
ast = Root.new([
  Assign.new(Ident.new('x'), Number.new(5)),
  Assign.new(Ident.new('y'),
    Binary.new(
      Unary.new('-', Ident.new('x')),
      '+',
      Number.new(10)
    )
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
