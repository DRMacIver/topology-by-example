---
name: Countable powers preserve compatible topological group structures
kind: transfer
operator: countable-power
clauses:
  - [~arg1.admits-topological-group-structure, result.admits-topological-group-structure]
status: lean
lean: TopologyByExample.admitsTopologicalGroupStructure_power
lean_proof: "TopologyByExample.admitsTopologicalGroupStructure_power (ι := ℕ)"
---
## Statement

If $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md),
then so does its [countable power](../operators/countable-power.md).

## Proof

Multiply and invert sequences coordinatewise. The group laws hold in
each coordinate, and continuity follows by composing with the projections.
$\blacksquare$
