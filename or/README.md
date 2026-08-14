# OR Gate Using Verilog HDL

## 📌 Project Overview

This project implements a **2-input OR Gate** using Verilog HDL. A testbench is created to verify the design by applying all possible combinations of the input signals.

The project also generates a simulation waveform that can be viewed using GTKWave.

## 🎯 Objective

To design and simulate a 2-input OR gate using Verilog HDL and verify its truth table through simulation.

## 🧠 OR Gate

An OR gate produces a logic `1` when **at least one of its inputs is logic `1`**.

The Boolean expression is:

```text
Y = A + B
```

In Verilog:

```text
Y = A | B
```

## 📊 Truth Table

| A | B | Y |
| - | - | - |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

## 💻 Design Code

The OR gate is implemented using the Verilog OR operator `|`.

```verilog
module or_gate (
    input A,
    input B,
    output Y
);

assign Y = A | B;

endmodule
```

## 🧪 Testbench

The testbench checks all four possible combinations of inputs:

1. A = 0, B = 0 → Y = 0
2. A = 0, B = 1 → Y = 1
3. A = 1, B = 0 → Y = 1
4. A = 1, B = 1 → Y = 1

## 🛠️ Software Required

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## ▶️ Simulation

Compile the Verilog design and testbench using Icarus Verilog:

```bash
iverilog -o or_gate_sim or_gate.v or_gate_tb.v
```

Run the simulation:

```bash
vvp or_gate_sim
```

A waveform file named `or_gate.vcd` will be generated.

To open the waveform:

```bash
gtkwave or_gate.vcd
```

## 📈 Expected Simulation Output

```text
A B | Y
--------
0 0 | 0
0 1 | 1
1 0 | 1
1 1 | 1
```

## 📁 Project Files

```text
OR-GATE-VERILOG/
│
├── README.md
├── or_gate.v
├── or_gate_tb.v
└── simulation/
    └── waveform.png
```

## ✅ Result

The 2-input OR gate was successfully designed and simulated using Verilog HDL.

The simulation results match the expected OR gate truth table.

## 🎓 Applications

OR gates are commonly used in:

* Digital logic circuits
* Control systems
* Alarm circuits
* Decision-making circuits
* Arithmetic and logic circuits
* Computer hardware

## 👨‍💻 Author

**Your Name**

## 📜 License

This project is created for educational purposes.
