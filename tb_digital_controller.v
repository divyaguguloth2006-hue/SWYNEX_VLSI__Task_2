
module tb_digital_controller;

reg reset, enable, input_a, input_b;
wire output_y;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin
    $dumpfile("digital_controller.vcd");
    $dumpvars(0, tb_digital_controller);

    $display("R E A B | Y");

    reset=0; enable=0; input_a=0; input_b=0; #10;
    $display("%b %b %b %b | %b",reset,enable,input_a,input_b,output_y);

    reset=0; enable=0; input_a=0; input_b=1; #10;
    $display("%b %b %b %b | %b",reset,enable,input_a,input_b,output_y);

    reset=0; enable=0; input_a=1; input_b=1; #10;
    $display("%b %b %b %b | %b",reset,enable,input_a,input_b,output_y);

    reset=0; enable=1; input_a=1; input_b=1; #10;
    $display("%b %b %b %b | %b",reset,enable,input_a,input_b,output_y);

    reset=1; enable=1; input_a=1; input_b=1; #10;
    $display("%b %b %b %b | %b",reset,enable,input_a,input_b,output_y);

    $finish;
end

endmodule
