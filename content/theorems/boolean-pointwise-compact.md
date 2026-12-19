---
name: Compactness of the Boolean pointwise function space
kind: general
concerns:
  properties: [compact, discrete, zero-dimensional, t1]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.compact_bool_iff_discrete_clopenImage
---
## Statement

For any space $X$, the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,2)$ with [discrete two-point target](../spaces/finite-discrete/index.md)
is [compact](../properties/compact.md) exactly when the
[clopen image](pointwise-function-space-clopen-image.md) $Q(X)$ is
[discrete](../properties/discrete.md).

In particular, if $X$ is [zero-dimensional](../properties/zero-dimensional.md)
and [$T_1$](../properties/t1.md), then $C_p(X,2)$ is compact exactly
when $X$ is discrete.

## Proof

Pullback gives a [homeomorphism](pointwise-function-space-clopen-image.md)
from $C_p(Q(X),2)$ to $C_p(X,2)$. The domain $Q(X)$ is totally separated,
so compactness [forces discreteness](pointwise-function-space-compact-totally-separated.md).
Conversely, a [discrete domain and compact target](pointwise-function-space-compact-discrete.md)
give a compact function space. For zero-dimensional $T_1$ domains the
map from $X$ to $Q(X)$ is itself a homeomorphism. $\blacksquare$
