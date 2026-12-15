---
name: A space that is locally a Euclidean half-space is locally contractible
kind: implication
hypotheses:
- locally-euclidean-half-space
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.a11_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn)
---
## Statement

If a space $X$ [is locally a Euclidean half-space](../properties/locally-euclidean-half-space.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

Let $x$ belong to an open set $U$ in $X$. Restrict a half-space chart
at $x$ to its intersection with $U$, and write $p$ for the image of
$x$. In dimension zero the chart domain is an open singleton. In
positive dimension the chart image contains $B(p,r)\cap H^n$ for
some Euclidean open ball of radius $r>0$. This intersection is convex,
so the straight-line homotopy to $p$ contracts it within itself.
Its inverse image is an open contractible neighbourhood of $x$ in $U$. $\blacksquare$
