---
name: "Testing functional countability on compact sets"
kind: general
concerns: {properties: [compact-bounded, functionally-countable]}
status: lean
lean: TopologyByExample.CompactBoundedSpace.functionallyCountable
---
## Statement

A [compact-bounded](../properties/compact-bounded.md) space is
[functionally countable](../properties/functionally-countable.md)
if every compact subspace is functionally countable.

## Proof

A continuous real-valued function on the space
[takes all its values on a compact set](compact-bounded-full-image.md).
Its restriction to this set has countable range. $\blacksquare$
