---
name: Finite homeomorphism groups of sums with finitely many clopen sets
kind: general
concerns: {properties: [finite-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.finiteHomeomorphismGroup_sum_iff
---
## Statement

Suppose that $X$ and $Y$ each have only finitely many clopen subsets.
Then the [sum](../operators/sum.md) $X\sqcup Y$ has a
[finite homeomorphism group](../properties/finite-homeomorphism-group.md)
if and only if both $X$ and $Y$ do.

## Proof

Each summand group embeds in the group of the sum by extension by the
identity. For the converse, a clopen subset of the sum is determined by
its two clopen intersections with the summands. Thus there are only
finitely many possibilities for $h^{-1}(X)$ as $h$ ranges over the
homeomorphisms of the sum. The [parametrisation by these sets](sum-clopen-traces.md)
exhibits the group of the sum as an image of a product of three finite
sets. $\blacksquare$
