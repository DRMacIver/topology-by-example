---
name: Fine onto interval maps produce a nondegenerate continuum
kind: general
status: lean
lean: TopologyByExample.ArcLike.HasIntervalMaps.continuum
references:
  - {source: nadler-continuum-theory, locator: "2.11–2.12, p. 24; 12.19, pp. 246–247"}
---
## Statement

Let $X$ be a compact metric space. Suppose that for every $\varepsilon>0$
there is a continuous surjection $g:X\to I$ whose fibres have pairwise
distances less than $\varepsilon$. Then $X$ is nonempty and connected
and has at least two points.

## Proof

The [inverse-limit representation](arc-like-inverse-limit-characterization.md)
expresses $X$ as an inverse limit of unit intervals. Such an inverse limit
is [nonempty and connected](sequential-inverse-limit-connected.md).
The preimages of $0$ and $1$ under any of the given surjections are distinct,
so $X$ has at least two points. $\blacksquare$
