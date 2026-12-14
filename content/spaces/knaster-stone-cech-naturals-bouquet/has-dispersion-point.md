---
value: true
status: lean
lean: instance
---
## Proof

The space $\beta\mathbb{N}$ is totally disconnected: it is [Hausdorff](../stone-cech-naturals/t2.md) and [extremally disconnected](../stone-cech-naturals/extremally-disconnected.md), so for distinct points $x, y$ with disjoint open neighbourhoods $U \ni x$ and $V \ni y$, the closure of $U$ is clopen and misses $y$. The [proof for the bouquet over the Tychonoff plank](../knaster-tychonoff-plank-bouquet/has-dispersion-point.md) uses of the plank only that it is nonempty and totally disconnected, and applies word for word: the bouquet is a union of connected copies of the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) through the apex, and removing the apex leaves a space that maps continuously and injectively into the product of $\beta\mathbb{N}$ with the fan minus its apex, which is totally disconnected. $\blacksquare$
