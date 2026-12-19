---
name: Disjoint sums and the Pytkeev property
kind: transfer
operator: sum
rule: iff-all
property: pytkeev
status: lean
lean: TopologyByExample.pytkeev_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has the
[Pytkeev property](../properties/pytkeev.md) if and only if both
summands have it.

## Proof

The property [passes to subspaces](pytkeev-subspaces.md).
Conversely suppose both summands have it and
$x\in\overline A\setminus A$ in the sum. The summand $S$ containing
$x$ is open, so $x$ lies in the closure of $A\cap S$ in $S$.
The witnessing subsets of $A\cap S$ work for $A$ in the sum.
$\blacksquare$
