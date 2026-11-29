---
name: Finite spaces are second countable
kind: implication
hypotheses: [finite]
conclusion: second-countable
axioms: []
status: lean
lean: instance
---
## Statement

Every finite space is second countable.

## Proof

A finite set has finitely many subsets, so a finite space has finitely many open
sets. The family of all open sets is a base, and it is finite, hence countable.
$\blacksquare$
