---
name: Fine onto interval maps produce a nondegenerate continuum
kind: general
status: lean
lean: TopologyByExample.ArcLike.HasIntervalMaps.continuum
references:
  - {source: nadler-continuum-theory, locator: "2.11–2.12, p. 24; 12.19, pp. 246–247"}
---
## Statement

Let $X$ be a compact metric space. Suppose that for every $\varepsilon > 0$ there is a continuous surjection $g : X \to I$ such that $g(x) = g(y)$ implies $d_X(x, y) < \varepsilon$. Then $X$ is nonempty, connected, and has at least two points.

## Proof

By the [inverse-limit characterisation](arc-like-inverse-limit-characterization.md), $X$ is homeomorphic to an inverse limit of unit intervals $I$ with continuous surjective bonding maps. Such an inverse limit is [nonempty and connected](sequential-inverse-limit-connected.md), so $X$ is nonempty and connected.

Taking $\varepsilon = 1$ gives a surjection $g : X \to I$. Choosing points $x \in g^{-1}(0)$ and $y \in g^{-1}(1)$ produces two distinct points of $X$, since $g(x) = 0 \ne 1 = g(y)$. $\blacksquare$
