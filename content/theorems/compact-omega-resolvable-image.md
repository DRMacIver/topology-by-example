---
name: Lifting disjoint dense sets to a closed subspace
kind: general
concerns: {properties: [compact, t2, omega-resolvable]}
status: lean
lean: TopologyByExample.OmegaResolvableSpace.closed_preimage
---
## Statement

Let $f:X\to Y$ be a continuous surjection from a
[compact](../properties/compact.md) space onto an
[ω-resolvable](../properties/omega-resolvable.md)
[Hausdorff](../properties/t2.md) space. Some closed ω-resolvable
subspace of $X$ still maps onto $Y$.

## Proof

Choose a minimal closed subset $K$ of $X$ mapping onto $Y$. Such a set
exists by Zorn's lemma. For a nonempty chain of closed sets mapping onto
$Y$, intersect its members with any one fibre. The resulting nested family
of nonempty closed sets has nonempty intersection by compactness. Thus
the intersection of the chain still meets every fibre.

Let $D_n$ be pairwise disjoint dense sets in $Y$. The sets
$K\cap f^{-1}(D_n)$ are pairwise disjoint. For any nonempty relatively
open $U\subseteq K$, the set $f(K\setminus U)$ is compact and hence
closed in $Y$, and is proper by minimality. Each $D_n$ meets its
complement, so $U$ meets each $K\cap f^{-1}(D_n)$. $\blacksquare$
