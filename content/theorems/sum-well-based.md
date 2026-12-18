---
name: A disjoint sum is well-based iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: well-based
axioms: []
status: lean
lean: TopologyByExample.RadialMore.wellBased_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[well-based](../properties/well-based.md) if and only if $X$ and $Y$ are both well-based.

## Proof

Identify each summand with its image in the sum. Fix a point $x$ of $X$.
Since $X$ is open in the sum, every neighbourhood of $x$ in $X$ is also a
neighbourhood of $x$ in the sum. Conversely, every neighbourhood of $x$ in
the sum restricts to a neighbourhood of $x$ in $X$.

Thus a decreasing neighbourhood base indexed by a well-order at $x$ in $X$
is also such a base in the sum. In the reverse direction, intersect each
member of a decreasing neighbourhood base in the sum with $X$, retaining
the same well-ordered index set. The same argument applies to points of $Y$,
and these two cases exhaust the sum. $\blacksquare$
