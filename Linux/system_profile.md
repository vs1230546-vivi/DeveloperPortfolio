# System Profile and Linux Documentation

## 1. System Information

**Environment:** Coddy Online Linux Terminal

| Component | Specification |
|---|---|
| CPU Model | AMD EPYC 7B13 |
| CPU Cores (reported) | 3 |
| Available Processors (nproc) | 6 |
| Total RAM | 3.8 GB |
| Used RAM | 352.8 MB |
| Available RAM | 3.2 GB |
| Storage Device | nvme0n1 |
| Storage Type | Not confirmed |
| Operating System | Linux (distribution not identified) |
| Kernel Version | 6.18.60 |
| Architecture | x86_64 |

*Note: These specifications describe the online Linux environment provided by Coddy, not the physical hardware of my personal laptop.*

## 2. Binary Number Representation

### A. Decimal to Binary Conversion (75)

To convert decimal 75 into binary, divide the number repeatedly by 2 and record the remainders.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top:

**(75)₁₀ = (1001011)₂**

### B. Binary to Decimal Conversion (110101)

Using the positional weight method:

110101₂

= 1 × 2⁵ + 1 × 2⁴ + 0 × 2³ + 1 × 2² + 0 × 2¹ + 1 × 2⁰

= 32 + 16 + 0 + 4 + 0 + 1

= 53

**(110101)₂ = (53)₁₀**

### C. Why Computers Use Binary

Computers use binary internally because electronic circuits can easily represent two stable states, ON (1) and OFF (0), making data processing and storage reliable.

## 3. Conclusion

Linux commands help us collect and understand system information. Binary number representation is the foundation of how computers process and store data.
