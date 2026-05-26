class scoreboard;

    function void check(bit expected,
                        bit actual);

        if(expected == actual)

            $display("SCOREBOARD PASS | Expected = %b Actual = %b | Time = %0t",
                      expected, actual, $time);

        else

            $display("SCOREBOARD FAIL | Expected = %b Actual = %b | Time = %0t",
                      expected, actual, $time);

    endfunction

endclass