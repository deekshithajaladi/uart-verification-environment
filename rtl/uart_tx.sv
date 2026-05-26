module uart_tx (
    input  logic clk,
    input  logic rst,

    input  logic start,
    input  logic [7:0] data_in,

    output logic tx,
    output logic busy
);

    typedef enum logic [1:0] {
        IDLE,
        START_BIT,
        DATA_BITS,
        STOP_BIT
    } state_t;

    state_t state;

    logic [7:0] shift_reg;
    logic [2:0] bit_index;

    always_ff @(posedge clk or posedge rst) begin

        if (rst) begin
            state <= IDLE;
            tx <= 1'b1;
            busy <= 1'b0;
            shift_reg <= 8'b0;
            bit_index <= 3'b0;
        end

        else begin

            case(state)

                IDLE: begin
                    tx <= 1'b1;
                    busy <= 1'b0;

                    if(start) begin
                        shift_reg <= data_in;
                        bit_index <= 0;
                        busy <= 1'b1;
                        state <= START_BIT;
                    end
                end

                START_BIT: begin
                    tx <= 1'b0;
                    state <= DATA_BITS;
                end

                DATA_BITS: begin
                    tx <= shift_reg[bit_index];

                    if(bit_index == 7)
                        state <= STOP_BIT;
                    else
                        bit_index <= bit_index + 1;
                end

                STOP_BIT: begin
                    tx <= 1'b1;
                    state <= IDLE;
                end

            endcase
        end
    end

endmodule