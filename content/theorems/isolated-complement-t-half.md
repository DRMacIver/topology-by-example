---
name: 'The half separation axiom on a space with dense isolated points'
kind: general
concerns:
  properties: [t-half, t1]
status: lean
lean: TopologyByExample.THalfSpace.iff_of_isClosedEmbedding
---
## Statement

Let $F$ be a closed subspace of $X$ whose complement is dense and
consists of isolated points. Then $X$ is [$T_{1/2}$](../properties/t-half.md)
if and only if $F$ is [$T_1$](../properties/t1.md).

## Proof

Since $X\setminus F$ is dense, no point of $F$ is isolated in $X$.
Thus $T_{1/2}$ says precisely that the singletons in $F$ are closed
in $X$, equivalently closed in $F$ since $F$ is closed. $\blacksquare$
