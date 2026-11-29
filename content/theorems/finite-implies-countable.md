---
name: Finite spaces are countable
kind: implication
hypotheses: [finite]
conclusion: countable
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000187]
---
## Statement

Every finite space is countable.

## Proof

A finite set $\{x_0, \dots, x_{n-1}\}$ with distinct $x_i$ injects into
$\mathbb{N}$ by $x_i \mapsto i$. $\blacksquare$
