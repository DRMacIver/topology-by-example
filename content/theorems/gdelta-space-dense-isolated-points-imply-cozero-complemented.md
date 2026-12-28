---
name: 'Cozero complements in $G_\delta$ spaces with dense isolated points'
kind: implication
hypotheses: [gdelta-space, dense-isolated-points]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.DenseIsolatedPoints.cozeroComplemented
---
## Statement

A [$G_\delta$ space](../properties/gdelta-space.md) with a
[dense set of isolated points](../properties/dense-isolated-points.md)
is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Let $I$ be the set of isolated points. For any cozero set $U$ take
$V=I\setminus U$. Since $V$ is open, it is a countable union of
closed sets $F_n$. Each $F_n$ consists of isolated points and is
therefore also open. Its indicator is continuous, making $F_n$
a cozero set. Consequently $V$ is a cozero set, witnessed by
the uniformly convergent sum $\sum_n 2^{-n}\mathbf 1_{F_n}$.
It is disjoint from $U$ and their union contains the dense set $I$.
$\blacksquare$
