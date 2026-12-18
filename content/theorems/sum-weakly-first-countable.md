---
name: A disjoint sum is weakly first countable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: weakly-first-countable
axioms: []
status: lean
lean: TopologyByExample.weak_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) of two spaces is
[weakly first countable](../properties/weakly-first-countable.md)
if and only if both summands are.

## Proof

Given weak bases in the summands, take their images in the sum.
The weak openness test then applies separately to the two traces, which
is exactly the definition of the sum topology.

Conversely, restrict each weak base to the point's own summand. Since
the summand is open, some weak basic set at the point already lies
inside that summand. All subsequent sets are unchanged by restriction,
so the restricted test agrees with the original test on subsets of
the summand. $\blacksquare$
