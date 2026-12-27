---
name: "ω-resolvability at countable π-character"
kind: general
concerns: {properties: [omega-resolvable, countable-pi-character]}
status: lean
lean: TopologyByExample.OmegaResolvableSpace.iff_infinite_open
---
## Statement

A space of [countable π-character](../properties/countable-pi-character.md)
is [ω-resolvable](../properties/omega-resolvable.md) if and only if all its nonempty open sets are infinite.

## Proof

One direction is the [open set bound](omega-resolvable-infinite-open.md).
Suppose every nonempty open set is infinite and fix such a set $U$.
At each $x\in U$ choose a local π-base $(B_j(x))_{j\in\mathbb N}$
of nonempty open sets contained in $U$. To obtain this, keep the
members of a countable local π-base contained in $U$, allowing
repetitions. They refine every neighbourhood of $x$ since one
can first intersect it with $U$.

Choose distinct points $x_0,x_1,\ldots$ of $U$. Start anywhere
and at step $1+p(p(i,j),k)$ choose a fresh point in $B_j(x_i)$,
where $p$ is a bijection from $\mathbb N^2$ to $\mathbb N$ with
$p(a,b)\ge a$, for example the Cantor pairing function. The point
$x_i$ is already chosen and only finitely many points are forbidden.
For each $k$ collect the points chosen at steps with last index $k$.
These sets are pairwise disjoint and each has every $x_i$ in its
closure. Thus their closures coincide and the
[local sequence test](omega-resolvable-local-sequences.md) applies. $\blacksquare$
