---
name: A disjoint sum is radial iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: radial
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.radialSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [radial](../properties/radial.md) if and only if $X$ and $Y$ are both radial.

## Proof

Because $X$ and $Y$ are clopen in $X \sqcup Y$, closures and convergence of well-ordered nets at
points of $X$ depend only on the trace in $X$, and similarly for $Y$. Thus $X \sqcup Y$ is radial
if and only if both summands are radial. $\blacksquare$
