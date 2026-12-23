module CPU_wrapper (
    input logic clk,
    input logic rst,
    input logic timer_irq,
    input logic external_irq,

    // CPU M0 instruction read master.
    output logic [31:0] ARADDR_IM,
    output logic        ARVALID_IM,
    input  logic        ARREADY_IM,
    input  logic [127:0] RDATA_IM,
    input  logic        RVALID_IM,
    output logic       RREADY_IM,

    // CPU M1 data read master.
    output logic [31:0] ARADDR_DM,
    output logic        ARVALID_DM,
    input  logic        ARREADY_DM,
    input  logic [127:0] RDATA_DM,
    input  logic        RVALID_DM,
    output logic       RREADY_DM,

    // CPU M1 data write master.
    output logic [31:0] AWADDR_DM,
    output logic        AWVALID_DM,
    input  logic        AWREADY_DM,
    output logic [127:0] WDATA_DM,
    output logic [15:0] WSTRB_DM,
    output logic        WVALID_DM,
    input  logic        WREADY_DM
);

endmodule