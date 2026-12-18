---
name: 'Ordered spaces with a $G_\delta$ diagonal are metrizable'
kind: implication
hypotheses: [linearly-orderable, gdelta-diagonal]
conclusion: metrizable
status: lean
lean: TopologyByExample.LocallyOrderableSpace.metricDiagonal
cross_ids:
  pi-base: [T000721]
---
## Statement

Every linearly orderable space with a $G_\delta$ diagonal is metrizable.

## Proof

Write the diagonal as $\bigcap_n D_n$ with each $D_n$ open.
For each $n$ cover the space by open convex sets whose squares lie in
$D_n$. Use all pairwise common refinements obtained by intersecting
members of two such covers.

These covers form a development. Indeed, given a neighbourhood of
$x$, on the right it contains $[x,b)$ for some $b>x$ unless $x$ is
last. Choose a level with $(x,b)\notin D_n$. No member at that level
containing $x$ reaches $b$ or beyond, by convexity. Do the same on
the left and take the common refinement.

Ordered spaces are monotonically normal and hence collectionwise
normal. The development therefore gives a
[$\sigma$-locally finite base](collectionwise-normal-developable-implies-sigma-locally-finite-base.md),
so [metrization follows](regular-t0-sigma-locally-finite-base-implies-metrizable.md).
$\blacksquare$
