---
name: Finite deletion preserves wide connectedness
kind: general
status: lean
lean: TopologyByExample.WidelyConnectedSpace.compl_finite
concerns:
  properties: [connected, t1]
---
## Statement

A space is *widely connected* if it is [connected](../properties/connected.md)
and every connected subspace with at least two points is dense.
If $X$ is widely connected and [$T_1$](../properties/t1.md), then
$X\setminus F$ is widely connected for every finite $F\subseteq X$.

## Proof

Every connected subspace $Y$ of $X$ inherits wide connectedness. A connected
subset of $Y$ with two or more points is dense in $X$, hence in $Y$.

Suppose $X\setminus\{p\}$ has a separation into $U$ and $V$. Since $\{p\}$
is closed, both $U$ and $V$ are open in $X$. The proper closed set
$H=U\cup\{p\}$ is connected. Indeed, if it were disconnected, some nonempty
clopen part of $H$ would miss $p$. This part would be closed in $X$ and
open in $U$, hence open in $X$, contradicting connectedness. Now $H$ has at
least two points, so it must be dense, a contradiction.

Thus each puncture is connected and so widely connected. Repeating the
argument removes any finite set. $\blacksquare$
