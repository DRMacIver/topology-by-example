---
name: A disjoint sum of countable dense homogeneous spaces is CDH
kind: transfer
operator: sum
rule: all-implies
property: countable-dense-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.sum_countableDenseHomogeneous
---
## Statement

If $X$ and $Y$ are [countable dense homogeneous](../properties/countable-dense-homogeneous.md), then their [disjoint sum](../operators/sum.md) $X \sqcup Y$ is countable dense homogeneous.

## Proof

Any two countable dense subsets of $X \sqcup Y$ restrict to countable dense subsets of $X$ and of $Y$; matching each summand independently and taking the sum of the two homeomorphisms matches the subsets in $X \sqcup Y$. $\blacksquare$
