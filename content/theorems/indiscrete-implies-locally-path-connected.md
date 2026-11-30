---
name: Indiscrete spaces are locally path connected
kind: implication
hypotheses: [indiscrete]
conclusion: locally-path-connected
cross_ids:
  pi-base: [T000296, T000553, T000854, T000857, T000869]
status: lean
lean: instance
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be indiscrete and $x \in X$. The only open set containing $x$ is $X$, so
the only neighbourhood of $x$ is $X$. It is path connected, by the theorem that
[indiscrete spaces are path connected](indiscrete-implies-path-connected.md), so
it is a path connected neighbourhood of $x$ inside every neighbourhood of $x$.
$\blacksquare$
