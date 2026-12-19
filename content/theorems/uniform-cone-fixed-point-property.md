---
name: Fixed points on cones over totally path disconnected spaces
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.totally-path-disconnected, result.fixed-point-property]
status: lean
lean: TopologyByExample.UniformCone.fixedPointProperty
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.UniformCone.fixedPointProperty"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) on a
[totally path disconnected](../properties/totally-path-disconnected.md)
space has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Write $v$ for the apex and $h$ for height. Suppose a continuous self-map
$f$ moves $v$. Let $b$ be the base coordinate of $f(v)$ and let
$\gamma(t)$ trace the spine over $b$ from the apex to height one.
The continuous function $h(f(\gamma(t)))-t$ is positive at zero and
nonpositive at one. Let $s$ be its first zero.

On $[0,s]$ the image path $f\circ\gamma$ has strictly positive height,
so its base coordinate varies continuously. This coordinate must be
constant by total path disconnectedness. Its initial value is $b$, and
at $s$ the height is $s$. Thus $f(\gamma(s))=\gamma(s)$. $\blacksquare$
