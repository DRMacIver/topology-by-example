---
value: true
status: lean
lean: TopologyByExample.FiniteEnds.Three.weak
lean_proof: >-
  TopologyByExample.FiniteEnds.Three.weak TopologyByExample.MADSlicing.labelledFamily
  (TopologyByExample.FiniteEnds.Blocks.linear TopologyByExample.FiniteEnds.Three.chosen)
  (TopologyByExample.FiniteEnds.Blocks.diagonal TopologyByExample.FiniteEnds.Three.chosen)
---
Every convergent sequence together with its limit is closed.
Indeed, a sequence tending to $y$ has finite range, since its trace
on $\mathbb N$ meets each member of $\mathcal M$ finitely. For
a sequence tending to $p_i$, its [trace](results/traces.md) is
in $\mathcal I_{1-i}$ and hence also in $\mathcal J$. Thus the
other two points can avoid the trace, and the isolated points
cause no problem.

Now use the [closed sequence criterion](../../theorems/fan-tightness-closed-sequences-weak-hausdorff.md)
with [countable fan tightness](countable-fan-tightness.md).
Every singleton is a $G_\delta$ since the space is countable
and $T_1$. $\blacksquare$
