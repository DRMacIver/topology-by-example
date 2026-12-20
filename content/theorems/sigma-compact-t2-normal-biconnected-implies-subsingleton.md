---
name: σ-compact normal Hausdorff biconnected spaces have at most one point
kind: implication
hypotheses: [sigma-compact, t2, normal, biconnected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [normal](../properties/normal.md)
[Hausdorff](../properties/t2.md) [biconnected](../properties/biconnected.md) space
has [at most one point](../properties/subsingleton.md).

## Proof

Let $X$ be a σ-compact normal Hausdorff biconnected space. Every compact subset
$K \subseteq X$ is totally disconnected. Indeed, for any connected subset
$C \subseteq K$, the closure of $C$ in $K$ is compact, Hausdorff and connected.
It is biconnected since every connected subspace of a biconnected space is
biconnected. Thus this closure, and hence $C$, has
[at most one point](compact-t2-biconnected-implies-subsingleton.md). Writing
$X = \bigcup_{n \in \mathbb{N}} K_n$ as a countable union of compact subsets, each
$K_n$ is compact Hausdorff and totally disconnected, so $X$ is a normal connected
space covered by countably many compact zero-dimensional sets; if $X$ had two distinct
points, separating them inductively across the compact pieces would contradict
connectedness. Hence $X$ has at most one point. $\blacksquare$
