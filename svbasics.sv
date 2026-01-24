//============================================================
// systemverilog basics documentation module
//============================================================
// this file demonstrates the core ideas of systemverilog used
// for real hardware design.
//
// concepts covered:
// - module structure
// - ports and data types
// - combinational logic
// - sequential logic (flip flops)
// - reset behavior
// - parameters
// - always_comb vs always_ff
// - blocking vs nonblocking assignments
//
// everything here is synthesizable.
//============================================================

module sv_basics #(
    // parameters are compile time constants
    // they do not consume hardware by themselves
    parameter int width = 8
)(
    // ports define the boundary of the hardware block
    input  logic              clk,    // clock signal
    input  logic              rst_n,  // active low reset
    input  logic [width-1:0]  a,      // data input a
    input  logic [width-1:0]  b,      // data input b
    input  logic              en,     // enable signal
    output logic [width-1:0]  y       // data output
);

    //========================================================
    // internal signals
    //========================================================

    // logic is the preferred type in systemverilog
    // it replaces reg and wire in most cases
    logic [width-1:0] sum;
    logic [width-1:0] reg_q;

    //========================================================
    // combinational logic
    //========================================================
    // always_comb describes logic with no memory
    // outputs change immediately when inputs change
    // tools automatically infer sensitivity lists
    //========================================================

    always_comb begin
        // blocking assignment is used for combinational logic
        // this describes a simple adder
        sum = a + b;
    end

    //========================================================
    // sequential logic
    //========================================================
    // always_ff describes flip flops
    // hardware only updates on clock edges
    //========================================================

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // reset puts hardware into a known state
            // this becomes real reset wiring in silicon
            reg_q <= '0;
        end else if (en) begin
            // nonblocking assignment models flip flop behavior
            reg_q <= sum;
        end
        // if en is low, reg_q naturally holds its value
        // this is how memory works in hardware
    end

    //========================================================
    // output logic
    //========================================================
    // continuous assignment connects signals together
    // no storage is created here
    //========================================================

    assign y = reg_q;

endmodule
