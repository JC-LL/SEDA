module Seda
  module Expr

    Token=Struct.new(:kind,:val)

    # IMPORTANT :
    # in the input language, all expression are parenthesized
    # for precedence disambiguisation

    class Parser
      def parse assignment_str
        puts "=> parsing #{assignment_str}"
        tokenize(assignment_str)
        parse_assign() # return AST Assignment object
      end

      def tokenize src
        src.downcase!
        @tokens=[]
        while src.size!=0
          case src
          when /\A\s/
          when /\A(or|and|nor|nand|xor|not|id)/
            @tokens << Token.new($&.to_sym,$&)
          when /\A[a-z][a-z0-9_]*/
            @tokens << Token.new(:ident,$&)
          when /\A\(/
            @tokens << Token.new(:lparen,$&)
          when /\A\)/
            @tokens << Token.new(:rparen,$&)
          when /\A\=/
            @tokens << Token.new(:assign,$&)
          else
            raise "lexical error"
          end
          src.delete_prefix!($&)
        end
        #pp @tokens
      end

      def show_next
        @tokens.first
      end

      def accept_it
        @tokens.shift
      end

      def expect kind
        if actual=show_next.kind==kind
          accept_it
        else
          raise "Syntax error : expecting #{kind}. Got #{show_next.kind}"
        end
      end

      def parse_assign
        lhs=expect(:ident).val
        expect(:assign)
        rhs=parse_expression()
        Assignment.new(Var.new(lhs),rhs)
      end

      def parse_expression
        case show_next.kind
        when :lparen
          return parse_parenth()
        when :not
          return parse_not()
        when :ident
          lhs=accept_it
          lhs=Var.new(lhs.val)
          if show_next && [:and,:or,:nand,:nor,:xor].include?(show_next.kind)
            op=accept_it()
            rhs=parse_expression()
            klass_name=op.kind.to_s.capitalize
            return expr=Seda::Expr.const_get(klass_name).new(lhs,rhs)
          else
            return lhs
          end
        end
      end

      def parse_not
        expect :not
        e=parse_expression()
        return Not.new(e)
      end

      def parse_parenth
        expect :lparen
        e=parse_expression()
        expect :rparen
        return Parenth.new(e)
      end
    end
  end
end
