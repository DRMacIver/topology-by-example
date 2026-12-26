---
name: Connectedness and paths in ray spaces over Alexandrov spaces
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.connected, result.connected]
  - [~arg1.t0, ~arg1.alexandrov, ~result.connected, arg1.connected]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.path-connected, result.path-connected]
  - [~arg1.t0, ~arg1.alexandrov, ~result.path-connected, arg1.path-connected]
status: lean
lean: TopologyByExample.RaySpace.agreement
lean_proof: >-
  ⟨fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).connected.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).connected.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).pathPreconnected.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).pathPreconnected.mp⟩
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and
[$T_0$](../properties/t0.md). The
[ray space](../operators/ray-resolution.md) $R(X)$ is
[connected](../properties/connected.md) if and only if $X$ is
connected, and [path connected](../properties/path-connected.md)
if and only if $X$ is path connected.

## Proof

*From $X$ to $R(X)$.* Suppose $X$ is connected. A partition of
$R(X)$ into two nonempty open sets would place each ray wholly
in one of them, since an interval is connected. Both sets would
then be unions of fibres of the
[quotient map](ray-space-quotient.md) $\pi:R(X)\to X$, and
their images would partition $X$ into two nonempty open sets.

If $X$ is path connected, take two points of $R(X)$ and join their
images by a path. [Lift the path](ray-space-lifting.md) prescribing
the two original points on the closed set of endpoints.

*From $R(X)$ to $X$.* A partition of $X$ into two nonempty open
sets pulls back to one of $R(X)$, since $\pi$ is a continuous
surjection. For paths, take lifts of the given endpoints at
height one and project any path joining them. $\blacksquare$
