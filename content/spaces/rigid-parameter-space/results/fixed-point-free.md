---
name: A deformation to a fixed-point-free homeomorphism
status: lean
lean: TopologyByExample.GateRigid.fixedPointFree_rotation
---
## Statement

There is a fixed-point-free homeomorphism of $B$ homotopic to the
identity.

## Proof

Perform the [simultaneous rotation](rotations.md) for $z=-1$.
It preserves the rim in every cell and is its own inverse.
Varying $z$ along a semicircle gives a continuous homotopy from
the identity by the product topology. Freeness gives the claim.
$\blacksquare$
