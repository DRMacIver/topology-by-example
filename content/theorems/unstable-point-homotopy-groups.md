---
name: Removing a homotopically unstable point preserves homotopy groups
kind: general
concerns:
  properties: [metrizable, path-connected, simply-connected, aspherical, weakly-contractible]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.bijective_homotopyGroupMap
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$. The inclusion $i:Y=X\setminus\{a\}\to X$
induces a bijection of path components and an isomorphism on
$\pi_n$ for every $n\ge 1$ and every basepoint in $Y$.

## Proof

For each compact $K\subseteq Y$, [localize](unstable-point-localization.md)
a deformation to the complement of $K$. Its last map gives a continuous
$g:X\to Y$ such that $g\circ i$ fixes $K$ and $i\circ g$ is homotopic
to the identity relative to $K$.

Each point of $X$ moves along a path into $Y$. For surjectivity on
based classes take $K$ to consist of the basepoint. Applying $g$ to a
based sphere in $X$ gives a based sphere in $Y$ representing the
required class. For injectivity take $K$ to be the union of the images
of two representatives in $Y$. Applying $g$ to a homotopy between
them in $X$ gives a homotopy in $Y$ with the original ends. The same
argument with two points and a path gives injectivity on path
components. $\blacksquare$
