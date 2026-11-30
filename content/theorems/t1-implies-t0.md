---
name: T₁ spaces are T₀
kind: implication
hypotheses: [t1]
conclusion: t0
status: lean
lean: instance
cross_ids:
  pi-base: [T000119]
  mathlib: T1Space.t0Space
---
## Statement

Every [T₁](../properties/t1.md) space is [T₀](../properties/t0.md).

## Proof

Let $x \ne y$. Since $\{y\}$ is closed, $X \setminus \{y\}$ is an open set
containing $x$ but not $y$. $\blacksquare$
