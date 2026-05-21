require_relative "../lib/seda"
params={
  :name => "test_1",
  :nb_outputs => 3,
  :nb_inputs => 4,
  :max_depth => 4,
}

generator=Seda::RandomCircuitGenerator.new
circuit=generator.generate(params)
vhdl=Seda::VHDLGenerator.new.generate(circuit)
