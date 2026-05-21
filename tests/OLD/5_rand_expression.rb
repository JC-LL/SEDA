require_relative "../lib/seda"

puts "Salma-EDA : random circuit generator"

# random expression avec 4 variables : e0,e1,e2,e3
vars=4.times.map{|i| Seda::Expr::Var.new("e#{i}")}
generator=Seda::Expr::RandomGenerator.new(nb_exprs=2,vars,depth=4)
exprs=generator.generate
puts exprs.map{|e| e.to_s}

synthesizer=Seda::Expr::Synthesizer.new
# example for synthesizing expressions only
exprs.each do |expr|
  synthesizer.synthesize_expr(expr)
end
