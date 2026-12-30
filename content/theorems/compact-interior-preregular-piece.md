---
name: A compact set with interior contains a preregular one when every point has a preregular neighbourhood
kind: general
concerns: {properties: [compact, r1]}
status: lean
lean: TopologyByExample.CompactCharts.exists_compact_piece
---
## Statement

Suppose that each point of $X$ has a [preregular](../properties/r1.md)
neighbourhood. Every [compact](../properties/compact.md) subset $K$ of
$X$ with nonempty interior contains a compact preregular subset with
nonempty interior in $X$.

## Proof

Preregularity passes to subspaces, so the interiors of the given
neighbourhoods are preregular. Take a finite cover of $K$ by such
open subspaces. The boundary of
each of these subspaces is nowhere dense, so choose $x$ in the interior
of $K$ off all their boundaries. Fix an open preregular neighbourhood
$A$ of $x$.

Each $y\in K\setminus A$ has an open neighbourhood disjoint from some
neighbourhood of $x$. Indeed, take a member $H$ of the cover containing
$y$. If $x\notin H$, then $x\notin\overline H$ by the choice of $x$.
Otherwise $A\cap H$ distinguishes $x$ from $y$ in $H$, where preregularity
gives disjoint open neighbourhoods. These are open in $X$ as well.

Take finitely many of the neighbourhoods of $y$ covering the compact set
$K\setminus A$. Their union misses a neighbourhood of $x$. Removing
this open union from $K$ leaves a compact neighbourhood of $x$ contained
in $A$, hence preregular. $\blacksquare$
