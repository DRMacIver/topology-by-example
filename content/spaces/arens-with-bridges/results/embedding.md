---
name: The copy of Arens space
order: 1
status: lean
lean: TopologyByExample.ArensWithBridges.embedding
---
## Statement

The inclusion of [Arens space](../../arens-space/index.md) $A$ into $X$
is a topological embedding.

## Proof

The trace on $A$ of an open subset of $X$ is open by definition.
Conversely, for every open $V\subseteq A$, the set $V\cup\{p\}$ is open
in $X$. It contains the hub and omits all bridges and $\infty$, and
its trace on $A$ is $V$. $\blacksquare$
