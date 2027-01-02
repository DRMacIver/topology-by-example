---
name: 'An order-two refinement tested on a countable family of maps'
kind: general
concerns:
  properties: [compact-point-closures, meta-lindelof, dim-at-most-one, compact, second-countable]
status: lean
lean: TopologyByExample.TailDimension.family_cover
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md), with
[compact point closures](../properties/compact-point-closures.md) and
[dimension at most one](../properties/dim-at-most-one.md).
Let $(f_a:M\to X)_{a\in A}$ be a nonempty countable family of continuous
maps from a nonempty [compact](../properties/compact.md)
[second countable](../properties/second-countable.md) space $M$.
Give each $x\in X$ an open neighbourhood $W_x$.

There are sets $U_i\subseteq W_{r(i)}$ for $i\in\mathbb N$ and
$r(i)\in X$, covering all the images, with no point in more than
two sets and $f_a^{-1}(U_i)$ open for every $a,i$.

## Proof

The union $S$ of the images has a countable dense subset.
Its closure $Y$ is Lindelöf. Indeed, extend any open cover of $Y$
to one of $X$ and take a point-countable open refinement. Only
countably many members meet $S$, since each such member contains a
point of that dense subset. These members cover $Y$. In particular,
countably many of the $W_x$ cover $Y$.

Enumerate the maps, with repetitions if necessary. The union $K_m$
of the first $m$ images is a continuous image of the disjoint sum of
$m$ copies of $M$, a compact sequential space. As point closures are
compact, [adherence on compact sequential images](dimension-one-bounded-sequential-images.md)
supplies the hypothesis of the [order-two refinement theorem](order-two-lindelof-tests.md)
for the $K_m$. The resulting sets have open inverse image under each
$f_a$, since some $K_m$ contains its image. $\blacksquare$
