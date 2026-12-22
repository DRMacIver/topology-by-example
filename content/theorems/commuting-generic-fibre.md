---
name: Controlling isolated points in the presence of a generic point
kind: general
concerns: {properties: [artinian, finite, has-generic-point, has-isolated-point]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.controlled_generic
---
## Statement

In an infinite [Artinian](../properties/artinian.md) space with a
[generic point](../properties/has-generic-point.md), each isolated
point is [controlled](commuting-marked-indiscrete-fibres.md).
Thus some point, neither isolated nor closed, has stabilizer
contained in that of the isolated point.

## Proof

Each nonempty open set contains the generic point, so an isolated
point can only be that point. Every homeomorphism fixes it.
There are only finitely many isolated or closed points, so one
may take any other point outside their union. $\blacksquare$
