---
name: "Separable subspaces of the cone over oscillating supports"
kind: general
concerns:
  spaces: [uniform-cone-oscillating-supports]
  properties: [countable-network, separable, van-douwen-d-space]
status: lean
lean: TopologyByExample.OscillatingCone.separable_profile
---
## Statement

Every [separable](../properties/separable.md) subspace of the
[uniform-height cone over the space of oscillating supports](../spaces/uniform-cone-oscillating-supports/index.md)
has a [countable network](../properties/countable-network.md)
and is a [D-space](../properties/van-douwen-d-space.md).

## Proof

Separable subspaces of the base have
[countable networks](oscillating-supports-separable-network.md).
The [uniform cone](uniform-cone-separable-network.md) inherits this property.
Each subspace is Hausdorff, and a countable network is
[$\sigma$-locally finite](countable-network-implies-sigma-locally-finite-network.md).
The [D-space conclusion](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md)
follows. $\blacksquare$
