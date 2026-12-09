---
name: Finite spaces are Noetherian
kind: implication
hypotheses: [finite]
conclusion: noetherian
status: lean
lean: instance
---
## Statement

Every [finite](../properties/finite.md) space is [Noetherian](../properties/noetherian.md).

## Proof

A finite space has only finitely many subsets, so every ascending chain of open subsets eventually stabilises. $\blacksquare$
