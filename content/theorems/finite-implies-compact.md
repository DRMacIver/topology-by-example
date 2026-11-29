---
name: Finite spaces are compact
kind: implication
hypotheses: [finite]
conclusion: compact
status: lean
lean: Finite.compactSpace
---
## Statement

Every finite space is compact.

## Proof

A finite space has only finitely many open sets, so every open cover is finite,
and is its own finite subcover. $\blacksquare$
