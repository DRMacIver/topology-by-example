---
name: 'Logarithmic growth of enclosing lengths for Lipschitz maps'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.log_perimeter
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose $K$
admits a Lipschitz fixed-point-free self-map. There are
$c,\varepsilon>0$ such that for
$0<\delta\le\varepsilon$, every bounded open set $V$ containing $K$
and satisfying $\partial V\subseteq\{z:\operatorname{dist}(z,K)<\delta\}$
has
$$
 \mathcal H^1(\partial V)\ge c\log(1/\delta).
$$
Here $\mathcal H^1$ denotes one-dimensional Hausdorff measure.

## Proof

Let $L$ be a Lipschitz constant, put $q=\max(2,4L)$ and take $c_0,R$
from the [length bound per scale](planar-length-per-scale.md).
The [geometric progression argument](planar-logarithmic-area.md)
gives at least $\log(1/\delta)/(2\log q)$ controlled scales starting
at $\delta$ and not exceeding $R$, for $0<\delta\le R^2$.
The frontier condition therefore gives the bound with
$c=c_0/(2\log q)$. $\blacksquare$
