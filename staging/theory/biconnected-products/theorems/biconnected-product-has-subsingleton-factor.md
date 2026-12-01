---
name: A biconnected product has a factor with at most one point
kind: transfer
operator: product
clauses:
  - [~result.biconnected, arg1.subsingleton, arg2.subsingleton]
status: lean
lean: TopologyByExample.subsingleton_or_subsingleton_of_biconnected_prod
lean_proof: "fun _ ↦ TopologyByExample.subsingleton_or_subsingleton_of_biconnected_prod"
---
## Statement

If $X\times Y$ is [biconnected](../properties/biconnected.md), then at least one
factor has [at most one point](../properties/subsingleton.md).

## Proof

Suppose both factors have at least two points. The product is connected by
biconnectedness. Its projection onto $X$ is surjective, so $X$ is connected.
For distinct $y,z\in Y$, the sets $X\times\{y\}$ and $X\times\{z\}$ are disjoint
and connected, and each contains at least two points. This [contradicts
biconnectedness](disjoint-connected-subsets-of-biconnected.md). $\blacksquare$
