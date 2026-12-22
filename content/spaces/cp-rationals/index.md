---
name: 'Pointwise function space $C_p(\mathbb Q)$'
aliases: [Pointwise function space on the rationals]
construction:
  operator: pointwise-function-space
  args: [rationals, real-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨ContinuousMap.const ℚ (0 : ℝ)⟩⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "⟨⟨ContinuousMap.const ℚ (0 : ℝ)⟩, ⟨ContinuousMap.const ℚ (1 : ℝ)⟩, fun h ↦ zero_ne_one (congrArg (fun f ↦ f.toContinuousMap 0) h)⟩"}
lean:
  type: TopologyByExample.PointwiseFunctionSpace ℚ ℝ
  module: TopologyByExample.Theorems.CpSeparable
forms:
  subject: 'the pointwise function space $C_p(\mathbb Q)$'
---
## Definition

The points of $C_p(\mathbb Q)$ are continuous functions from the
[rationals](../rationals/index.md) to the real line. A basic neighbourhood
of $f$ restricts $g(q)$ to an open interval about $f(q)$ at each of
finitely many rational numbers $q$.

## Description

Countability of the domain gives
[metrizability](../../theorems/pointwise-function-space-metrizable.md).
The compact set consisting of zero and the terms of the sequence
$1,1/2,1/3,\ldots$ makes the space
[meagre](../../theorems/pointwise-function-space-meagre.md).
For comparison, using the discrete natural numbers as domain gives
[the full space of real sequences](../real-power/results/pointwise-functions.md).

Each finite power of $\mathbb Q$ is countable and therefore
[Rothberger](../../theorems/countable-rothberger.md).
Consequently $C_p(\mathbb Q)$ has
[countable strong fan tightness](../../theorems/free-groups-and-fan-tightness.md).
For comparison, the function space on the
[unit interval](../cp-unit-interval/index.md) has only the weaker form
of fan tightness.
