# Cache
One level directed-mapped cache
- Capacity: 256 bytes
- Block: 16 bytes
- Write through, no dirty bit required

```
| 31:8 |  7:4  |    3:2      |    1:0     |
| tag  | index | word offset | byte offset|
```

## CPU $\leftrightarrow$ Cache Interface
|Signal | Direction | Description|
|--|--|--|
|im_req / im_addr|CPU $\to$ I$|Instruction Request|
|im_valid / im_read_data |I$ $\to$ CPU |Instruction Complete|
|dm_req / dm_addr|CPU $\to$ D$|Data Request|
|dm_web|CPU $\to$ D$|1: Read; 0: Write|
|dm_write_data|CPU $\to$ D$|Shifted Store Data|
|dm_bit_en|CPU $\to$ D$|Active-low Byte Mask|
|dm_valid / dm_read_data|D$ $\to$ CPU|Data Complete|

## Cache $\leftrightarrow$ Memory Interface
|Signal | Description|
|--|--|
|mem_req|One-Cycle Memory Request|
|mem_addr|Word-Aligned Global Address|
|mem_write| 1: Write; 0: Read|
|mem_wdata|Write Data|
|mem_wstrb| Active high Write Enable|
|mem_busy|Memory Cannot Accept New Request|
|mem_rsp|Transaction Complete|
|mem_rdata|Response Data|
|mem_error|Error| 


## FSM
![alt text](IMG_0311.jpg)

## Structure
For `icache` and `dcache`, they both instantiate `cache_core`, which is the main logic of cache. And `cache_core` instantiate `cache_storage`, which are two SRAM for data and tag storages. The valid-bit is maintain by `cache_core`.


