---
name: Totally separated
aliases: []
cross_ids:
  steen-seebach: totally-separated
  pi-base: P000048
  mathlib: TotallySeparatedSpace
lean: TotallySeparatedSpace X
lean_invariant: TopologyByExample.Homeomorph.totallySeparatedSpace_iff
definition_note:
  note: >-
    The prose definition unfolds the formal one (the whole space is totally separated: distinct
    points lie in disjoint open sets covering it). The page's clopen form is
    totallySeparatedSpace_iff_exists_isClopen.
  lean: [totallySeparatedSpace_iff_exists_isClopen]
references:
  - {source: engelking, locator: "Section 6.2, Historical and bibliographic notes, p. 369", note: "calls the spaces in which the quasi-component of every point is the point itself totally disconnected"}
  - {source: encyclopedia-general-topology, locator: "Article f-6, p. 323", note: "calls a space totally disconnected when its clopen sets separate its points"}
forms:
  adjective: totally separated
  predicate: is totally separated
  negation: is not totally separated
  plural: are totally separated
  plural_negation: are not totally separated
---
## Definition

A space $X$ is **totally separated** if for any two distinct points $x$ and $y$
there are disjoint open sets $U \ni x$ and $V \ni y$ with $U \cup V = X$.

Equivalently, for any two distinct points $x$ and $y$ some set that is both open
and closed contains $x$ but not $y$. With $U$ and $V$ as above, $U = X \setminus V$
is such a set; conversely, if $U$ is open and closed with $x \in U$ and $y \notin U$,
then $U$ and $V = X \setminus U$ are as required.

Equivalently, the intersection of the open and closed sets containing a point $x$
(the *quasi-component* of $x$) is $\{x\}$ for every $x$: this says exactly that
every $y \ne x$ lies outside some open and closed set containing $x$.

## Motivation

In a totally separated space any two points are separated by a clopen set. The property lies between being [zero-dimensional and T₀](../theorems/zero-dimensional-t0-implies-totally-separated.md) and being [totally disconnected](../theorems/totally-separated-implies-totally-disconnected.md), and it implies being [functionally Hausdorff](../theorems/totally-separated-implies-functionally-hausdorff.md). The [Erdős space](../spaces/erdos-space/index.md) is totally separated but not zero-dimensional. For [compact](compact.md) Hausdorff spaces all three conditions agree.

## Conventions

- Some authors call these spaces *totally disconnected*, and call the spaces in
  which every connected subset has at most one point, the
  [totally disconnected](totally-disconnected.md) spaces defined here,
  *hereditarily disconnected*.
