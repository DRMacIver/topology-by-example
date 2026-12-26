---
name: "Separable subspaces of the space of oscillating supports are D-spaces"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [countable-network, separable, van-douwen-d-space]
status: lean
lean: TopologyByExample.OscillatingSupports.separable_d
---
## Statement

Every [separable](../properties/separable.md) subspace of the
[space of oscillating supports](../spaces/oscillating-supports/index.md)
is a [D-space](../properties/van-douwen-d-space.md).

## Proof

The subspace is Hausdorff and has a
[countable network](oscillating-supports-separable-network.md).
Write that network as a countable union of one-member families.
Apply the [D-space theorem for $\sigma$-locally finite networks](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md). $\blacksquare$
