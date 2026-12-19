---
name: A closed embedding of the target for pointwise convergence
kind: general
concerns:
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.isClosedEmbedding_postcomp
---
## Statement

Let $j\colon Y\to Z$ be a closed embedding. For any space $X$,
postcomposition gives a closed embedding of
[pointwise function spaces](../operators/pointwise-function-space.md)
$$
C_p(X,Y)\longrightarrow C_p(X,Z),\qquad f\longmapsto j\circ f.
$$

## Proof

The product map $Y^X\to Z^X$ is an embedding, since each coordinate
is embedded by $j$. Restricting to continuous functions therefore
gives an embedding into $C_p(X,Z)$.

Its image consists of all continuous maps $g\colon X\to Z$ taking
values in $j(Y)$. Indeed, $j^{-1}\colon j(Y)\to Y$ is continuous,
so every such $g$ factors continuously through $j$. For each $x\in X$
the condition $g(x)\in j(Y)$ is closed by continuity of evaluation.
Intersecting these conditions gives a closed image. $\blacksquare$
