---
name: Powers and powerful Lindelöfness
kind: transfer
operator: countable-power
clauses:
  - [~arg1.powerfully-lindelof, result.lindelof]
  - [~result.lindelof, arg1.powerfully-lindelof]
  - [~arg1.powerfully-lindelof, result.powerfully-lindelof]
  - [~result.powerfully-lindelof, arg1.powerfully-lindelof]
  - [~arg1.powerfully-lindelof, result.lindelof-square]
  - [~result.lindelof-square, arg1.powerfully-lindelof]
lean_proof: >-
  ⟨fun h ↦ h,
  fun h ↦ h,
  TopologyByExample.PowerfullyLindelof.power_iff.mpr,
  TopologyByExample.PowerfullyLindelof.power_iff.mp,
  TopologyByExample.PowerfullyLindelof.power_square_iff.mpr,
  TopologyByExample.PowerfullyLindelof.power_square_iff.mp⟩
status: lean
lean: TopologyByExample.PowerfullyLindelof.power_iff
---
## Statement

A space $X$ is [powerfully Lindelöf](../properties/powerfully-lindelof.md) if and only if its
[countable power](../operators/countable-power.md) is [Lindelöf](../properties/lindelof.md).
This is also equivalent to the countable power being powerfully
Lindelöf, or to its having a [Lindelöf square](../properties/lindelof-square.md).

## Proof

The first equivalence is the definition. Both the countable power
and the square of $X^{\mathbb N}$ are homeomorphic to $X^{\mathbb N}$,
by reindexing the coordinates along bijections of $\mathbb N$ with
$\mathbb N\times\mathbb N$ and with $\{0,1\}\times\mathbb N$. $\blacksquare$
