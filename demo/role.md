# Role

A role is played by an object. Whatever the role doesn't define itself
is sent on to that object, the player.

    class Greeter
      def name
        "World"
      end

      def greet(greeting: "Hello")
        "#{greeting}, #{name}!"
      end
    end

    class LoudRole < DCI::Role
      def shout
        greet(greeting: "HEY").upcase
      end
    end

    role = LoudRole.new(Greeter.new)

The role has its own methods, which call the player's as if they were
its own.

    role.shout  #=> "HEY, WORLD!"

The player's methods can be called on the role too, keyword arguments
and all.

    role.name                     #=> "World"
    role.greet(greeting: "Howdy") #=> "Howdy, World!"

So a role responds to whatever its player responds to.

    role.respond_to?(:shout)  #=> true
    role.respond_to?(:name)   #=> true
    role.respond_to?(:nope)   #=> false

And a method neither of them has is a NoMethodError, as usual.

    expect NoMethodError do
      role.nope
    end
