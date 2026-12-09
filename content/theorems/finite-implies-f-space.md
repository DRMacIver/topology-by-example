---
name: Every finite space is an F-space
kind: implication
hypotheses: [finite]
conclusion: f-space
status: lean
lean: TopologyByExample.finite_fSpace
---
## Statement

Every [finite](../properties/finite.md) space is an [F-space](../properties/f-space.md).

## Proof

Let $f : X \to \mathbb{R}$ be continuous on a finite space $X$. Its image $f(X)$ is finite, so $f(X) \setminus \{0\}$ is finite and hence closed in $\mathbb{R}$. Consequently the cozero set $\{x \in X : f(x) \ne 0\} = f^{-1}(f(X) \setminus \{0\})$ is closed in $X$. Every cozero set equals its own closure, so any two disjoint cozero sets automatically have disjoint closures. $\blacksquare$
