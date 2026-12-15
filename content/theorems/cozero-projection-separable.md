---
name: Projection along a nonempty separable factor preserves cozero sets
kind: general
concerns:
  properties: [cozero-complemented, separable]
  operators: [product]
status: lean
lean: TopologyByExample.CozeroComplementedSpace.projection
---
## Statement

If $Y$ is nonempty and [separable](../properties/separable.md), the projection
of a [cozero set](../properties/cozero-complemented.md) in $X\times Y$ onto
$X$ is a cozero set.

## Proof

Write the set as $\{(x,y):f(x,y)\ne 0\}$ for a continuous real function
$f$. Let $(y_n)_{n\ge 1}$ be a dense sequence in $Y$. For fixed $x$,
the set of $y$ with $f(x,y)\ne 0$ is open, so it is nonempty exactly when
it contains some $y_n$. The projection is therefore the cozero set of
$$
x\longmapsto \sum_{n\ge 1}2^{-n}\min(1,|f(x,y_n)|),
$$
which is continuous by uniform convergence. $\blacksquare$
