---
name: Layered markers over a maximal almost disjoint family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MadMarkers.LayeredSpace
  module: TopologyByExample.Spaces.MadMarkerSpaces
forms:
  subject: the space with layered markers over a maximal almost disjoint family
---
## Definition

Fix an infinite [maximal almost disjoint family](../../glossary/almost-disjoint-family-and-tower.md)
$\mathcal A$ of infinite subsets of $\mathbb N$. Distinct members have
finite intersection, and every infinite subset of $\mathbb N$ meets
some member in an infinite set. To obtain such a family, start with
a partition $\mathbb N=\bigsqcup_{i\in\mathbb N}A_i$ into infinite
sets. Extend it by Zorn's lemma, since the union of a chain of almost
disjoint families is almost disjoint.

Take a point $p$, points $d_n$ for $n\in\mathbb N$, and a point
$y_A$ for each $A\in\mathcal A$. Call the $y_A$ the *row points*.
Adjoin a set $M$ of *markers* consisting of a root $z_*$ at level
$0$ and markers $z_{k,r}$ at level $k+1$ for each $k\in\mathbb N$
and $r\in\mathbb R$. All these points are distinct.

A set $U$ is open exactly when it satisfies the following conditions.

* If $U$ is nonempty, then $p\in U$.
* If $y_A\in U$, then $d_n\in U$ for all but finitely many $n\in A$.
* If a marker lies in $U$, then $U$ contains every marker of strictly
  greater level and all but finitely many row points.

The empty set and the whole space satisfy the conditions. The
conditions persist under arbitrary unions and finite intersections,
since a finite union of finite sets of exceptions is finite.

## Description

Each level of markers is discrete, and the full space is
[σ-discrete](sigma-discrete.md). Every positive level carries enough
markers to test all injective sequences of row points. This gives
[weak first countability](weakly-first-countable.md), yet the space is
[not Fréchet–Urysohn](frechet-urysohn.md) at the root.

The space is [compact](compact.md) and [T₀](t0.md), with a
[dense set of isolated points](dense-isolated-points.md). Its
[basis of compact open sets](compact-open-basis.md) makes it
[locally compact](../../theorems/compact-open-basis-implies-locally-compact.md)
and hence [core-compact](../../theorems/locally-compact-implies-core-compact.md).

In the [cofinite version](../cofinite-mad-markers/index.md), a
neighbourhood of any row point or marker contains all but finitely
many of both kinds of points. This leads to a
[countable network](../cofinite-mad-markers/countable-network.md).
