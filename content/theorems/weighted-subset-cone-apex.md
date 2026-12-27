---
name: Stability of the apex of a weighted subset cone
kind: general
concerns:
  properties: [compact, connected, metrizable, totally-path-disconnected]
status: lean
lean: TopologyByExample.WeightedSubsetCone.stable_apex
---
## Statement

Let $C$ be a nondegenerate compact connected
[totally path disconnected](../properties/totally-path-disconnected.md)
metric space with a point $p$. If $m\le0$, the apex of the
[weighted subset cone](weighted-subset-cone.md) $X_m$ belongs to the
image of every continuous self-map sufficiently close to the identity
in the uniform metric.

## Proof

Choose two points $x,y$ below the apex with
[different supports](weighted-subset-cone-rays.md). The supports have
disjoint neighbourhoods in the Vietoris topology, since that topology
on compact sets containing $p$ is [metrizable](weighted-subset-cone.md).
Support is continuous below the apex. Thus, for every sufficiently
small perturbation $f$ of the identity, $f(x)$ and $f(y)$ are below
the apex and their supports are in these disjoint neighbourhoods.

The space is [contractible](weighted-subset-cone.md), so there is a
[path](contractible-implies-path-connected.md) from $x$ to $y$. If
its image under $f$ missed the apex, the supports along that image
would be continuous and all admissible at height one, hence
[constant](weighted-sets-paths.md). This contradicts the choice of
the two neighbourhoods. $\blacksquare$
