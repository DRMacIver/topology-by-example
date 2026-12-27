---
name: "Arbitrary products of anti-Urysohn spaces"
kind: general
concerns: {properties: [anti-urysohn]}
status: lean
lean: TopologyByExample.AntiUrysohnSpace.pi
---
## Statement

Every product of [anti-Urysohn](../properties/anti-urysohn.md) spaces is [anti-Urysohn](../properties/anti-urysohn.md).

## Proof

Choose two nonempty open sets in the product.
Inside each take a nonempty basic box, using the whole factor at every
unrestricted coordinate. In each coordinate choose a point in the closures
of all the corresponding open factors. The resulting tuple lies in the
closure of each box, since the closure of a box is the product of the
closures of its factors. $\blacksquare$
