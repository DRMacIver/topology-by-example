---
name: The nonisolated points of an Alexandrov space with small diagonal
kind: general
concerns: {properties: [small-diagonal, alexandrov, countable, has-isolated-point]}
status: lean
lean: TopologyByExample.SmallDiagonal.countable_open
---
## Statement

An [Alexandrov](../properties/alexandrov.md) space with a [small diagonal](../properties/small-diagonal.md) has a countable open set containing
all its nonisolated points.

## Proof

Take a [countable set $A$](small-diagonal-support.md) containing
both endpoints of each nontrivial specialisation. Every point outside
$A$ is comparable only with itself, so its singleton is an upper set.
The set $A$ itself is also an upper set. In an Alexandrov space upper
sets are open. $\blacksquare$
