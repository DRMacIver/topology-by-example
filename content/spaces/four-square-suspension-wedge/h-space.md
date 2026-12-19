---
value: false
status: lean
lean: TopologyByExample.CWFrame.zero_noH
---
Collapsing the suspensions retracts the wedge onto the
[connected](../four-square-complex/connected.md)
[compact](../four-square-complex/compact.md)
[CW-complex](../four-square-complex/cw-complex.md) $X$.
Let $r$ denote this retraction and $p$ the common vertex.
Suppose the wedge has a multiplication $m$ with homotopy unit $e$.
If $e$ lies in $X$, use the inclusion for $j$. Otherwise $r(e)=p$.
In that case choose a path from $p$ to $e$ in the suspension containing
$e$. By homotopy extension for the CW pair $(X,\{p\})$, deform the
inclusion along this path to a map $j$ with $j(p)=e$. The retraction
collapses the path, so $rj$ is homotopic to the identity relative to
$p$. In both cases $r m(j\times j)$ is a multiplication on $X$ with
unit $r(e)$ and both unit homotopies relative to that point.

It is [not rationally acyclic](../four-square-complex/rationally-acyclic.md),
so it is not contractible. It would therefore have
[Euler characteristic zero](../../theorems/cw-compact-connected-h-space-not-contractible-implies-euler-zero.md),
contrary to [the calculation on $X$](../four-square-complex/euler-characteristic-zero.md). $\blacksquare$
