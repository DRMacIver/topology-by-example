---
name: Countable compactness and fixed points on a locally countable Artinian forest
kind: implication
hypotheses: [artinian, t0, extremally-disconnected, completely-normal, homeomorphism-fixed-point-property, locally-countable, countably-compact, ~has-closed-point]
conclusion: connected
status: lean
lean: TopologyByExample.ArtinianSpace.connected_of_omega_one
---
## Statement

Let $X$ be an extremally disconnected, completely normal
[Artinian](../properties/artinian.md) T₀ space without closed points.
Suppose $X$ is locally countable and countably compact.
If every homeomorphism has a fixed point then $X$ is connected.

## Proof

Each [component is an ordinal](artinian-forest-components-ordinals.md)
with the lower set topology. Local countability bounds its
[order type](ordinal-lower-topology-sizes-and-covers.md) by $\omega_1$.
A smaller ordinal is countable, hence Lindelöf. As a closed
subspace the component is countably compact, so it would be
[compact](lindelof-countably-compact-implies-compact.md) and
[have a closed point](compact-t0-nonempty-implies-has-closed-point.md).
This point would also be closed in $X$. Thus every component has
type $\omega_1$. Apply the
[fixed-point test for homeomorphic components](equal-components-homeomorphism-fixed.md)
in the locally connected space $X$. $\blacksquare$
