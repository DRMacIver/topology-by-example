---
name: Functional countability in disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [functionally countable](../properties/functionally-countable.md)
if and only if both summands are.

## Proof

The range of a continuous function on the sum is the union of
the ranges of its restrictions. Conversely, a continuous real
function on either summand extends continuously by setting it
equal to zero on the other summand. $\blacksquare$
