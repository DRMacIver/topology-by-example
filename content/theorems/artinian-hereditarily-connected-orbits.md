---
name: Homeomorphisms in a hereditarily connected Artinian space
kind: general
concerns:
  properties: [artinian, hereditarily-connected, rigid]
status: lean
lean: TopologyByExample.ArtinianSpace.inseparable_image
---
## Statement

In a [hereditarily connected](../properties/hereditarily-connected.md)
[Artinian space](../properties/artinian.md), every homeomorphism of
the space onto itself sends each point to a topologically
indistinguishable point.

## Proof

Hereditary connectedness makes every two points comparable in the
specialisation preorder. In particular, each point is comparable with
its image. These two points are
[indistinguishable because they lie in the same orbit](artinian-comparable-orbit-points.md).
$\blacksquare$
