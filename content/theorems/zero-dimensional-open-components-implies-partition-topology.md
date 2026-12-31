---
name: Zero-dimensional spaces with open components have a partition topology
kind: implication
hypotheses: [zero-dimensional, open-components]
conclusion: partition-topology
status: lean
lean: TopologyByExample.partitionTopologySpace_of_zeroDimensional_of_openComponents
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space with [open components](../properties/open-components.md) has a [partition topology](../properties/partition-topology.md).

## Proof

Let $U \subseteq X$ be open and take $x \in \overline{U}$. Pick a connected neighbourhood $N$ of $x$. The interior of $N$ meets $U$ at some point $y$. By zero-dimensionality, there is a clopen set $C$ with $y \in C \subseteq U$. Because $N$ is connected and meets $C$, it must satisfy $N \subseteq C \subseteq U$, so $x \in U$. Thus every open set is closed. $\blacksquare$
