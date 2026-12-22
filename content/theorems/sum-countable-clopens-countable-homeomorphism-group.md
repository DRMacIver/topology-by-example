---
name: Countable homeomorphism groups of sums with countable clopen algebras
kind: general
concerns: {properties: [countable-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.countableHomeomorphismGroup_sum_iff
---
## Statement

Suppose that $X$ and $Y$ each have at most countably many clopen subsets.
Then the [sum](../operators/sum.md) $X\sqcup Y$ has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
if and only if both $X$ and $Y$ do.

## Proof

Extension by the identity embeds the group of each summand in the
group of the sum. Conversely, for every self-homeomorphism $h$ of the sum,
$h^{-1}(X)$ is clopen. The two intersections of this set with the summands
determine it and each has only countably many possible values. If the groups
of the summands are also countable, the
[parametrisation by these inverse images](sum-clopen-traces.md) gives a
countable set mapping onto the group of the sum. $\blacksquare$
