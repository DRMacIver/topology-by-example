---
name: 'Countable spaces with finite point closures are $\Delta$-spaces'
kind: general
concerns: {properties: [countable, delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.of_countable_finite_closures
---
## Statement

If the closure of every singleton in a [countable](../properties/countable.md)
space is finite, then the space is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

The singleton closures form a countable closed cover. Each is a
[$\Delta$-space by finiteness](finite-implies-delta-set-space.md),
so their [union is a $\Delta$-space](delta-set-space-closed-unions.md).
$\blacksquare$
