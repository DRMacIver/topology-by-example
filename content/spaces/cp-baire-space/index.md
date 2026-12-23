---
name: 'Pointwise function space $C_p(\mathbb N^{\mathbb N})$'
aliases: [Pointwise function space on Baire space]
construction:
  operator: pointwise-function-space
  args: [baire-space, real-line]
conditions:
  - {condition: nonempty, status: lean, lean: "⟨⟨ContinuousMap.const _ default⟩⟩"}
lean:
  type: TopologyByExample.PointwiseFunctionSpace (ℕ → ℕ) ℝ
  module: TopologyByExample.Theorems.CpSeparable
forms:
  subject: 'the pointwise function space $C_p(\mathbb N^{\mathbb N})$'
---
## Definition

The points of $C_p(\mathbb N^{\mathbb N})$ are continuous real functions
on [Baire space](../baire-space/index.md). A basic neighbourhood of $f$
specifies open intervals about $f(x)$ for finitely many sequences $x$
and consists of all functions taking values in those intervals at the
specified sequences.

## Description

Baire space is second countable, so the function space has a
[countable network](../../theorems/pointwise-function-space-countable-network.md).
All finite powers of Baire space are second countable and hence Lindelöf,
giving [countable tightness](../../theorems/cp-countable-tightness-finite-powers.md).

Even the first power fails to be Menger. Otherwise the
[countable power criterion](../../theorems/countable-power-menger-implies-compact.md)
would make the infinite discrete space $\mathbb N$ compact.
Consequently the function space
[fails to have countable fan tightness](../../theorems/free-groups-and-fan-tightness.md).
Compare the function spaces on the [interval](../cp-unit-interval/index.md)
and the [rationals](../cp-rationals/index.md).
