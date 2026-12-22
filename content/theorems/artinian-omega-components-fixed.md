---
name: Local finiteness and fixed points on an Artinian forest
kind: implication
hypotheses: [artinian, t0, extremally-disconnected, completely-normal, homeomorphism-fixed-point-property, locally-finite, ~has-closed-point]
conclusion: connected
status: lean
lean: TopologyByExample.ArtinianSpace.connected_of_omega
---
## Statement

Let $X$ be an extremally disconnected, completely normal
[Artinian](../properties/artinian.md) T₀ space without closed points.
If $X$ is locally finite and every homeomorphism has a fixed point,
then $X$ is connected.

## Proof

Each [component is an ordinal](artinian-forest-components-ordinals.md)
with the lower set topology. Local finiteness bounds the
[order type](ordinal-lower-topology-sizes-and-covers.md) by $\omega$.
A smaller nonempty ordinal has a last point, closed in its component
and therefore in the whole space. Thus every component has type
$\omega$. The [fixed-point test for homeomorphic components](equal-components-homeomorphism-fixed.md)
applies since $X$ is locally connected. $\blacksquare$
