---
name: Separability
order: 21
status: lean
lean: TopologyByExample.InfiniteChain.separable_iff
---
## Statement

The extension $E$ is separable if and only if $Z$ is separable.

## Proof

*From $Z$ to $E$.* A countable dense subset of $Z$ remains dense in $E$ by
[density](density.md) of the embedded copy.

*From $E$ to $Z$.* [Projection](kernel.md) sends a countable dense subset of $E$ to
one of $Z$. $\blacksquare$
