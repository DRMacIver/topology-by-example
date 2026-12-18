---
name: "Submetrizability of topological groups with a cut point"
kind: implication
hypotheses: [has-cut-point, admits-topological-group-structure]
conclusion: submetrizable
status: lean
lean: TopologyByExample.CutGroups.submetrizable
---
## Statement

Every [topological group](../properties/admits-topological-group-structure.md)
with a [cut point](../properties/has-cut-point.md)
is [submetrizable](../properties/submetrizable.md).

## Proof

Pull the usual metric back along the
[continuous bijection onto the line](cut-point-group-coarser-line.md).
Its metric topology is coarser than the given topology. $\blacksquare$
