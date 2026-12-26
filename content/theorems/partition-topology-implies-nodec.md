---
name: 'Every partition topology is nodec'
kind: implication
hypotheses: [partition-topology]
conclusion: nodec
status: lean
lean: TopologyByExample.NodecSpace.of_partition
---
## Statement

A space with a [partition topology](../properties/partition-topology.md)
is [nodec](../properties/nodec.md).

## Proof

Every closed set is open, so the closure of any nowhere dense set is
open with empty interior. Hence the set is empty and therefore closed. $\blacksquare$
