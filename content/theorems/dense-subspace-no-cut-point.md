---
name: "A connected dense subspace without cut points"
kind: general
concerns:
  properties: [has-cut-point, connected, t1]
status: lean
lean: TopologyByExample.CutMore.dense
---
## Statement

Let $f:X\to Y$ be a continuous injection with dense image in a $T_1$
space. If $X$ is connected and has no cut point, then $Y$ has no cut point.

## Proof

For $y\in Y$, the set $f(X)\setminus\{y\}$ is a continuous image of
$X$ or of $X$ with one point removed, hence is connected. It is dense
in $Y\setminus\{y\}$ because the latter is open in $Y$. Thus this
punctured space is connected. $\blacksquare$
