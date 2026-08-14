`timescale 1ns/1ps

module or_gate_tb;

    reg A;
    reg B;
    wire Y;

    // Instantiate OR gate
    or_gate uut (
        .A(A),
        .B(B),
        .Y(Y)
    );

    initial begin

        // Create waveform file
        $dumpfile("or_gate.vcd");
        $dumpvars(0, or_gate_tb);

        $display("A B | Y");
        $display("--------");

        // Test case 1
        A = 0;
        B = 0;
        #10;
        $display("%b %b | %b", A, B, Y);

        // Test case 2
        A = 0;
        B = 1;
        #10;
        $display("%b %b | %b", A, B, Y);

        // Test case 3
        A = 1;
        B = 0;
        #10;
        $display("%b %b | %b", A, B, Y);

        // Test case 4
        A = 1;
        B = 1;
        #10;
        $display("%b %b | %b", A, B, Y);

        $finish;
    end

endmodule