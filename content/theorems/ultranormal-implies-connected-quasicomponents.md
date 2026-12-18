---
name: Ultranormal spaces have connected quasicomponents
kind: implication
hypotheses: [ultranormal]
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.UltranormalSpace.connectedQuasicomponents
---
## Statement

Every [ultranormal](../properties/ultranormal.md) space has
[connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

Two points in different connected components lie in disjoint closed
sets, namely their components. Ultranormality separates these sets by
a clopen set. $\blacksquare$
