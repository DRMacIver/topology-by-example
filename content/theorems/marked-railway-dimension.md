---
name: Dimension of the marked railway tree
kind: transfer
operator: marked-railway
clauses:
  - [~arg1.completely-metrizable, ~arg1.separable, ~arg1.dim-at-most-one, arg1.finite, result.dim-at-most-one]
  - [~arg1.completely-metrizable, ~arg1.separable, ~result.dim-at-most-one, arg1.finite, arg1.dim-at-most-one]
  - [~arg1.completely-metrizable, ~arg1.separable, ~arg1.finite-dimensional, arg1.finite, result.finite-dimensional]
  - [~arg1.completely-metrizable, ~arg1.separable, ~result.finite-dimensional, arg1.finite, arg1.finite-dimensional]
  - [~arg1.completely-metrizable, ~arg1.separable, ~arg1.countable-dimensional, arg1.finite, result.countable-dimensional]
  - [~arg1.completely-metrizable, ~arg1.separable, ~result.countable-dimensional, arg1.finite, arg1.countable-dimensional]
  - [~arg1.completely-metrizable, ~arg1.separable, ~arg1.weakly-infinite-dimensional, arg1.finite, result.weakly-infinite-dimensional]
  - [~arg1.completely-metrizable, ~arg1.separable, ~result.weakly-infinite-dimensional, arg1.finite, arg1.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.MarkedRailway.dimAtMostOne_iff
lean_proof: >-
  ⟨fun hc hs h0 ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.MarkedRailway.dimAtMostOne_iff hn).mpr h0),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.MarkedRailway.dimAtMostOne_iff hn).mp h0),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.MarkedRailway.finiteDimensional_iff hn).mpr h0),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.MarkedRailway.finiteDimensional_iff hn).mp h0),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.MarkedRailway.countableDimensional_iff hn).mpr h0),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.MarkedRailway.countableDimensional_iff hn).mp h0),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.MarkedRailway.weaklyInfiniteDimensional_iff hn).mpr h0),
  fun hc hs h0 ↦ by
    let := hc
    let := hs
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.MarkedRailway.weaklyInfiniteDimensional_iff hn).mp h0)⟩
---
## Statement

Let $Z$ be an infinite Polish space. Its
[marked railway tree](../operators/marked-railway.md) satisfies
each of the following conditions exactly when $Z$ does.

* [Dimension at most one](../properties/dim-at-most-one.md).
* [Finite dimensionality](../properties/finite-dimensional.md).
* [Countable dimensionality](../properties/countable-dimensional.md).
* [Weak infinite dimensionality](../properties/weakly-infinite-dimensional.md).

## Proof

The root is a closed copy of $Z$, so each condition passes from
the tree to $Z$. Conversely the complement of the root is a
countable union of closed subsets of the tree. On this complement
the root coordinate must be an attachment site. Indeed any nonzero
coordinate below the root forces the first child on that branch to
have nonzero coordinate, since all attachment sites away from the
root avoid the origin.

The tree restricted to those countably many root coordinates is a
[union of two zero-dimensional subspaces](../spaces/marker-tree-nat-rigid/dim-at-most-one.md).
Their traces on each closed subset in the cover give dimension at
most one there. By the countable closed sum theorem any positive
integer bound on the covering dimension of $Z$ holds for the whole
tree. Countable dimensionality follows by adjoining the two
zero-dimensional pieces to a countable decomposition of the root.
Each closed piece off the root is countable-dimensional and hence
weakly infinite-dimensional, since it is second countable and
completely normal. If the root is weakly infinite-dimensional,
the union theorem gives the same conclusion for the tree.
