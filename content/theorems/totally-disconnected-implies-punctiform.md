---
name: Totally disconnected spaces are punctiform
kind: implication
hypotheses:
- totally-disconnected
conclusion: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.totallyDisconnected_punctiform
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) space is [punctiform](../properties/punctiform.md).

## Proof

In a totally disconnected space every connected subset has at most one point, so in particular every compact connected subset has at most one point. $\blacksquare$
