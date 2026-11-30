---
name: R₀ T₀ spaces are T₁
kind: implication
hypotheses: [r0, t0]
conclusion: t1
status: lean
lean: instance
cross_ids:
  pi-base: [T000288]
---
## Statement

Every [R₀](../properties/r0.md) [T₀](../properties/t0.md) space is
[T₁](../properties/t1.md).

## Proof

Let $X$ be R₀ and T₀, and let $x \ne y$ be points of $X$. We show that some open
set contains $x$ but not $y$. Suppose not: then every open set containing $x$
contains $y$, that is, $x \in \overline{\{y\}}$. Since $X$ is R₀,
$y \in \overline{\{x\}}$ as well, so every open set containing $y$ contains $x$.
Then $x$ and $y$ lie in exactly the same open sets, contrary to $X$ being T₀. Exchanging the roles of $x$ and $y$ gives an open set containing $y$ but not $x$.
$\blacksquare$
