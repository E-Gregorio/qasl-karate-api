package booking;

import com.intuit.karate.junit5.Karate;

class BookingRunnerTest {

    // Runs only booking.feature (the mock feature is started from within it,
    // it is not executed as a test on its own).
    @Karate.Test
    Karate testBooking() {
        return Karate.run("classpath:booking/booking.feature");
    }
}
