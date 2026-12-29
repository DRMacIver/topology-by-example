---
name: Cofinite markers over a maximal almost disjoint family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MadMarkers.FlatSpace
  module: TopologyByExample.Spaces.MadMarkerSpaces
forms:
  subject: the space with cofinite markers over a maximal almost disjoint family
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
* If $U$ contains a row point or a marker, then $U$ contains all but
  finitely many row points and all but finitely many markers.

To enforce the last condition at a row point, it suffices to require
all but finitely many markers there. This puts some marker in $U$,
which in turn requires all but finitely many row points.

The empty set and the whole space satisfy the conditions. The
conditions persist under arbitrary unions and finite intersections,
since a finite union of finite sets of exceptions is finite.

## Description

The root lies in the closure of the $d_n$ but no sequence of them
converges to it. Thus the space is
[not Fréchet–Urysohn](frechet-urysohn.md). The markers allow a
[countable weak base at each point](weakly-first-countable.md)
by testing sequences of row points and markers.

The space is [compact](compact.md) and [$T_{1/2}$](t-half.md), with
a [countable network](countable-network.md) and a
[dense set of isolated points](dense-isolated-points.md). Its
[basis of compact open sets](compact-open-basis.md) makes it
[locally compact](../../theorems/compact-open-basis-implies-locally-compact.md)
and hence [core-compact](../../theorems/locally-compact-implies-core-compact.md).

In the [layered version](../layered-mad-markers/index.md), row
points no longer require any markers, and each marker requires every
strictly higher level. There the markers split into
[discrete levels](../layered-mad-markers/sigma-discrete.md).
