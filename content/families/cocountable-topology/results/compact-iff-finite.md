---
name: The compact sets are the finite sets
status: lean
lean: TopologyByExample.CocountableTopology.isCompact_iff_finite
order: 2
---
## Statement

A subset $A \subseteq X$ is compact if and only if it is finite.

## Proof

*If $A$ is finite.* Every finite subset of a space is compact.

*If $A$ is compact.* The space is [anticompact](../values/anticompact.md), so $A$ is
finite. $\blacksquare$
