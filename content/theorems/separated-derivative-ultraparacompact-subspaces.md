---
name: If the non-isolated points have pairwise disjoint open neighbourhoods, every subspace is ultraparacompact
kind: general
concerns: {properties: [ultraparacompact, collectionwise-hausdorff, hereditarily-paracompact]}
status: lean
lean: TopologyByExample.SubmaximalSpace.ultra_subspace_of_expansion
---
## Statement

If the non-[isolated](../glossary/cantor-bendixson-derivative.md) points of $X$ have pairwise disjoint open
neighbourhoods, every subspace of $X$ is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

Let $Y\subseteq X$ and take an open cover of $Y$. For each non-isolated
point of $X$ in $Y$, intersect the trace of its given neighbourhood
with a cover member containing the point. The resulting sets are open
and disjoint. Each remaining point is isolated in $X$ and hence also
in $Y$, so the uncovered singletons complete the disjoint refinement. $\blacksquare$
