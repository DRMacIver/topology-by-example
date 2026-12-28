---
name: Coherence of nodec spaces with countably many regular open sets
kind: implication
hypotheses: [nodec, countably-many-regular-open-sets]
conclusion: coherent
status: lean
lean: TopologyByExample.NodecSpace.coherent
---
## Statement

A [nodec](../properties/nodec.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [coherent](../properties/coherent.md).

## Proof

The intersection of two compact saturated sets is compact since
[every subset of the first is compact](nodec-countable-regular-opens-compact-subsets.md).
$\blacksquare$
