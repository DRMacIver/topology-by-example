---
name: Continuous images in Hausdorff spaces are closed
kind: general
concerns:
  properties: [quasi-h-closed, t2]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.isClosed_range
---
## Statement

If $X$ is [quasi-H-closed](../properties/quasi-h-closed.md), $Y$ is
[Hausdorff](../properties/t2.md) and $f:X\to Y$ is continuous, then $f(X)$ is closed in $Y$.

## Proof

For $y\notin f(X)$ choose disjoint open neighbourhoods $U_x$ of $f(x)$ and $V_x$ of $y$
for each $x\in X$. The sets $f^{-1}(U_x)$ cover $X$. Choose finitely many of them whose
closures cover $X$. The intersection of the corresponding $V_x$ is an open neighbourhood of $y$.
It misses $f(X)$ since each $V_x$ misses $\overline{U_x}$, which contains
$f(\overline{f^{-1}(U_x)})$. $\blacksquare$
