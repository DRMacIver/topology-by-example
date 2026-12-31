---
name: Disjoint countably closed sets with a common adherent point make a modified layered space infinite-dimensional
kind: general
concerns: {properties: [finite-dimensional, countable-pi-weight, extremally-disconnected]}
status: lean
lean: TopologyByExample.SpreadClosure.dimension_of_rows
---
## Statement

Let $X$ be a [regular](../properties/regular.md) [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space without isolated points, of
[countable $\pi$-weight](../properties/countable-pi-weight.md).
Let $\ell:X\to P$ be a labelling by a join semilattice such that every
infinite subset of $X$ accumulates in every layer $\ell^{-1}(p)$. Let $Y$
be the [countable modification](countable-modification-local-pi-bases.md)
of the [layered topology](../glossary/layered-topology.md) on $X$. Call a set
countably closed if it contains the closure of each of its countable
subsets. If $X$ has pairwise disjoint countably closed sets $H_n$, for
$n\in\mathbb N$, whose closures have a common point $x$, then $Y$ is not
[finite-dimensional](../properties/finite-dimensional.md).

## Proof

Each $H_n$ is closed in $Y$, since the layered closure of any
countable subset of $H_n$ is contained in its original closure.
Let $V_i$ be open neighbourhoods of the first $m$ of these sets
in $Y$. By the [closure formula](modified-layers-open-closures.md),
each $\overline{V_i}^{\,Y}$ is closed in the original topology and
therefore contains $x$.

In an extremally disconnected space, if a point lies in the
closures of finitely many open sets, it lies in the closure of
their intersection. For two such sets $U,V$, intersect a given
open neighbourhood of the point with the open set $\overline U$.
This meets $V$, so the original neighbourhood meets $U\cap V$.
The finite case follows by induction.

The closure formula also gives extremal disconnectedness of $Y$.
Thus the $V_i$ meet, and the
[closed family obstruction](unbounded-dimension-closed-families.md)
applies. $\blacksquare$
