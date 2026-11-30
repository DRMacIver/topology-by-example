---
value: false
status: lean
lean: TopologyByExample.RealsCocountablePoint.not_pathPreconnectedSpace
---
We show that no path joins $0$ to $\infty$. The set $\mathbb{R}$ is open in $X$. It is
*sequentially closed*: if a sequence of reals converges to a point $p$ of $X$, then
$p \ne \infty$, since [no sequence of reals converges to $\infty$](results/no-sequence-converges-to-infinity.md),
so $p \in \mathbb{R}$. By the theorem that
[a path cannot leave an open sequentially closed set](../../theorems/open-sequentially-closed-set-traps-paths.md),
every path starting at $0$ ends in $\mathbb{R}$, so not at $\infty$. $\blacksquare$
