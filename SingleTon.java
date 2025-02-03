Different Singleton Implementations
1. Eager Initialization
The instance is created at the time of class loading.


public class Singleton {
    private static final Singleton instance = new Singleton();

    // Private constructor
    private Singleton() {}

    public static Singleton getInstance() {
        return instance;
    }
}
Pros:

Simple and easy to implement.
No synchronization overhead.
Cons:

The instance is created even if it's not used.
2. Lazy Initialization
The instance is created only when it is required.

java

public class Singleton {
    private static Singleton instance;

    // Private constructor
    private Singleton() {}

    public static Singleton getInstance() {
        if (instance == null) {
            instance = new Singleton();
        }
        return instance;
    }
}
Pros:

The instance is created only when needed.
Cons:

Not thread-safe.
3. Thread-Safe Singleton
Ensures that the instance is created safely in multi-threaded environments using synchronization.

3.1 Using synchronized Keyword

public class Singleton {
    private static Singleton instance;

    // Private constructor
    private Singleton() {}

    public static synchronized Singleton getInstance() {
        if (instance == null) {
            instance = new Singleton();
        }
        return instance;
    }
}
Cons:

Synchronization makes it slower due to performance overhead.
3.2 Double-Checked Locking
Minimizes synchronization overhead while maintaining thread safety.


public class Singleton {
    private static volatile Singleton instance;

    // Private constructor
    private Singleton() {}

    public static Singleton getInstance() {
        if (instance == null) {
            synchronized (Singleton.class) {
                if (instance == null) {
                    instance = new Singleton();
                }
            }
        }
        return instance;
    }
}
Pros:

Thread-safe.
High performance.
4. Bill Pugh Singleton
This is the most efficient and widely used approach. The instance is created when the static inner class is loaded.

java
Copy
Edit
public class Singleton {

    private Singleton() {}

    private static class SingletonHelper {
        private static final Singleton INSTANCE = new Singleton();
    }

    public static Singleton getInstance() {
        return SingletonHelper.INSTANCE;
    }
}
Pros:

Thread-safe.
Efficient and simple.
5. Enum Singleton
The easiest way to implement a Singleton in Java, as Java ensures thread safety and serialization for enums.

java
Copy
Edit
public enum Singleton {
    INSTANCE;

    public void doSomething() {
        System.out.println("Singleton using Enum");
    }
}


