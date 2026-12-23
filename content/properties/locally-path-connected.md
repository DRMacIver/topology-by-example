---
name: Locally path connected
aliases: [locally pathwise connected]
cross_ids:
  steen-seebach: locally-path-connected
  pi-base: P000042
  mathlib: LocallyPathConnectedSpace
lean: LocallyPathConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff
definition_note:
  note: >-
    The prose definition is the formal one: at every point the path connected neighbourhoods form
    a neighbourhood basis. Path connected sets (IsPathConnected) are nonempty there, which is
    automatic for a neighbourhood of a point. The page's equivalent form, a base of open path
    connected sets, is locallyPathConnectedSpace_iff_isOpen_pathComponentIn (path components of
    open sets are open).
  lean: [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
references:
  - {source: willard, locator: "27.4", note: "definition, as locally pathwise connected spaces"}
forms:
  adjective: locally path connected
  predicate: is locally path connected
  negation: is not locally path connected
  plural: are locally path connected
  plural_negation: are not locally path connected
---
## Definition

A space $X$ is **locally path connected** if every point has a neighbourhood base
of [path connected](path-connected.md) sets: for every point $x \in X$ and every
neighbourhood $N$ of $x$ there is a path connected neighbourhood $M$ of $x$ with
$M \subseteq N$.

Equivalently, every point has a neighbourhood base of open path connected sets.

- An open path connected set containing $x$ is in particular a path connected
  neighbourhood of $x$.
- Conversely, let $N$ be a neighbourhood of $x$, let $W$ be its interior, and
  let $P$ be the set of points joined to $x$ by a path in $W$. Then $x \in P$
  (by the constant path) and $P \subseteq W \subseteq N$. Every point on a path
  in $W$ starting at $x$ is joined to $x$ by an initial segment of that path, so
  the path takes all its values in $P$. Any two points of $P$ are therefore
  joined in $P$ by reversing the path from $x$ to the first point and following
  it with the path from $x$ to the second, so $P$ is path connected. Finally,
  $P$ is open: for each $y \in P$ there is a path connected neighbourhood $M$ of
  $y$ with $M \subseteq W$, and concatenating a path in $W$ from $x$ to $y$ with
  a path in $M$ from $y$ to any $z \in M$ shows that $M \subseteq P$. Thus $P$
  is a neighbourhood of each of its points, hence open.

## Motivation

In a locally path connected space every point has arbitrarily small path connected neighbourhoods, so [path components are open](../theorems/locally-path-connected-implies-open-path-components.md) and coincide with components. In particular every [connected locally path connected space is path connected](../theorems/connected-locally-path-connected-implies-path-connected.md). This is why the property is a standard hypothesis for covering spaces. It implies [local connectedness](../theorems/locally-path-connected-implies-locally-connected.md), but not conversely: the [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is locally connected but not locally path connected.
