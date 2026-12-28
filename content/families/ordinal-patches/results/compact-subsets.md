---
name: 'Compact subsets are countable'
order: 3
status: lean
lean: TopologyByExample.OrdinalPatches.System.compact_countable
---
## Statement

Every compact subset of $X(K)$ is countable.

## Proof

The [open initial segments](../../../spaces/omega-one/results/closed-initial-segments-open.md)
$[0,\alpha]$ still form an open cover in the finer topology.
A compact set is covered by finitely many of them, each
[countable](../../../spaces/omega-one/results/initial-segments-countable.md). $\blacksquare$
