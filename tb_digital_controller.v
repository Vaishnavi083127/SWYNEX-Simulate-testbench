
`timescale 1ns/1ps

module tb_digital_controller;

    reg clk;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire y;

    integer total;
    integer errors;

    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Apply input and check output
    task apply_and_check;
        input integer id;
        input r, e, a, b, expected;
        begin
            @(negedge clk);

            reset   = r;
            enable  = e;
            input_a = a;
            input_b = b;

            @(posedge clk);
            #1;

            total = total + 1;

            if (y === expected) begin
                $display("PASS: T%02d reset=%b enable=%b A=%b B=%b Y=%b",
                         id, r, e, a, b, y);
            end
            else begin
                errors = errors + 1;
                $display("FAIL: T%02d expected=%b observed=%b",
                         id, expected, y);
            end
        end
    endtask

    initial begin

        total = 0;
        errors = 0;

        reset   = 1'b1;
        enable  = 1'b0;
        input_a = 1'b0;
        input_b = 1'b0;

        $dumpfile("digital_controller.vcd");
        $dumpvars(0, tb_digital_controller);

        // Initial reset
        repeat (2) @(posedge clk);
        #1;

        @(negedge clk);
        reset = 1'b0;

        // SWYNEX Practice Data: T01 to T16

        apply_and_check(1,  0,0,0,0,0);
        apply_and_check(2,  0,0,0,1,0);
        apply_and_check(3,  0,0,1,0,0);
        apply_and_check(4,  0,0,1,1,0);

        apply_and_check(5,  0,1,0,0,0);
        apply_and_check(6,  0,1,0,1,0);
        apply_and_check(7,  0,1,1,0,0);
        apply_and_check(8,  0,1,1,1,1);

        apply_and_check(9,  1,0,0,0,0);
        apply_and_check(10, 1,0,0,1,0);
        apply_and_check(11, 1,0,1,0,0);
        apply_and_check(12, 1,0,1,1,0);

        apply_and_check(13, 1,1,0,0,0);
        apply_and_check(14, 1,1,0,1,0);
        apply_and_check(15, 1,1,1,0,0);
        apply_and_check(16, 1,1,1,1,0);

        $display("--------------------------------");
        $display("TOTAL TESTS : %0d", total);
        $display("ERRORS      : %0d", errors);

        if (errors == 0)
            $display("ALL_TESTS_PASSED");
        else
            $display("SOME_TESTS_FAILED");

        $display("--------------------------------");

        #10;
        $finish;
    end

endmodule
