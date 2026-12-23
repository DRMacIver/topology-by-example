---
name: Zero-dimensional
aliases: [0-dimensional]
cross_ids:
  steen-seebach: zero-dimensional
  pi-base: P000050
  mathlib: ZeroDimensionalSpace
lean: ZeroDimensionalSpace X
lean_invariant: TopologyByExample.Homeomorph.zeroDimensionalSpace_iff
definition_note:
  note: >-
    The prose defines zero-dimensionality by a base of clopen sets; the formal definition is
    small inductive dimension less than 1 (every point has arbitrarily small open neighbourhoods
    whose boundaries have dimension less than 0, that is, are empty). They agree by
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen. Both hold of the empty space.
  lean: [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
references:
  - {source: willard, locator: "29.4", note: "definition, by neighbourhood bases of open-closed sets"}
  - {source: engelking, locator: "Section 6.2, p. 360", note: "requires a zero-dimensional space to be nonempty and T₁"}
  - {source: encyclopedia-general-topology, locator: "Article f-6, p. 323", note: "requires a zero-dimensional space to be nonempty and T₁"}
forms:
  adjective: zero-dimensional
  predicate: is zero-dimensional
  negation: is not zero-dimensional
  plural: are zero-dimensional
  plural_negation: are not zero-dimensional
---
## Definition

A space $X$ is **zero-dimensional** if the sets that are both open and closed form
a base for its topology: every open set is a union of open and closed sets.

Equivalently, every point has a neighbourhood base of open and closed sets: for
every point $x$ and every open set $W \ni x$ there is an open and closed set $U$
with $x \in U \subseteq W$. This is what it means for the open and closed sets,
which are in particular open, to form a base.

Equivalently, for every closed set $F$ and every point $x \notin F$ there is an
open and closed set containing $x$ and disjoint from $F$: apply the previous form
to the open set $W = X \setminus F$.

## Motivation

In a zero-dimensional space the clopen sets form a base, so every point has arbitrarily small neighbourhoods that are both open and closed. Such a space is [completely regular](../theorems/zero-dimensional-implies-completely-regular.md), and if it is [T₀](../theorems/zero-dimensional-t0-implies-totally-separated.md) it is totally separated. For [compact](compact.md) Hausdorff spaces total disconnectedness is enough to give the property. The [rationals](../spaces/rationals/index.md) and the [Cantor set](../spaces/cantor-set/index.md) are zero-dimensional, and the [Erdős space](../spaces/erdos-space/index.md) is totally separated but not zero-dimensional.

## Conventions

- Some authors additionally require a zero-dimensional space to be nonempty and
  T₁.
- The name comes from dimension theory: a space has *small inductive dimension* at
  most $0$ when every point has arbitrarily small open neighbourhoods with empty
  boundary, and a set has empty boundary exactly when it is open and closed.
