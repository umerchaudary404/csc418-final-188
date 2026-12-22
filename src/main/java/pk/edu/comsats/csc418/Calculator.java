package pk.edu.comsats.csc418;

public class Calculator {

    /** Personal parameters for N = 188: K = (188 mod 9) + 2 = 10, C = 188 mod 13 = 6. */
    public static final int K = 10;
    public static final int C = 6;

    public int add(int a, int b) {
        return a + b;
    }

    public int subtract(int a, int b) {
        return a - b;
    }

    public int multiply(int a, int b) {
        return a * b;
    }

    public int divide(int a, int b) {
        if (b == 0) {
            throw new IllegalArgumentException("Cannot divide by zero");
        }
        return a / b;
    }

    /** Personal formula: score(x) = x * K + C = 10x + 6. */
    public int score(int x) {
        return x * K + C;
    }
}
