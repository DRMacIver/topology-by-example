---
name: 'An order-two refinement tested on a countable family of maps'
kind: general
concerns:
  properties: [countably-metacompact, meta-lindelof, dim-at-most-one, compact, second-countable]
status: lean
lean: TopologyByExample.TailDimension.family_cover
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md), with
[dimension at most one](../properties/dim-at-most-one.md).
Let $(f_a:M\to X)_{a\in A}$ be a nonempty countable family of continuous
maps from a nonempty [compact](../properties/compact.md)
[second countable](../properties/second-countable.md) space $M$.
Give each $x\in X$ an open neighbourhood $W_x$.

There are sets $U_i\subseteq W_{r(i)}$ for $i\in\mathbb N$ and
$r(i)\in X$, covering all the images, with no point in more than
two sets and $f_a^{-1}(U_i)$ open for every $a,i$.

## Proof

The union $S$ of the images has a countable dense subset. Take a
point-countable open refinement of the given cover. Only countably
many members meet $S$, since each of these contains a point of that
dense subset. They cover $\overline S$. Choose a containing $W_x$
for each and add $X\setminus\overline S$ to obtain a countable open
cover of $X$. Take a point-finite open refinement, grouping its
members by a containing member of the countable cover. This gives
a countable point-finite open cover. If it is finite, pad the sequence
with empty sets.

Enumerate the maps, with repetitions if necessary. The union $K_m$
of the first $m$ images is a continuous image of the disjoint sum of
$m$ copies of $M$, a compact sequential space. The
[point closures are compact](meta-lindelof-countably-metacompact-point-closures.md).
Hence [adherence on compact sequential images](dimension-one-bounded-sequential-images.md)
supplies the hypothesis of the [order-two shrinking theorem](order-two-compact-tests.md)
for the $K_m$. The resulting sets have open inverse image under each
$f_a$, since some $K_m$ contains its image. Discard the member assigned
to $X\setminus\overline S$. $\blacksquare$
