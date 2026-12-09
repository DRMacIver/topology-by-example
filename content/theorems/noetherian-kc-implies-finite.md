---
name: Noetherian KC spaces are finite
kind: implication
hypotheses: [noetherian, kc-space]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_noetherian_of_kcSpace
---
## Statement

Every [Noetherian](../properties/noetherian.md) [KC](../properties/kc-space.md) space is [finite](../properties/finite.md).

## Proof

In a Noetherian KC space every subset is compact and hence closed, so the space is both discrete and compact, and therefore finite. $\blacksquare$
