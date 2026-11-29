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

Write the underlying set of a finite space as $\{x_0, \dots, x_{n-1}\}$ with the
$x_i$ distinct. The map $x_i \mapsto i$ is an injection into $\mathbb{N}$.
$\blacksquare$
