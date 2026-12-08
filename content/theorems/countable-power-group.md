---
name: Countable power of a space admitting a group structure admits a group structure
kind: transfer
operator: countable-power
rule: all-implies
property: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.piNat_admitsTopologicalGroupStructure
---
## Statement

If $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md), then $X^{\mathbb{N}}$ admits a topological group structure.

## Proof

Coordinatewise multiplication and inversion make $X^{\mathbb{N}}$ a topological group under the product topology. $\blacksquare$
