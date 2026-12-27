---
name: 'The Volterra property in disjoint sums'
kind: transfer
operator: sum
rule: iff-all
property: volterra
status: lean
lean: TopologyByExample.VolterraSpace.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is
[Volterra](../properties/volterra.md) if and only if both summands are.

## Proof

Each summand is open, so [inherits the Volterra property](open-subspace-volterra.md).
Conversely, the traces of dense $G_\delta$ sets on each summand are
dense $G_\delta$ sets there. Thus the intersection of any two has dense
trace on each summand, giving density in the sum. $\blacksquare$
