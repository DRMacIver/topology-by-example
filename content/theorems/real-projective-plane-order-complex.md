---
name: An order triangulation of the real projective plane
kind: general
concerns: {properties: [cw-complex], spaces: [sphere, real-projective-plane]}
status: lean
lean: TopologyByExample.ProjectiveOrders.realHomeomorph
---
## Statement

Let $P$ consist of three successive pairs of incomparable elements,
with each element below both elements in each later pair. Write $\sigma$
for the involution exchanging the two elements in every pair.
The order of nonempty chains in $P$ up to $\sigma$, ordered by inclusion
up to $\sigma$, has order complex homeomorphic to the
[real projective plane](../spaces/real-projective-plane/index.md).

## Proof

The [signed-axis homeomorphism](signed-order-sphere.md) sends $|P|$
to $S^2$. Swapping the two weights on every axis negates all signed
coordinates and leaves the normalizing factor unchanged. Hence
$\sigma$ acts by the antipodal map.

The map from the sphere sending each unit vector to its span is
continuous and onto. Two unit vectors span the same real line
precisely when one is the other or its negative. Apply the
[orbit triangulation](order-complex-orbit-quotient.md).
$\blacksquare$
