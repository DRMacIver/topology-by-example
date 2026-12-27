---
name: A pseudo-deformation off the spine below the apex
kind: general
concerns:
  properties: [compact, connected, metrizable]
status: lean
lean: TopologyByExample.WeightedSubsetCone.pseudoAvoids_spine
---
## Statement

Take the [weighted subset cone](weighted-subset-cone.md) $X_0$
of a compact connected metric space $C$ with at least two points,
based at $p\in C$. There is a single
[pseudo-deformation](pseudo-unstable-point-criterion.md) off the
whole spine below the apex.

## Proof

Use $C$ itself as the parameter space, with initial parameter $p$.
At parameter $c$, send the pair $(s,K)$ to
$$
\bigl(s+d(c,p),K\cup\{c\}\bigr)
$$
when $s+d(c,p)<1$, and to the apex otherwise. In the first case the
new support is [admissible at the indicated height](weighted-sets-closed.md).

Adjoining $c$ is jointly continuous in $K$ and $c$. For an open set
$U$, the enlarged support meets $U$ when $K$ meets it or $c\in U$,
and lies in $U$ when $K\subseteq U$ and $c\in U$. In the
[coordinates of the cone](weighted-subset-cone.md), the formula is
$$
(r,(1-r)e(K\cup\{c\})),\qquad r=\min(1,s+d(c,p)).
$$
This is continuous even at $r=1$, where the second coordinate vanishes.
It descends to a continuous map on $X_0\times C$, since the product
of the quotient map with the identity on $C$ is a continuous
surjection from a compact space onto a Hausdorff space.

The map for $c=p$ is the identity. For every other parameter each
output below the apex has $c$ in its support, so lies off the spine.
$\blacksquare$
