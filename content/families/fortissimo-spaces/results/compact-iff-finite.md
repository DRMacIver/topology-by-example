---
name: Compact sets are finite
status: lean
lean: TopologyByExample.Fortissimo.isCompact_iff_finite
order: 2
---
## Statement

A subset of the fortissimo space on $X \cup \{p\}$ is compact if and only if it is finite.

## Proof

*A finite set is compact*: from an open cover, one member containing each of its points gives a
finite subcover. *A compact set is finite*, because the space is
[anticompact](../values/anticompact.md). $\blacksquare$
