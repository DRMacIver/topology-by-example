---
name: KC nodec spaces are strongly KC
kind: implication
hypotheses: [nodec, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.NodecSpace.stronglyKC
---
## Statement

Every [KC](../properties/kc-space.md) [nodec](../properties/nodec.md)
space is [strongly KC](../properties/strongly-kc.md).

## Proof

A countably compact subspace is again
[nodec](subspace-nodec.md), so it is
[compact](nodec-countably-compact-imply-compact.md).
The KC assumption therefore makes it closed. $\blacksquare$
