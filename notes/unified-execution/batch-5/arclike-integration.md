# Arc-like representation and planarity: integration

The complete parcel consists of eleven handwritten modules and eight theorem
pages. All declarations retain their namespaces. The actual constructions and
their source correspondence are described in research.md. Root independently
read all eleven modules and all eight reader pages; the mathematical review
passes, including the nondegenerate convention and strict diameter equivalence.

## Canonical module map

All destinations are under TopologyByExample.Theorems.

| Wip module | Canonical module |
| --- | --- |
| A3ArcLikeApproximation | ArcLikeApproximation |
| A3InverseApproximationMaps | InverseApproximationMaps |
| A3InverseApproximationLimit | InverseApproximationLimit |
| A3ArcLikeStages | ArcLikeStages |
| A3ArcLikeRepresentation | ArcLikeRepresentation |
| A3InverseApproximationConjugacy | InverseLimitConjugacy |
| A3ArcLikeOntoRepresentation | ArcLikeOntoRepresentation |
| A3ArcLikeCharacterization | ArcLikeCharacterization |
| A3ArcLikePlaneCharts | ArcLikePlaneCharts |
| A3ArcLikePlaneStages | ArcLikePlaneStages |
| A3ArcLikePlanarity | ArcLikePlanarity |

Replace the internal Wip imports according to this map. Add all eleven modules
to the library root; promote the eight pages to content/theorems. No bibliography
addition, space record, property value or source-layer edit is needed. Do not
promote A3ArcLikeContentCheck: it is the generated scratch assertion endpoint.

## Exact scope and boundary cases

The compact metric interval-map condition requires maps onto the nondegenerate
unit interval. It excludes the empty space and singleton, in accordance with
Nadler's definitions 2.11–2.12 (p. 24) and specialization 2.23 (p. 27).
HasIntervalMaps.continuum proves nonemptiness, connectedness and nontriviality;
hasIntervalMaps_iff_fiber_diameter proves equivalence to strict fibre diameter.
Reader pages use the explicit term nondegenerate arc-like continuum.

Approximate interval factorization constructs its map by a finite partition of
unity. The retained-radius recursion constructs the inverse system and its
homeomorphism. Normalization restricts to actual coordinate images and
conjugates each nondegenerate closed interval to I; every resulting bond is
onto. This proves the full iff, not merely an implication from a supplied
inverse system. The small-radius invariant makes every coordinate image
nondegenerate, so no finite-prefix deletion is needed.

The plane construction uses the already canonical traversalChart and actual
uniformly convergent ambient-chart approximations. Every earlier quantitative
separation survives the chosen tail errors. The result is an actual closed
embedding, without assuming a planar realization or a general ambient-extension
theorem. Only the interval specialization of the source's flat-embedding method
is needed and claimed.

The approximate-system theorem itself assumes only a compact topological
domain. Its separation and onto-coordinate hypotheses produce the continuous
bijection to the Hausdorff inverse limit; no missing Hausdorff assumption on
the domain is required. Empty domains cannot supply its onto interval maps.
The uniform-control lemma includes empty domains and empty bad-pair sets.

## Completion and continuation

This parcel completes the arc-like half of T10. Together with the canonical
full standard-definition monotone dendrite theorem, including non-onto bonds,
it discharges T10. It does not discharge S23, S24 or Miller: the genuine
sine-insertion continuum, universal dendrite and CH Cantor-strip selection
construction remain the next substantial continuum parcels.

Focused finishing evidence and frozen input hashes are recorded in the ignored
worker handback. No full build, full lint, pytest, site build or CI wait belongs
to this worker handback; the coordinator runs the next combined gate.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
