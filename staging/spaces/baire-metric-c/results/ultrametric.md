---
name: The Baire metric is an ultrametric
status: lean
lean: TopologyByExample.BaireMetricC.baireDist_le_max
order: 2
---
## Statement

Let $d$ be the [Baire metric](baire-metric.md) on $D^{\mathbb{N}}$, where $D$ is
the real line with the discrete topology. For all $x, y, z \in D^{\mathbb{N}}$,
$$d(x, z) \le \max(d(x, y), d(y, z)).$$

## Proof

If $x = z$ the left side is $0$. Otherwise let $m$ be the first index with
$x_m \ne z_m$, so that $d(x, z) = 2^{-m}$. Suppose that $d(x, y) < 2^{-m}$ and
$d(y, z) < 2^{-m}$. If $x \ne y$, the first index at which $x$ and $y$ differ is
greater than $m$, so $x_m = y_m$; this also holds if $x = y$. In the same way
$y_m = z_m$. Then $x_m = z_m$, a contradiction. So one of $d(x, y)$ and
$d(y, z)$ is at least $2^{-m} = d(x, z)$. $\blacksquare$

