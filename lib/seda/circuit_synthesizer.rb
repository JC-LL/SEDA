module Seda
  class Synthesizer
    include InfoDisplay
    def initialize
      @ports={} # memorize ports created. "a"---> Input.new("a")
    end

    def synthesize circuit_name,equations
      info 1,"circuit synthesis"
      @circuit=Circuit.new(circuit_name)
      equations.each do |equation|
        output_name=equation.lhs.name
        @circuit << output=Output.new(output_name)
        expr_port=synthesize_rec(equation.rhs)
        expr_port.connect_to(output)
      end
      info 2,"circuit synthesis done."
      return @circuit
    end

    def synthesize_rec expr
      # generate correct gate
      case var=parenth=expr
      when Expr::Var #math
        vname=var.name
        unless input=@ports[vname]
          @ports[vname]=input=Input.new(vname)
          @circuit << input
        end
        return input
      when Expr::Id
        gate=Gtech::Buf.new
      when Expr::Not
        gate=Gtech::Not.new
      when Expr::And
        gate=Gtech::And2.new
      when Expr::Or
        gate=Gtech::Or2.new
      when Expr::Nand
        gate=Gtech::Nand2.new
      when Expr::Nor
        gate=Gtech::Nor2.new
      when Expr::Xor
        gate=Gtech::Xor2.new
      when Expr::Parenth
        return synthesize_rec(parenth.expr)
      end

      @circuit << gate

      # generate subexpr gates and connect appropriately
      case gate
      when Gate1
        subexpr_port=synthesize_rec(expr.expr)
        subexpr_port.connect_to(gate.get_port_named("e"))
      when Gate2 # Or2 < Gate2
        lhs_port=synthesize_rec(expr.lhs)
        rhs_port=synthesize_rec(expr.rhs)
        lhs_port.connect_to(gate.get_port_named("e1"))
        rhs_port.connect_to(gate.get_port_named("e2"))
      end
      return output=gate.get_port_named("f")
    end
  end
end
