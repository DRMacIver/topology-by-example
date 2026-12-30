---
name: Countably closed families force infinite dimension in modified layers
kind: general
concerns: {properties: [finite-dimensional, countable-pi-weight, extremally-disconnected]}
status: lean
lean: TopologyByExample.SpreadClosure.dimension_of_rows
---
## Statement

Let $X$ be a regular Hausdorff extremally disconnected space without
isolated points, of countable $\pi$-weight. Suppose $\ell:X\to P$
is a labelling by a join semilattice such that every infinite subset
of $X$ accumulates in every layer. Suppose further that $X$ has
pairwise disjoint countably closed sets $H_n$ with a common adherent
point $x$. Then the countable modification $Y$ of the
[layered topology](../glossary/layered-topology.md) is not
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
