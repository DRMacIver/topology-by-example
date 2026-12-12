---
name: Anticompact spaces are coherent
kind: implication
hypotheses: [anticompact]
conclusion: coherent
status: lean
lean: TopologyByExample.coherentSpace_of_anticompactSpace
---
## Statement

Every [anticompact](../properties/anticompact.md) space is [coherent](../properties/coherent.md).

## Proof

Any two compact saturated subsets are finite, so their intersection is
finite and hence compact. $\blacksquare$
