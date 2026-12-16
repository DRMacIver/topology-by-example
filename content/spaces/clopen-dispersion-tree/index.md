---
name: Clopen dispersion tree
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.ClopenDispersionTree.Space
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
forms:
  subject: the clopen dispersion tree
---
## Definition

Let $Z$ be the [compact-transversal Cantor strip](../compact-clopen-transversal/index.md),
with projection $p:Z\to C$ and the continuous section $\sigma:C\to Z$
constructed in its [compact-transversal result](../compact-clopen-transversal/results/compact-transversal.md).
Use the coordinates $b_{n,k}$, completed bands $B_n$, and midpoint sets
$M_n$ from that definition. Let $f_k$ be the midpoint above $b_{0,k}$,
and put $r=\sigma(b_{1,0})$.

Choose a real number $B$ bounding the heights of both $\sigma(C)$ and
$B_0$. For each $k$, choose
$$
u_k=(b_{0,k},t_k),\qquad
3k+B+1\le t_k\le 3k+B+3,
$$
outside every completed band $B_n$. Such a choice is possible because
every vertical interval of length greater than one has points outside
all the bands. Put $S=\{u_k:k\in\mathbb N\}$.
The set $\{r\}\cup\{f_k:k\in\mathbb N\}\cup S$ is closed and discrete.
Choose a compatible complete metric $d$ on $Z$, bounded by one, in which
any two distinct members of this set have distance one.

Take copies $Z_s$ of $Z$ indexed by finite lists $s$ of natural numbers.
Identify $f_k$ in $Z_s$ with $r$ in $Z_{k::s}$. Denote the resulting
point by $v_{k::s}$, and let $v_{[]}$ be the root of $Z_{[]}$.
In addition to distances inside each copy, allow a step of length one
from any gluing point $v_s$ to any point of any copy. Give the resulting set $T$
the infimum of the lengths of finite chains of these steps. Each copy
$Z_s$ retains its metric $d$.

Let $S_T$ be the union of the copies of $S$ in $T$. Identify all points
of $S_T$ to a single point $a$, and equip the resulting set $X$ with the
metric induced by
$$
\rho(x,y)=\min\{d_T(x,y),\ d_T(x,S_T)+d_T(y,S_T)\}.
$$
The **clopen dispersion tree** is this metric space $X$.

## Description

The space is [completely metrizable](completely-metrizable.md) and
[second countable](second-countable.md). The identified point $a$ is a
[dispersion point](has-dispersion-point.md).
Its puncture has
[no countable clopen algebra $\pi$-base](results/puncture-clopen-pi-base.md),
although the continuous binary functions on that puncture form a
[Polish group in the compact-open topology](results/polish-binary-function-group.md).
