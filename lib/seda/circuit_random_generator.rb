module Seda
  class RandomCircuitGenerator
    include InfoDisplay
    def generate params={}
      circuit_name=params[:name]
      info 0,"generating circuit '#{circuit_name}' with parameters : #{params}"
      equations = Expr::RandomEquationGenerator.new.generate(params)
      circuit   = Synthesizer.new.synthesize(circuit_name,equations)
    end
  end
end
