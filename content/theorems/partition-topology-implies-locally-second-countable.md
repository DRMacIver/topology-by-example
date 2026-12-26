---
name: "Partition topologies are locally second countable"
kind: implication
hypotheses: [partition-topology]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.of_partition
---
## Statement

A space with a [partition topology](../properties/partition-topology.md) is
[locally second countable](../properties/locally-second-countable.md).

## Proof

For each $x$ the closure of $\{x\}$ is open, since its open
complement is also closed. Its points belong to exactly the same open
sets as $x$. Indeed, an open set containing one of the points must
contain $x$, and an open set containing $x$ is closed and hence
contains the entire closure. The closure thus has the indiscrete
topology with base $\{\overline{\{x\}}\}$. $\blacksquare$
