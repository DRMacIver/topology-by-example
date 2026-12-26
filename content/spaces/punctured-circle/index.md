---
name: Punctured double of the circle
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PuncturedDouble.core, lean_proof: "⟨TopologyByExample.PuncturedDouble.core 1⟩"}
lean:
  type: TopologyByExample.PuncturedCircle
  module: TopologyByExample.Spaces.PuncturedCircle
forms:
  subject: the punctured double of the circle
---
## Definition

Take two copies $i(S^1)$ and $j(S^1)$ of the [circle](../circle/index.md).
Form the [punctured double](../../theorems/punctured-double-projection.md)
at $1$. A set $V$ is open if and only if its trace on the first copy is
open, each $j(x)\in V$ has a punctured neighbourhood of $x$ in that
trace, and $i(1)\in V$ forces $V$ to contain all but finitely many
points of the second copy.

## Description

This [compact](compact.md) [$T_1$](t1.md) space is a
[$k_3$-space](k3-space.md). At $i(1)$ every neighbourhood has
[countable complement](strategically-rothberger.md), giving a winning
strategy in the Rothberger game. Yet the first copy of the circle
contributes an infinite cyclic summand to the
[first integral homology](trivial-first-homology.md).
