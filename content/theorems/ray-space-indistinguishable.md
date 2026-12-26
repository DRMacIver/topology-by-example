---
name: Indistinguishable labels in an arc connected ray space
kind: general
concerns: {operators: [ray-resolution], properties: [arc-connected, ultraconnected]}
status: lean
lean: TopologyByExample.RaySpace.arcConnected_iff_specializes
---
## Statement

The [ray space](../operators/ray-resolution.md) $R(X)$ is
[arc connected](../properties/arc-connected.md) precisely when
$X$ is [ultraconnected](../properties/ultraconnected.md) and
every two distinct points with the same neighbourhoods have
a strict specialisation. That is, for such points $p,q$ there
is a point $r$ strictly below both in the order on labels.

## Proof

*Necessity.* Arc connectedness gives
[ultraconnectedness](ray-space-arc-connected.md) and a
[common lower bound](ray-space-endpoints.md) for each pair
of labels. Distinct indistinguishable points are incomparable,
so their common lower bound is strictly below both.

*Sufficiency.* Take distinct labels $p,q$. If they have the same
neighbourhoods, the extra hypothesis gives a common lower bound.
Otherwise ultraconnectedness gives a point $r$ in the intersection
of the two singleton closures. If it has the same neighbourhoods
as $p$, then $p$ itself lies strictly below $q$ and is a common
lower bound. The case of $q$ is symmetric. In all other cases
$r$ lies strictly below both labels. The
[endpoint criterion](ray-space-endpoints.md) now applies.
$\blacksquare$
