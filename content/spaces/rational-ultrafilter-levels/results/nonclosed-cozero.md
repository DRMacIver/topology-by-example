---
name: A proper dense cozero set
order: 2
status: lean
lean: TopologyByExample.RationalUltrafilterLevels.nonclosed_cozero
---
## Statement

[The space](../index.md) has a proper dense cozero set.

## Proof

For each $n$, the fibre $B_n=\pi^{-1}(\{\hat n\})$ is clopen since
$\{\hat n\}=\widehat{\{n\}}$ and $\pi$ is continuous. Thus
$$
x\longmapsto\sum_{n=0}^\infty 2^{-n-1}\mathbf{1}_{B_n}(x)
$$
is continuous by uniform convergence. Its cozero set $\bigcup_n B_n$
contains the [dense set of points $d_n$](../separable.md).
It misses every point over a free ultrafilter, such as any
ultrafilter extending the cofinite filter. $\blacksquare$
