module Seda
  module Expr
    class RandomEquationGenerator
      include InfoDisplay

      def generate params
        info 1,"generating random equations"
        @vars=params[:nb_inputs].times.map{|i| Var.new("e#{i}")}
        exprs=params[:nb_outputs].times.map{|i| gen_expr(params[:max_depth])}
        equations=exprs.map.with_index{|expr,i| Equation.new(Var.new("y#{i}"),expr)}
      end

      EXPR_KIND={
        1 => [Expr::Id,Expr::Not],
        2 => [Expr::And,Expr::Or,Expr::Xor,Expr::Nand,Expr::Nor]
      }

      def gen_expr depth
        if depth==0
          return @vars.sample #random pick
        else
          arity=[1,2].sample #random pick
          klass=EXPR_KIND[arity].sample #random pick
          subexprs=[]
          subexprs << gen_expr(depth-1)
          subexprs << gen_expr(depth-1) if arity==2
          return klass.new(*subexprs)
        end
      end
    end
  end
end
