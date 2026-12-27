---
name: Arc connectedness of a ray space and ultraconnectedness of its labels
kind: transfer
operator: ray-resolution
clauses:
  - [~result.arc-connected, arg1.ultraconnected]
  - [~arg1.t0, ~arg1.ultraconnected, result.arc-connected]
  - [~result.k3-space, ~result.injectively-path-connected, result.arc-connected]
status: lean
lean: TopologyByExample.RaySpace.arcConnected_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.RaySpace.arcConnected_iff_specializes.mp h).1,
  fun _ ↦ (TopologyByExample.RaySpace.arcConnected_iff (X := X)).mpr,
  fun _ ↦ (TopologyByExample.RaySpace.injectivelyPathConnected_iff (X := X)).mp⟩
---
## Statement

If the [ray space](../operators/ray-resolution.md) $R(X)$ is
[arc connected](../properties/arc-connected.md), then $X$ is
[ultraconnected](../properties/ultraconnected.md). The converse
holds if $X$ is [$T_0$](../properties/t0.md).

If $R(X)$ is a [$k_3$-space](../properties/k3-space.md),
[injective path connectedness](../properties/injectively-path-connected.md)
of $R(X)$ already implies arc connectedness.

## Proof

*Arc connectedness and the order.* By the
[endpoint criterion](ray-space-endpoints.md), arc connectedness
amounts to the existence of a common lower bound for each pair
of labels. Such a bound belongs to both singleton closures.
In a $T_0$ space any point in their intersection is a lower
bound.

*Injective paths.* Suppose $R(X)$ passes the $k_3$ test.
Take an injective path with endpoint labels $p,q$. If any label
on the path lies below neither $p$ nor $q$, the
[ascending chain criterion](ray-space-compact-tests.md) gives
a maximal such label $r$. Every label strictly above $r$ also
lies below neither $p$ nor $q$, so $r$ is maximal among all
labels on the path.

Height on this ray extended by zero is continuous on the path
image, since higher labels are absent there. As in the proof
of the [endpoint criterion](ray-space-endpoints.md), this would
force a repeated positive level and violate injectivity. Every
label on the path therefore lies below $p$ or $q$. The two
corresponding closed sets meet on the path by connectedness.
Their common lower label gives an arc. $\blacksquare$
