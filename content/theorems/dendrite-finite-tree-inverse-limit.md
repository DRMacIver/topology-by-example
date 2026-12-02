---
name: Dendrites as inverse limits of finite arc hulls
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.exists_finiteTree_inverseLimit_homeomorph
references:
- source: nadler-continuum-theory
  locator: 10.27, pp. 176–177; 10.33, p. 179
---
## Statement

Let $X$ be a compact metric locally path-connected arc-connected space
containing no simple closed curve, and fix $a\in X$. For each $n$, choose
a finite set $F_n$ such that retraction onto any finite arc hull containing
$F_n$ moves every point by less than $1/(n+1)$. Put
$$H_n=H\left(\bigcup_{j\le n}F_j\right),\qquad
f_n=r_{H_n}|_{H_{n+1}}.$$
Then $X$ is homeomorphic to $\varprojlim(H_n,f_n)$.

## Proof

The choices exist by [finite-hull approximation](finite-arc-hull-approximation.md).
Each hull is compact and connected, and the hulls are nested.
Their [first-point retractions commute](nested-dendrite-retractions.md),
so
$$x\longmapsto(r_{H_n}(x))_{n\ge0}$$
is a continuous map into the inverse limit. The uniform errors tend to
zero, so equality of all these coordinates forces equality of the original
points.

Every coordinate map is onto. The image is compact, hence closed, and a
point belongs to a compact subset of an inverse limit whenever each of
its coordinates belongs to the corresponding coordinate image. Indeed,
the coordinate conditions give nested nonempty closed subsets of that
compact set. Thus the displayed map is onto. A continuous bijection from
a compact space to a Hausdorff space is a homeomorphism. $\blacksquare$
