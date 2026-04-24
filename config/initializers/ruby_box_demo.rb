if ENV["RUBY_BOX"] == "1"
  BOX_A = Ruby::Box.new
  BOX_B = Ruby::Box.new

  BOX_A.eval <<~RUBY
    class String
      def upcase
        "String.upcaseメソッドを破壊！(｣^o^)｣_▁▂▃▅▆▇█▓▒"
      end
    end
  RUBY
end
