
`timescale 1ns / 1ps

module digital_controller_tb;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

reg expected_output;
integer i;
integer errors;

digital_controller DUT (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    errors = 0;

    $display("CASE RESET ENABLE A B EXPECTED OBSERVED RESULT");

    for (i = 0; i < 16; i = i + 1) begin

        reset = (i / 8) % 2;
        enable = (i / 4) % 2;
        input_a = (i / 2) % 2;
        input_b = i % 2;

        if (i == 7)
            expected_output = 1;
        else
            expected_output = 0;

        #10;

        if (output_y === expected_output) begin
            $display("T%02d    %b     %b     %b  %b    %b        %b      PASS",
            i+1, reset, enable, input_a, input_b,
            expected_output, output_y);
        end
        else begin
            $display("T%02d    %b     %b     %b  %b    %b        %b      FAIL",
            i+1, reset, enable, input_a, input_b,
            expected_output, output_y);

            errors = errors + 1;
        end

    end

    $display("Total test cases = 16");
    $display("Failed test cases = %0d", errors);
    
// Test 17: Missing input
reset = 0;
enable = 1;
input_a = 1'bx;
input_b = 1;
#10;

if (output_y === 1'bx)
    $display("TEST 17: MISSING INPUT - PASS");
else
    $display("TEST 17: MISSING INPUT - FAIL");

// Test 18: Invalid input
reset = 0;
enable = 1;
input_a = 1;
input_b = 1'bz;
#10;

if (output_y === 1'bx)
    $display("TEST 18: INVALID INPUT - PASS");
else
    $display("TEST 18: INVALID INPUT - FAIL");

$finish;

end

endmodule
