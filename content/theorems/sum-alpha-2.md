---
name: 'Property $\alpha_2$ in disjoint sums'
kind: transfer
operator: sum
rule: iff-all
property: alpha-2
status: lean
lean: TopologyByExample.Alpha.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has
[property $\alpha_2$](../properties/alpha-2.md) if and only if both
summands do.

## Proof

Suppose both summands have the property. For a sequence of countably
infinite sets $S_n$ converging to $p$, take the trace of each $S_n$ on the
summand containing $p$. This removes only finitely many points from each
set since the summand is open. The traces still converge to $p$ there.
Applying $\alpha_2$ gives a countably infinite set in their union
converging to $p$ in the sum and meeting every $S_n$ in infinitely many
points.

In the other direction, apply $\alpha_2$ in the sum to sets in one summand.
Their union lies in the summand, so the resulting set belongs to that
subspace and converges there as well. $\blacksquare$
