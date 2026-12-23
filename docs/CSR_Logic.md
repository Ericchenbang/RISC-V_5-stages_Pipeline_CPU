# CSR Logic
```
|  31:20   |  19:15   | 14:12  | 11:7 |  6:0   |
| csr addr | rs1/zimm | funct3 |  rd  | opcode |
```
There are 8 supported instruction:
- CSRRW: `rd = CSR; CSR = x[rs1]`
- CSRRS: `rd = CSR; CSR = CSR | x[rs1]`
- CSRRC: `rd = CSR; CSR = CSR & ~x[rs1]`
- CSRRWI: `rd = CSR; CSR = zimm`
- CSRRSI: `rd = CSR; CSR = CSR & zimm`
- CSRRCI: `rd = CSR; CSR = CSR & ~zimm`
- WFI: Wait for Interrupt; Enter WFI sleep
- MRET: Return from ISR

And there are 7 Control and Status Registers:
- cycle: how many cycles had passed
- instret: how many valid instructions had passed
- mstatus:
    - bit 3 (MIE): global interrupt enable
    - bit 7 (MPIE): MIE before ISR
- mie:
    - bit 11 (MEIE): WDT external interrupt enable
- mtvec: 
    - bit [31:2] (BASE): ISR entry address
    - bit[1:0] (MODE): Fixed at `00`, only support direct mode
- mepc:
    - bit[31:2]: Return address
    - bit [1:0]: Fixed at `00`
- mip:
    - bit 11 (MEIP): Reflect `external_irq`

## cycle
When each positive clk edge, `cycle` plus one.

## instret
Use a `valid` signal from IF to WB, indicating the instruction in WB stage can be counted as a retired instruction or not.
- IF/ID: `IF_buf_valid` shows the instruction is valid or not. When flush, clear to zero.
- ID/EX, EX/M: Passing `valid` signal. When flush, clear to zero.
- M/WB: receive `M_valid` and `!DM_stall` so that if load/store is still waiting for `dm_valid`, the instruction will not be counted.

Drive CSR `instret_inc` signal by `WB_valid`

## WFI
If `wfi_commit`, then `WB_PC` will be stored as the return address after ISR. And pull up `wfi_sleep`.

## Interrupt
Only if `wfi_sleep`, `interrupt_enable` will be pulled up. If interrupt happened:
- output PC as `mtvec`
- assign stored PC plus 4 to `mepc`
- assign `mstatus[3]` to `mstatus[7]`
- assign `1'b0` to `mstatus[3]`
- pull down `wfi_sleep`

## MRET
ISR will end at MRET:
- output PC as `mepc`
- assign `mstatus[7]` to `mstatus[3]`
- assign `1'b1` to `mstatus[7]`