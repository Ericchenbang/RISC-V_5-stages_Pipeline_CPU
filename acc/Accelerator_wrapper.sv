module Accelerator_wrapper (
    input logic clk,
    input logic rst,

    // Image read master, driven directly by the core.
    output logic [31:0] ARADDR_ACC,
    output logic        ARVALID_ACC,
    input  logic        ARREADY_ACC,
    input  logic [127:0] RDATA_ACC,
    input  logic        RVALID_ACC,
    output logic       RREADY_ACC,

    // Result write master, driven directly by the core.
    output logic [31:0] AWADDR_ACC_M,
    output logic        AWVALID_ACC_M,
    input  logic        AWREADY_ACC_M,
    output logic [127:0] WDATA_ACC_M,
    output logic [15:0] WSTRB_ACC_M,
    output logic        WVALID_ACC_M,
    input  logic        WREADY_ACC_M,

    // Configuration write slave, driven by TB BUS.
    input  logic [31:0] AWADDR_ACC,
    input  logic        AWVALID_ACC,
    output logic        AWREADY_ACC,
    input  logic [127:0] WDATA_ACC,
    input  logic [15:0] WSTRB_ACC,
    input  logic        WVALID_ACC,
    output logic        WREADY_ACC,
    output logic        irq
);

endmodule