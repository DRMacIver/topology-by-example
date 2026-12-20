---
name: Choosing the columns
order: 3
status: lean
lean: TopologyByExample.CylinderHeights.existence
---
## Statement

The [construction](../index.md) admits a choice of pairwise distinct
$b_E\in E_0\setminus(M\times\beta\mathbb N)$.

## Proof

The singleton $\{\infty\}$ and the sets $[A]$ for countable $A\subseteq D$
form a network for $H$. Indeed a basic neighbourhood in $S$ of any
ultrafilter can be shrunk by intersecting its defining set with a
countable member of that ultrafilter. Since there are at most
$\mathfrak c$ countable subsets of $D$ and $\beta\mathbb N$ has a base
of size at most $\mathfrak c$, their product $B$ has a network of size
at most $\mathfrak c$. Every open set is a union of network members.
There are therefore at most $2^{\mathfrak c}$ closed sets and at most
that many families of them indexed by the rationals.

If $E_0$ has infinite projection onto $H$, this projection is closed
by compactness, so has [size at least $2^{\mathfrak c}$](labels-large.md).
Removing $M$ leaves at least that many points. If the projection is
finite, some section of $E_0$ at a point outside $M$ is infinite.
It is an infinite closed subset of $\beta\mathbb N$, hence
[contains a copy](../../../theorems/stone-cech-infinite-closed-copy.md)
of [size $2^{\mathfrak c}$](../../stone-cech-naturals/cardinality-2-to-c.md).
In either case the [distinct representatives lemma](../../../theorems/distinct-large-representatives.md)
applies. $\blacksquare$
