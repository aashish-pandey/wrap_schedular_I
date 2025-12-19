# Thread (Warp) Scheduler — Round-Robin Design (SystemVerilog)

## Overview

This project implements a **GPU-inspired thread (warp) scheduler** using **SystemVerilog**. The scheduler selects one eligible warp per cycle using a **round-robin (RR) policy**, while correctly handling stalled and inactive warps.

The design focuses purely on **scheduler microarchitecture** (selection and fairness), not instruction execution. It models how GPUs perform **stall-aware scheduling** to hide latency.

---

## Key Features

* Round-robin scheduling with rotating priority
* Stall-aware selection (stalled warps are skipped, not removed)
* Fairness guaranteed across active warps
* Deadlock-free, even when only one warp is active
* Clean separation of combinational selection and sequential state update
* Fully parameterized number of warps

---

## Scheduler Behavior

Each cycle, the scheduler:

1. Builds an **eligibility mask** using `active`, `ready`, and `stalled` signals
2. Scans warps in **round-robin order**, starting after the previously scheduled warp
3. Selects the **first eligible warp**
4. Updates the scheduling pointer **only when a warp is issued**

If no warp is eligible, no issue occurs and the pointer remains unchanged.

---

## Interface Summary

### Inputs

* `ready[N]`   – Warp can issue this cycle
* `active[N]`  – Warp is active
* `stalled[N]` – Warp is stalled (e.g., waiting on memory)
* `clk`        – Clock
* `rst`        – Reset

### Outputs

* `found`      – Indicates whether a warp was selected
* `wrap_id`    – ID of the selected warp

---

## Design Notes

* Warps are treated as a **static set**, not a queue or FIFO
* Stall handling is implemented via **masking**, not removal
* Only minimal state (`last_scheduled_wrap`) is stored
* Selection logic is **purely combinational**
* State updates occur **only on clock edges**

This closely mirrors real GPU scheduling behavior at a simplified architectural level.

---

## Use Case

This module is intended for:

* Learning and demonstrating GPU scheduling concepts
* ASIC / RTL design practice
* Foundation for verification (UVM, assertions)

---

## Future Extensions (Optional)

* Assertion-based verification (fairness, liveness)
* Multi-issue scheduling
* Priority or age-based policies
* Integration with a simple execution pipeline

---

## Author

Designed as part of an **ASIC / GPU-focused RTL design practice project**.
