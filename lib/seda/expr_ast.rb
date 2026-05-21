module Seda
  module Expr
    class Var
      attr_accessor :name
      def initialize name
        @name=name
      end

      def to_s
        name
      end
    end

    # y = a or (a and b)
    # y = (not a) and (id b)
    class Equation
      attr_accessor :lhs,:rhs
      def initialize lhs,rhs
        @lhs,@rhs = lhs,rhs
      end

      def to_s
        "#{lhs.to_s} = #{rhs.to_s}"
      end
    end

    class Parenth
      attr_accessor :expr
      def initialize expr
        @expr=expr
      end

      def to_s
        "(#{expr.to_s})"
      end
    end

    class Binary
      attr_accessor :lhs,:op,:rhs
      def initialize lhs,op,rhs
        @lhs,@op,@rhs = lhs,op,rhs
      end

      def to_s
        "(#{lhs.to_s} #{op} #{rhs.to_s})"
      end
    end

    class Unary
      attr_accessor :op,:expr
      def initialize op,expr
        @op,@expr=op,expr
      end

      def to_s
        "(#{op} #{expr.to_s})"
      end
    end

    class Id < Unary
      def initialize expr
        super(:id,expr)
      end
    end

    class Not < Unary
      def initialize expr
        super(:not,expr)
      end
    end

    class Or < Binary
      def initialize lhs,rhs
        super(lhs,:or,rhs)
      end
    end

    class And < Binary
      def initialize lhs,rhs
        super(lhs,:and,rhs)
      end
    end

    class Nand < Binary
      def initialize lhs,rhs
        super(lhs,:nand,rhs)
      end
    end

    class Xor < Binary
      def initialize lhs,rhs
        super(lhs,:xor,rhs)
      end
    end

    class Nor < Binary
      def initialize lhs,rhs
        super(lhs,:nor,rhs)
      end
    end
  end
end
