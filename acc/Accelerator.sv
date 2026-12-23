module Accelerator (
    input  logic clk,
    input  logic rst,
    input  logic enable,
    input  logic [31:0] base_address,
    input  logic [31:0] target_address,
    output logic interrupt_acc,

    // Image read master: existing TOP channel names, 16-byte aligned lines.
    output logic [31:0] ARADDR_ACC,
    output logic        ARVALID_ACC,
    input  logic        ARREADY_ACC,
    input  logic [127:0] RDATA_ACC,
    input  logic        RVALID_ACC,
    output logic       RREADY_ACC,

    // Result write master; separate from the wrapper configuration slave.
    output logic [31:0] AWADDR_ACC_M,
    output logic        AWVALID_ACC_M,
    input  logic        AWREADY_ACC_M,
    output logic [127:0] WDATA_ACC_M,
    output logic [15:0] WSTRB_ACC_M,
    output logic        WVALID_ACC_M,
    input  logic        WREADY_ACC_M
);

endmodule