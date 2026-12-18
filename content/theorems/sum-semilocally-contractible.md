---
name: Semilocal contractibility in sums
kind: transfer
operator: sum
rule: iff-all
property: semilocally-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.semiContractible_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[semilocally contractible](../properties/semilocally-contractible.md)
if and only if both summands are.

## Proof

*From the summands to the sum.* A neighbourhood in either summand is
a neighbourhood in the sum, and a contraction of its inclusion in the
summand gives a contraction in the sum by composition with the inclusion.

*From the sum to the summands.* Fix a point $x$ of either summand $Z$.
Take a neighbourhood of $x$ whose inclusion in the sum is homotopic to a
constant. Restrict this homotopy to the intersection of the neighbourhood
with $Z$ and compose with the retraction fixing $Z$ and sending the other
summand to $x$. This contracts the inclusion of a neighbourhood of $x$ in $Z$. $\blacksquare$
