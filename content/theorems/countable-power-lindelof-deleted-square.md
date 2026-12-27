---
name: Deleted squares of countable powers
kind: transfer
operator: countable-power
clauses:
  - [~result.lindelof-deleted-square, arg1.powerfully-lindelof]
  - [~arg1.gdelta-diagonal, ~arg1.powerfully-lindelof, result.lindelof-deleted-square]
  - [~result.lindelof-deleted-square, ~arg1.has-closed-point, arg1.lindelof-deleted-square]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.LindelofDeletedSquare.lindelof h,
  fun hd h ↦ (TopologyByExample.LindelofDeletedSquare.power_iff hd).mpr h,
  fun h _ ↦ TopologyByExample.LindelofDeletedSquare.of_power h⟩
status: lean
lean: TopologyByExample.LindelofDeletedSquare.power_iff
---
## Statement

If the [countable power](../operators/countable-power.md) of $X$
has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md), then $X$ is [powerfully Lindelöf](../properties/powerfully-lindelof.md). The converse holds if $X$ has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).

If the countable power has a Lindelöf deleted square and $X$
[has a closed point](../properties/has-closed-point.md), then $X$ has a
Lindelöf deleted square.

## Proof

The first conclusion follows by [projection](lindelof-deleted-square-implies-lindelof.md).
For the converse, the square of the power is homeomorphic to that power
by reindexing, hence Lindelöf. The power
[inherits a $G_\delta$-diagonal](countable-power-gdelta-diagonal.md),
so [deleting it](lindelof-square-gdelta-diagonal-deleted.md) preserves
Lindelöfness.

Finally, holding all coordinates after the first at a closed point gives
a [closed copy](lindelof-deleted-square-closed-embeddings.md) of $X$ in
the power. $\blacksquare$
