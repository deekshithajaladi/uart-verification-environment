module uart_tx_baud (

    input  logic clk,
    input  logic rst,

    input  logic start,
    input  logic [7:0] data_in,

    output logic tx,
    output logic busy
);

    parameter CLOCK_DIV = 4;

    typedef enum logic [1:0] {
        IDLE,
        START_BIT,
        DATA_BITS,
        STOP_BIT
    } state_t;

    state_t state;

    logic [7:0] shift_reg;
    logic [2:0] bit_index;

    logic [15:0] baud_counter;

    always_ff @(posedge clk or posedge rst) begin

        if (rst) begin

            state <= IDLE;
            tx <= 1'b1;
            busy <= 1'b0;

            shift_reg <= 8'b0;
            bit_index <= 3'b0;

            baud_counter <= 0;
        end

        else begin

            case(state)

                IDLE: begin

                    tx <= 1'b1;
                    busy <= 1'b0;
                    baud_counter <= 0;

                    if(start) begin

                        shift_reg <= data_in;
                        bit_index <= 0;

                        busy <= 1'b1;

                        state <= START_BIT;
                    end
                end

                START_BIT: begin

                    tx <= 1'b0;

                    if(baud_counter < CLOCK_DIV-1)
                        baud_counter <= baud_counter + 1;

                    else begin
                        baud_counter <= 0;
                        state <= DATA_BITS;
                    end
                end

                DATA_BITS: begin

                    tx <= shift_reg[bit_index];

                    if(baud_counter < CLOCK_DIV-1)
                        baud_counter <= baud_counter + 1;

                    else begin

                        baud_counter <= 0;

                        if(bit_index == 7)
                            state <= STOP_BIT;

                        else
                            bit_index <= bit_index + 1;
                    end
                end

                STOP_BIT: begin

                    tx <= 1'b1;

                    if(baud_counter < CLOCK_DIV-1)
                        baud_counter <= baud_counter + 1;

                    else begin
                        baud_counter <= 0;
                        state <= IDLE;
                    end
                end

            endcase
        end
    end

endmodule
