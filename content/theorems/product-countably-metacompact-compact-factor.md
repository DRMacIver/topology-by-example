---
name: Countable metacompactness with a compact factor
kind: transfer
status: lean
lean: TopologyByExample.countablyMetacompactSpace_prod_compact
operator: product
clauses:
  - [~arg1.countably-metacompact, ~arg2.compact, result.countably-metacompact]
  - [~arg1.compact, ~arg2.countably-metacompact, result.countably-metacompact]
lean_proof: ⟨fun _ _ ↦ TopologyByExample.countablyMetacompactSpace_prod_compact,
  fun _ _ ↦ TopologyByExample.countablyMetacompactSpace_compact_prod⟩
---
## Statement

If $X$ is [countably metacompact](../properties/countably-metacompact.md) and
$K$ is compact, then $X \times K$ and $K \times X$ are countably metacompact.

## Proof

Let $F_n$ be a decreasing sequence of closed subsets of $X\times K$
with empty intersection. Projection onto $X$ is closed because $K$ is
compact, so $P_n=\pi_X(F_n)$ are closed and decrease. Their intersection
is empty: if $x$ belonged to every $P_n$, the closed sets
$$\{k\in K:(x,k)\in F_n\}$$
would be nonempty and decrease, hence have a common point by compactness.
That would give a point in every $F_n$.

[Countable metacompactness](countably-metacompact-decreasing-closed-sets.md)
of $X$ supplies open $G_n\supseteq P_n$ with empty intersection.
Their inverse images under projection are open envelopes of the $F_n$
with empty intersection. The
[open-envelope converse](countably-metacompact-open-envelopes-converse.md)
therefore makes $X\times K$ countably metacompact. Coordinate interchange
is a homeomorphism, giving the other order of factors. $\blacksquare$
