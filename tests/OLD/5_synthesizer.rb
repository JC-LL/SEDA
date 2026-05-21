require_relative "../lib/seda"
include Seda::Expr

Synthesizer.new.synthesize [
   "y1 = a and c",
   "y2 = a xor c",
   "y3 = (a nand (c or a))",
]
