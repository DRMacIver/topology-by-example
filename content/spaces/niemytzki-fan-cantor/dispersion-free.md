---
value: false
status: lean
lean: TopologyByExample.NiemytzkiFanCantor.not_dispersionFree
---
Write $F$ for the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md)
and $F_+$ for its positive-height part. For $n\in\mathbb N$ put
$\delta_n=1/(2n+4)$ and $s_n=1-2\delta_n$. The dilation
$d_n(x,y)=(\delta_n+s_n x,\delta_n+s_n y)$ fixes the apex $p$ and
preserves each ray. It maps the height interval $[0,1/2]$ onto
$[\delta_n,1/2]$, preserving rationality in both directions. Thus
$F_+=\bigcup_n d_n(F)$. These are continuous images of the
[connected fan](../knaster-kuratowski-fan/connected.md) in the
[Euclidean part](../niemytzki-plane/results/open-half-plane-euclidean.md)
of the plane. They share $p$, so their union is connected.
As $F_+$ is [dense in $X$](separable.md), $X$ is connected.

On $X\setminus\{p\}$ the maps $(a,y)\mapsto (a-y)/(1-2y)\in C$ and
$(a,y)\mapsto y$ are continuous, since the Niemytzki topology is
[finer than the Euclidean topology](../niemytzki-plane/results/finer-than-euclidean.md).
The first is constant on each nonempty connected subset $T$ because the
Cantor set is totally disconnected. Thus $T$ lies on a single ray. If its
heights included two distinct numbers, the interval between them would
include both rational and irrational positive heights. The fan permits
only one of these kinds of positive height below the apex on any one ray.
Hence $T$ has constant height. Every connected subset of the punctured
space has at most one point, so $p$ is a dispersion point. $\blacksquare$
