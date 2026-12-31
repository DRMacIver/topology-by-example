---
name: Splitting a compact nowhere dense plane set along thin sections
kind: general
concerns: {properties: [compact, baire]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Sparse.split
---
## Statement

Let $D$ be a [compact](../properties/compact.md) subset of
$\mathbb R^2\times\{0\}$ with empty interior in that plane.
Let $K,L\subseteq D$ be disjoint compact sets. There are compact
sets $E,F$ such that
$$
D=E\cup F,\qquad E\cap K=F\cap L=\varnothing
$$
and each of the three coordinate projections of $E\cap F$ is
[nowhere dense](../properties/baire.md) in $\mathbb R$.

## Proof

For each bounded open interval $I$ with rational endpoints let
$G_I$ be the set of $x$ such that $(x,y,0)\notin D$ for some
$y\in I$. Each $G_I$ is open by closedness of $D$ and dense
since $D$ contains no nonempty open rectangle. Their intersection
is dense by the [Baire category theorem](completely-metrizable-implies-baire.md)
on the real line.

At each $x$ in the intersection the section of $D$ at $x$ projects
to a closed set with empty interior on the $y$-axis. Its other two
projections have at most one point each. Exchanging $x$ and $y$
gives a dense set of horizontal levels with the same property.

For $k\in K$ and $\ell\in L$ take a coordinate in which they
differ. Choose one of these levels strictly between their two
values. The corresponding open half-plane containing $k$ misses
$\ell$ even in its closure. For fixed $k$, the complements of
these closures cover $L$. Intersect finitely many of the
half-planes to obtain a neighbourhood of $k$ whose closure
misses $L$. A finite union of such neighbourhoods covers $K$.
Write $U$ for this open union, taking $U=\varnothing$ if $K$ is
empty and the whole plane if $K$ is nonempty and $L$ is empty.

Put $E=D\setminus U$ and $F=D\cap\overline U$, taking the closure
in the plane. Their intersection lies in the union of the finitely
many chosen sections, since away from the cutting lines membership
in $U$ is locally constant. Each coordinate projection is therefore
contained in a finite union of closed nowhere dense sets, as
required. $\blacksquare$
