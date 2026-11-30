---
name: "Connectedness and disconnectedness"
properties: [connected, path-connected, locally-connected, locally-path-connected, totally-disconnected, totally-separated, zero-dimensional, t0, t1, t2]
base_spaces: [one-point-space, discrete-naturals, rationals, mysior-space, non-urysohn-space, two-limit-sequence, lexicographic-square, comb-space, cone-lexicographic-square, sierpinski-space, cofinite-reals, unit-interval, indiscrete-pair]
top_space: one-point-space
order: 6
in_progress: true
combine: product
chains:
  - [connected-totally-disconnected-implies-discrete, discrete-implies-locally-connected]
  - [connected-zero-dimensional-implies-indiscrete, indiscrete-implies-locally-path-connected]
  - [locally-connected-totally-disconnected-implies-discrete, discrete-implies-zero-dimensional]
lean_name: S6
lean:
  module: TopologyByExample.Slices.S6.Complete
  correctness: TopologyByExample.Slices.S6.solve_correct_library
  completeness: TopologyByExample.Slices.S6.exists_topCat_realises_iff_consistent
  count: TopologyByExample.Slices.S6.ncard_setOf_realisable
---
This study considers ten properties together: four connectedness properties,
[connected](../properties/connected.md),
[path connected](../properties/path-connected.md),
[locally connected](../properties/locally-connected.md) and
[locally path connected](../properties/locally-path-connected.md); three
disconnectedness properties,
[totally disconnected](../properties/totally-disconnected.md),
[totally separated](../properties/totally-separated.md) and
[zero-dimensional](../properties/zero-dimensional.md); and the separation axioms
[T₀](../properties/t0.md), [T₁](../properties/t1.md) and
[Hausdorff](../properties/t2.md). It determines which of the $2^{10} = 1024$
combinations of these properties occur in a topological space.

Here, unlike in the other studies, examples are combined by
[products](../operators/product.md) rather than by disjoint sums. A disjoint sum
of two nonempty spaces is [never connected](../theorems/sum-not-connected.md),
so sums cannot produce connected examples. A product of two nonempty spaces has
each of the ten properties exactly when both factors do, so products serve in
their place.

## The implications

Ten implications hold directly. Path connected spaces are
[connected](../theorems/path-connected-implies-connected.md), and locally path
connected spaces are
[locally connected](../theorems/locally-path-connected-implies-locally-connected.md);
conversely,
[connected, locally path connected spaces are path connected](../theorems/connected-locally-path-connected-implies-path-connected.md).
[Totally separated spaces are totally disconnected](../theorems/totally-separated-implies-totally-disconnected.md)
and [Hausdorff](../theorems/totally-separated-implies-t2.md),
[totally disconnected spaces are T₁](../theorems/totally-disconnected-implies-t1.md),
[Hausdorff spaces are T₁](../theorems/t2-implies-t1.md) and
[T₁ spaces are T₀](../theorems/t1-implies-t0.md). For zero-dimensional spaces,
[zero-dimensional T₀ spaces are totally separated](../theorems/zero-dimensional-t0-implies-totally-separated.md),
and
[locally connected, zero-dimensional spaces are locally path connected](../theorems/locally-connected-zero-dimensional-implies-locally-path-connected.md).

Three more pass through the properties
[discrete](../properties/discrete.md) and
[indiscrete](../properties/indiscrete.md):

- a connected, totally disconnected space is locally connected, since
  [connected, totally disconnected spaces are discrete](../theorems/connected-totally-disconnected-implies-discrete.md)
  and [discrete spaces are locally connected](../theorems/discrete-implies-locally-connected.md);
- a connected, zero-dimensional space is locally path connected, since
  [connected, zero-dimensional spaces are indiscrete](../theorems/connected-zero-dimensional-implies-indiscrete.md)
  and [indiscrete spaces are locally path connected](../theorems/indiscrete-implies-locally-path-connected.md);
