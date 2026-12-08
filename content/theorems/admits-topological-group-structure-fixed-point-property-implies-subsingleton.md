---
name: Topological groups with the fixed-point property have at most one point
kind: implication
hypotheses:
- admits-topological-group-structure
- fixed-point-property
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md) and has the [fixed-point property](../properties/fixed-point-property.md) [has at most one point](../properties/subsingleton.md).

## Proof

If $a \ne b$, then $c = a b^{-1} \ne 1$, and left translation $y \mapsto c y$ is a continuous self-map with no fixed point. $\blacksquare$
