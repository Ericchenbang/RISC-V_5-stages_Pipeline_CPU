module top (
    input logic clk,
    input logic rst,

    // Instruction AXI master: AR channel.
    output logic [31:0] ARADDR_IM,
    output logic        ARVALID_IM,
    input  logic        ARREADY_IM,

    // Instruction AXI master: R channel.
    input  logic [127:0] RDATA_IM,
    input  logic         RVALID_IM,
    output logic         RREADY_IM,

    // Data AXI master: AR channel.
    output logic [31:0] ARADDR_DM,
    output logic        ARVALID_DM,
    input  logic        ARREADY_DM,

    // Data AXI master: R channel.
    input  logic [127:0] RDATA_DM,
    input  logic         RVALID_DM,
    output logic         RREADY_DM,

    // Data AXI master: AW channel.
    output logic [31:0] AWADDR_DM,
    output logic        AWVALID_DM,
    input  logic        AWREADY_DM,

    // Data AXI master: W channel.
    output logic [127:0] WDATA_DM,
    output logic [15:0]  WSTRB_DM,
    output logic        WVALID_DM,
    input  logic        WREADY_DM,

    // ACC image-data AXI master: AR channel (same shape as IM).
    output logic [31:0] ARADDR_ACC,
    output logic        ARVALID_ACC,
    input  logic        ARREADY_ACC,

    // ACC image-data AXI master: R channel.
    input  logic [127:0] RDATA_ACC,
    input  logic         RVALID_ACC,
    output logic         RREADY_ACC,

    // ACC processed-data write master: AW channel.
    output logic [31:0] AWADDR_ACC_M,
    output logic        AWVALID_ACC_M,
    input  logic        AWREADY_ACC_M,

    // ACC processed-data write master: W channel.
    output logic [127:0] WDATA_ACC_M,
    output logic [15:0]  WSTRB_ACC_M,
    output logic         WVALID_ACC_M,
    input  logic         WREADY_ACC_M,

    // ACC configuration AXI slave (opposite direction to DM).
    input  logic [31:0] AWADDR_ACC,
    input  logic        AWVALID_ACC,
    output logic        AWREADY_ACC,

    // ACC configuration AXI slave: W channel.
    input  logic [127:0] WDATA_ACC,
    input  logic [15:0]  WSTRB_ACC,
    input  logic         WVALID_ACC,
    output logic         WREADY_ACC,

    // Synchronized timeout interrupt from the WDT instance in TB.
    input logic interrupt_wdt
);

endmodule