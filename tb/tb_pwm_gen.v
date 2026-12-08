// Self-checking testbench for pwm_gen (4-bit resolution, 16-cycle period)
`timescale 1ns/1ps

module tb_pwm_gen;
    localparam integer WIDTH = 4;

    reg              clk = 1'b0;
    reg              rst_n = 1'b0;
    reg              enable = 1'b0;
    reg  [WIDTH-1:0] duty = 4'd0;
    wire             pwm_out;

    always #5 clk = ~clk;

    pwm_gen #(.WIDTH(WIDTH)) dut (
        .clk(clk), .rst_n(rst_n), .enable(enable), .duty(duty), .pwm_out(pwm_out)
    );

    integer i;
    integer high_cnt;

    task measure_duty(input [WIDTH-1:0] target_duty);
        begin
            enable   = 1'b0;
            @(negedge clk);
            duty     = target_duty;
            enable   = 1'b1;
            high_cnt = 0;

            for (i = 0; i < (1 << WIDTH); i = i + 1) begin
                @(posedge clk);
                #1;
                if (pwm_out) high_cnt = high_cnt + 1;
            end

            if (high_cnt !== target_duty) begin
                $display("FAIL: target_duty=%0d, measured high_cnt=%0d", target_duty, high_cnt);
                $fatal(1);
            end
        end
    endtask

    initial begin
        $dumpfile("tb_pwm_gen.vcd");
        $dumpvars(0, tb_pwm_gen);
        #25;
        rst_n = 1'b1;

        measure_duty(4'd0);
        measure_duty(4'd4);
        measure_duty(4'd8);
        measure_duty(4'd12);

        $display("ALL PWM TESTS PASSED");
        $finish;
    end
endmodule
