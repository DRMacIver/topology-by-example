---
name: "Arbitrary products of superconnected spaces"
kind: general
concerns: {properties: [superconnected]}
status: lean
lean: TopologyByExample.SuperconnectedSpace.pi
---
## Statement

Every product of [superconnected](../properties/superconnected.md) spaces is [superconnected](../properties/superconnected.md).

## Proof

Choose a nonempty finite family of nonempty open sets in the product.
Inside each take a nonempty basic box, using the whole factor at every
unrestricted coordinate. In each coordinate choose a point in the closures
of all the corresponding open factors. The resulting tuple lies in the
closure of each box, since the closure of a box is the product of the
closures of its factors. $\blacksquare$
