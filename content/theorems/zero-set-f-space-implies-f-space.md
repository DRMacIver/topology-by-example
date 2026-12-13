---
name: Separation by disjoint zero sets implies disjoint closures
kind: implication
hypotheses: [zero-set-f-space]
conclusion: f-space
status: lean
lean: TopologyByExample.zeroSetF_fSpace
---
## Statement

Every [F-space in the zero-set sense](../properties/zero-set-f-space.md)
is an [F-space](../properties/f-space.md).

## Proof

Disjoint cozero sets lie in disjoint zero sets. These are closed, so they
contain the respective closures as well. $\blacksquare$
