module Seda
  class Port
    attr_accessor :name
    attr_accessor :source
    attr_accessor :sinks
    attr_accessor :circuit # to which circui I belong

    def initialize name
      @name=name
      @source=nil
      @sinks=[]
    end

    def connect_to sink
      @sinks << sink
      sink.source=self
    end
  end

  class Input < Port
  end

  class Output < Port
  end

  class Circuit
    attr_accessor :instance_name
    attr_accessor :inputs,:outputs
    attr_accessor :components
    @@id=-1

    def initialize instance_name=nil
      @@id+=1
      @instance_name=instance_name || "u#{@@id}"
      @inputs=[]
      @outputs=[]
      @components=[]
    end

    def name
      self.class.name.split("::").last.downcase
    end

    def <<(e)
      case e
      when Input
        @inputs << e
        e.circuit=self
      when Output
        @outputs << e
        e.circuit=self
      when Circuit
        @components << e
      end
    end

    def ports
      [@inputs,@outputs].flatten
    end

    def get_port_named name
      ports.find{|port| port.name==name}
    end
  end

  class Gate1 < Circuit
    def initialize instance_name=nil
      super(instance_name)
      @inputs << Input.new("e")
      @outputs << Output.new("f")
    end
  end

  class Gate2 < Circuit
    def initialize instance_name=nil
      super(instance_name)
      @inputs << Input.new("e1")
      @inputs << Input.new("e2")
      @outputs << Output.new("f")
    end
  end

end
