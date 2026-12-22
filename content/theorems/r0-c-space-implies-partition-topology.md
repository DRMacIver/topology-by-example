---
name: Every R₀ $C$-space has a partition topology
kind: implication
hypotheses: [r0, c-space]
conclusion: partition-topology
status: lean
lean: TopologyByExample.CSpace.partition_of_r0
---
## Statement

Every [R₀](../properties/r0.md) [$C$-space](../properties/c-space.md)
has a [partition topology](../properties/partition-topology.md).

## Proof

For every point $x$ there is a principal upper set $\uparrow y$ containing
$x$ in its interior. By R₀, $\uparrow y$ consists precisely of the points
topologically indistinguishable from $x$. Every open set missing $x$
therefore misses this neighbourhood of $x$. Thus every open set is closed. $\blacksquare$
