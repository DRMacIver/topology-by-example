---
name: Asphericity descends from a duplicate with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~result.aspherical, arg1.aspherical]
status: lean
lean: TopologyByExample.UncountableDuplicate.aspherical
lean_proof: 'fun _ ↦ TopologyByExample.UncountableDuplicate.aspherical'
---
## Statement

If the [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [aspherical](../properties/aspherical.md), so is $X$.

## Proof

The original copy is a [retract](retract-aspherical.md) under the
projection. The inclusion therefore induces injections on the higher
homotopy groups at every point of $X$. $\blacksquare$