- a locally connected, totally disconnected space is zero-dimensional, since
  [locally connected, totally disconnected spaces are discrete](../theorems/locally-connected-totally-disconnected-implies-discrete.md)
  and [discrete spaces are zero-dimensional](../theorems/discrete-implies-zero-dimensional.md).

Every other implication among the ten properties follows from these thirteen.
Exactly 41 of the 1024 combinations occur: precisely those that violate none of
them. Every other combination is ruled out by one of the thirteen, and each of
the 41 is realised by a product of the examples below. Nothing beyond ZFC is
needed.

## The examples

Each of the ten properties holds of the product of two nonempty spaces exactly
when it holds of both factors; see the theorems for
[connected](../theorems/product-connected.md),
[path connected](../theorems/product-path-connected.md),
[locally connected](../theorems/product-locally-connected.md),
[locally path connected](../theorems/product-locally-path-connected.md),
[totally disconnected](../theorems/product-totally-disconnected.md),
[totally separated](../theorems/product-totally-separated.md),
[zero-dimensional](../theorems/product-zero-dimensional.md),
[T₀](../theorems/product-t0.md), [T₁](../theorems/product-t1.md) and
[Hausdorff](../theorems/product-t2.md) spaces. Hence if two combinations occur in
nonempty spaces, so does the combination in which a property holds exactly when
it holds in both, and every combination that occurs is obtained in this way from
the combinations of the following thirteen spaces, all nonempty:

- the [one-point space](../spaces/one-point-space/index.md), which has all ten
  properties;
- the [countably infinite discrete space](../spaces/discrete-naturals/index.md):
  every property but connected and path connected;
- the [rational numbers](../spaces/rationals/index.md): totally disconnected,
  totally separated, zero-dimensional, T₀, T₁ and Hausdorff, but none of the four
  connectedness properties;
- [Mysior's space](../spaces/mysior-space/index.md): totally disconnected,
  totally separated, T₀, T₁ and Hausdorff, but not zero-dimensional and none of
  the connectedness properties;
- [a countable Hausdorff space that is not Urysohn](../spaces/non-urysohn-space/index.md):
  totally disconnected, T₀, T₁ and Hausdorff, but not totally separated, not
  zero-dimensional and none of the connectedness properties;
- the [convergent sequence with two limits](../spaces/two-limit-sequence/index.md):
  totally disconnected, T₀ and T₁, but not Hausdorff, not totally separated, not
  zero-dimensional and none of the connectedness properties;
- the [lexicographic square](../spaces/lexicographic-square/index.md): connected,
  locally connected, T₀, T₁ and Hausdorff, but not path connected, not locally
  path connected and none of the disconnectedness properties;
- the [comb space](../spaces/comb-space/index.md): connected, path connected, T₀,
  T₁ and Hausdorff, but not locally connected, not locally path connected and
  none of the disconnectedness properties;
- the [cone over the lexicographic square](../spaces/cone-lexicographic-square/index.md):
  connected, path connected, locally connected, T₀, T₁ and Hausdorff, but not
  locally path connected and none of the disconnectedness properties;
- [Sierpiński space](../spaces/sierpinski-space/index.md): all four connectedness
  properties and T₀, but not T₁, not Hausdorff and none of the
  disconnectedness properties;
- the [cofinite topology on the real line](../spaces/cofinite-reals/index.md):
  all four connectedness properties, T₀ and T₁, but not Hausdorff and none of
  the disconnectedness properties;
- the [unit interval](../spaces/unit-interval/index.md): all four connectedness
  properties, T₀, T₁ and Hausdorff, but none of the disconnectedness properties;
- the [two-point indiscrete space](../spaces/indiscrete-pair/index.md): all four
  connectedness properties and zero-dimensional, but not totally disconnected,
  not totally separated, not T₀, not T₁ and not Hausdorff.

None of the thirteen can be omitted: the one-point space is the only one with
all ten properties, and the combination of properties of each of the other
twelve is not obtained, in the way just described, from the remaining spaces.
