---
name: 'Divergence of enclosing lengths for fixed-point-free continuous maps'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.perimeter_diverges
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose $K$
admits a continuous fixed-point-free self-map. For each
$M>0$ there is $\varepsilon>0$
such that every bounded open set $V$ containing $K$ with
$$
 \partial V\subseteq\{z:\operatorname{dist}(z,K)<\varepsilon\}
$$
satisfies $\mathcal H^1(\partial V)\ge M$, where $\mathcal H^1$
denotes one-dimensional Hausdorff measure.

## Proof

Take $c,R$ from the [length bound per scale](planar-length-per-scale.md)
and choose $n\ge1$ with $cn\ge M$. By the
[backwards construction using uniform continuity](planar-area-divergence.md)
there is a controlled sequence whose first $n$ terms are at most
$R$. Its initial term is the desired $\varepsilon$. $\blacksquare$
