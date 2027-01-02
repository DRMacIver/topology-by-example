---
name: 'Compact point closures from local relative compactness'
kind: implication
hypotheses: [locally-relatively-compact]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.isCompact_closure_singleton_of_locallyRelativelyCompact
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
space has [compact point closures](../properties/compact-point-closures.md).

## Proof

Choose an open set $U$ containing $x$ whose closure is compact.
The set $\overline{\{x\}}$ is a closed subset of $\overline U$,
hence compact. $\blacksquare$
