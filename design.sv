module vending_machine (
    input  logic CLOCK,
    input  logic RESET,
    input  logic DIME_IN,
    input  logic QUARTER_IN,
    input  logic SELECT,

    output logic PROD_DISPENSE,
    output logic CHANGE_DISPENSE,
    output logic [6:0] CURR_BAL
);

    typedef enum logic [1:0] {
        IDLE       = 2'b00,
        DEPOSITING = 2'b01,
        DISPENSE   = 2'b10
    } state_t;

    state_t current_state, next_state;

    // State Register
    always_ff @(posedge CLOCK or posedge RESET) begin
        if (RESET)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Balance Tracking
    always_ff @(posedge CLOCK or posedge RESET) begin
        if (RESET)
            CURR_BAL <= 0;
        else begin
            if (current_state == DISPENSE)
                CURR_BAL <= 0;
            else begin
                if (DIME_IN)
                    CURR_BAL <= CURR_BAL + 10;
                else if (QUARTER_IN)
                    CURR_BAL <= CURR_BAL + 25;
            end
        end
    end

    // Next State Logic
    always_comb begin
        next_state = current_state;

        case (current_state)

            IDLE: begin
                if (DIME_IN || QUARTER_IN)
                    next_state = DEPOSITING;
            end

            DEPOSITING: begin
                if ((CURR_BAL >= 50) && SELECT)
                    next_state = DISPENSE;
            end

            DISPENSE: begin
                next_state = IDLE;
            end

            default: next_state = IDLE;

        endcase
    end

    // Output Logic
    always_comb begin
        PROD_DISPENSE   = 0;
        CHANGE_DISPENSE = 0;

        if (current_state == DISPENSE) begin
            PROD_DISPENSE = 1;

            if (CURR_BAL > 50)
                CHANGE_DISPENSE = 1;
        end
    end

endmodule