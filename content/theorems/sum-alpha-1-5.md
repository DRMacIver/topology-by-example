---
name: 'Property $\alpha_{1.5}$ in disjoint sums'
kind: transfer
operator: sum
rule: iff-all
property: alpha-1-5
status: lean
lean: TopologyByExample.Alpha.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has
[property $\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if
both summands do.

## Proof

Suppose both summands have the property. Let $S_n$ be pairwise disjoint
countably infinite sets converging to a common point $p$. The summand
$Z$ containing $p$ is open, so each $S_n\setminus Z$ is finite. The traces
on $Z$ remain pairwise disjoint and countably infinite and converge to $p$
in $Z$. Apply $\alpha_{1.5}$ in $Z$. The resulting set converges to $p$
in the sum and contains all but finitely many points of $S_n$ for infinitely
many $n$.

Conversely, apply the property in the sum to a family in one summand.
The resulting set lies in the union of the family and therefore in that
summand, where it still converges. $\blacksquare$
