`timescale 1ns/1ps

module vending_machine_tb;

    logic CLOCK;
    logic RESET;
    logic DIME_IN;
    logic QUARTER_IN;
    logic SELECT;

    logic PROD_DISPENSE;
    logic CHANGE_DISPENSE;
    logic [6:0] CURR_BAL;

    vending_machine dut (
        .CLOCK(CLOCK),
        .RESET(RESET),
        .DIME_IN(DIME_IN),
        .QUARTER_IN(QUARTER_IN),
        .SELECT(SELECT),
        .PROD_DISPENSE(PROD_DISPENSE),
        .CHANGE_DISPENSE(CHANGE_DISPENSE),
        .CURR_BAL(CURR_BAL)
    );

    // Clock Generation
    initial begin
        CLOCK = 0;
        forever #5 CLOCK = ~CLOCK;
    end

    initial begin

        RESET = 1;
        DIME_IN = 0;
        QUARTER_IN = 0;
        SELECT = 0;

        #20;
        RESET = 0;

        // 25 + 25 = 50 cents
        @(posedge CLOCK);
        QUARTER_IN = 1;
        @(posedge CLOCK);
        QUARTER_IN = 0;

        @(posedge CLOCK);
        QUARTER_IN = 1;
        @(posedge CLOCK);
        QUARTER_IN = 0;

        @(posedge CLOCK);
        SELECT = 1;
        @(posedge CLOCK);
        SELECT = 0;

        #30;

        // 25 + 25 + 10 = 60 cents
        @(posedge CLOCK);
        QUARTER_IN = 1;
        @(posedge CLOCK);
        QUARTER_IN = 0;

        @(posedge CLOCK);
        QUARTER_IN = 1;
        @(posedge CLOCK);
        QUARTER_IN = 0;

        @(posedge CLOCK);
        DIME_IN = 1;
        @(posedge CLOCK);
        DIME_IN = 0;

        @(posedge CLOCK);
        SELECT = 1;
        @(posedge CLOCK);
        SELECT = 0;

        #50;
        $finish;
    end

    initial begin
        $monitor("Time=%0t Balance=%0d Product=%b Change=%b",
                  $time, CURR_BAL,
                  PROD_DISPENSE,
                  CHANGE_DISPENSE);
    end

endmodule