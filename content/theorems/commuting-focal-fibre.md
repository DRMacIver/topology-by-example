---
name: Controlling closed points in the presence of a focal point
kind: general
concerns: {properties: [artinian, finite, has-focal-point, has-closed-point]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.controlled_focal
---
## Statement

In an infinite [Artinian](../properties/artinian.md) space with a
[focal point](../properties/has-focal-point.md), each closed
point is [controlled](commuting-marked-indiscrete-fibres.md).
Thus some point, neither isolated nor closed, has stabilizer
contained in that of the closed point.

## Proof

Every nonempty closed set contains the focal point. Any closed
singleton therefore consists of that point, which every homeomorphism
must fix. The isolated and closed points form a finite set, so one
can choose a controlling point outside it. $\blacksquare$
