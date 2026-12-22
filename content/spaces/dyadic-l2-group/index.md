---
name: The dyadic ℓ²-group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DyadicL2Group
  module: TopologyByExample.Spaces.DyadicL2Group
forms:
  subject: the dyadic ℓ²-group
---
## Definition

The **dyadic ℓ²-group** is the additive group
$$G = \Bigl\{x \in \ell^2(\mathbb{N}, \mathbb{R}) : x_n \in 2^{-n}\mathbb{Z} \text{ for every } n\Bigr\},$$
a closed subgroup of Hilbert sequence space, with the topology of the $\ell^2$ norm.

## Description

The group $G$ is [completely metrizable](completely-metrizable.md) and [separable](separable.md); the finitely supported elements form a countable dense subset. It lies inside [Erdős space](../erdos-space/index.md) with the same norm, so it is [totally separated](totally-separated.md), yet it is [not zero-dimensional](zero-dimensional.md). It is [countable dense homogeneous](countable-dense-homogeneous.md) but [not strongly locally homogeneous](strongly-locally-homogeneous.md), and [not linearly orderable](linearly-orderable.md).
