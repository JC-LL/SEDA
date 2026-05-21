module Seda
  module Expr
    class Synthesizer
      def synthesize ary_of_assignment_str
        puts "synthesizing #{ary_of_assignment_str}"
        parser=Parser.new
        ary_of_assignment_str.each do |assign_str|
          assign=parser.parse(assign_str)
          lhs_port=synthesize_expr(assign.rhs)
          output=Output.new(assign.lhs.name)
          lhs_port.connect_to(output)
        end
      end
    end
  end
end
