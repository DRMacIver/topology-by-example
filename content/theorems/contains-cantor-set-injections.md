---
name: Continuous injections preserve Cantor copies in Hausdorff targets
kind: general
concerns: {properties: [contains-cantor-set, t2]}
status: lean
lean: TopologyByExample.ContainsCantorSet.image
---
## Statement

If $X$ [contains a Cantor set](../properties/contains-cantor-set.md) and maps continuously and injectively into a
[Hausdorff](../properties/t2.md) space $Y$, then $Y$ contains a Cantor set.

## Proof

Restricting the map to the Cantor set gives a continuous injection
of a compact space into a Hausdorff space, hence an embedding. $\blacksquare$
