---
name: The Baire metric induces the topology
status: lean
lean: TopologyByExample.BaireMetricC.exists_metricSpace_baireDist
order: 1
---
## Statement

Let $D$ be the real line with the discrete topology. For sequences
$x, y \in D^{\mathbb{N}}$ let $d(x, x) = 0$ and, for $x \ne y$, $d(x, y) = 2^{-n}$,
where $n$ is the first index with $x_n \ne y_n$. Then $d$ is a metric on
$D^{\mathbb{N}}$ whose open sets are exactly those of the product topology.

## Proof

We first record how $d$ compares sequences. For $x, y$ and $m \in \mathbb{N}$:
if $d(x, y) < 2^{-m}$ then $x_k = y_k$ for all $k \le m$, and if $x_k = y_k$ for
all $k < m$ then $d(x, y) \le 2^{-m}$. Both follow from the definition, the case
$x = y$ included.

*$d$ is a metric.* It is symmetric, nonnegative, and zero only on the diagonal.
It satisfies $d(x, z) \le \max(d(x, y), d(y, z))$, by the
[ultrametric inequality](ultrametric.md), and hence the triangle inequality.

*Product-open sets are $d$-open.* Let $U$ be open in the product topology and
$x \in U$. The sets $N_s$ form a base, so $N_{(x_0, \dots, x_{n-1})} \subseteq U$
for some $n$. If $d(x, y) < 2^{-n}$, then $y$ agrees with $x$ in its first $n$
coordinates, so $B(x, 2^{-n}) \subseteq U$.

*$d$-open sets are product-open.* Let $U$ be $d$-open and $x \in U$, with
$B(x, \varepsilon) \subseteq U$. Choose $n$ with $2^{-n} < \varepsilon$. Every
$y \in N_{(x_0, \dots, x_{n-1})}$ has $d(x, y) \le 2^{-n} < \varepsilon$, so
$N_{(x_0, \dots, x_{n-1})} \subseteq U$. So $U$ is a union of basic open sets.
$\blacksquare$

The argument uses nothing about $D$ beyond its discreteness, so the same metric
induces the topology of the countable power of any discrete space.
