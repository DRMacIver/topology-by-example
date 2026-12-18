---
name: "Cardinality of a topological group with a cut point"
kind: implication
hypotheses: [has-cut-point, admits-topological-group-structure]
conclusion: cardinality-c
status: lean
lean: TopologyByExample.CutGroups.cardinality
---
## Statement

Every [topological group](../properties/admits-topological-group-structure.md)
with a [cut point](../properties/has-cut-point.md)
has [cardinality $\mathfrak c$](../properties/cardinality-c.md).

## Proof

There is a [continuous bijection onto the real line](cut-point-group-coarser-line.md). $\blacksquare$
