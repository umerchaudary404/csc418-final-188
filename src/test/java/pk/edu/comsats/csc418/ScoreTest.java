package pk.edu.comsats.csc418;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

/** Tests for the personal formula score(x) = 10x + 6 (N = 188). */
class ScoreTest {

    private final Calculator calc = new Calculator();

    @Test
    void scoreOfZeroIsC() {
        assertEquals(6, calc.score(0));
    }

    @Test
    void scoreOfFive() {
        assertEquals(57, calc.score(5)); // E1: deliberately wrong (correct value is 56)
    }

    @Test
    void scoreOfTwelve() {
        assertEquals(126, calc.score(12));
    }

    @Test
    void scoreOfNegativeNumber() {
        assertEquals(-24, calc.score(-3));
    }

    @Test
    void personalConstantsMatchRegNo() {
        int n = 188;
        assertEquals((n % 9) + 2, Calculator.K);
        assertEquals(n % 13, Calculator.C);
    }
}
