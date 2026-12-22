---
name: A disjoint sum is locally countable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-countable
axioms: []
status: lean
lean: TopologyByExample.LocallyCountableSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[locally countable](../properties/locally-countable.md) if and only if
both $X$ and $Y$ are locally countable.

## Proof

A countable neighbourhood in the sum restricts to a countable neighbourhood
in the summand containing the point. Conversely, a countable neighbourhood
in a summand remains a countable neighbourhood in the sum because the
summand is open. $\blacksquare$
