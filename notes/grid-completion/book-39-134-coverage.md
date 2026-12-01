# General order topology and equivalent metrics: source coverage

Audited against the second edition, Example 39, pp. 66–68, and Example 134,
pp. 151–152. These entries describe constructions on variable carriers, so a
single new space row would not represent their content.

## Example 39

The source's open-ray subbasis is exactly the definition on
`content/properties/linearly-orderable.md` and Mathlib's
`OrderTopology.topology_eq_generate_intervals`. Representative spaces already
include the real line, open and closed intervals, countable and uncountable
ordinal spaces, long lines, lexicographic spaces and the double arrow. Their
source identifications and properties are on their individual pages.

| Source material | Exact account |
| --- | --- |
| 1–2: order-convex subsets and maximal convex components | Mathlib's `Set.OrdConnected` and `Set.ordConnectedComponent`; `BookOrderTopology.convex_component_spec` proves the maximal-component description, and `convex_components_eq_of_inter` proves that intersecting components coincide. Each point belongs to its component, giving the disjoint cover. The general theorem page states the maximality result. |
| 3–6: separated sets and complete normality | The existing `linearly-orderable-implies-completely-normal` theorem and Mathlib's complete-normality proof cover the general conclusion. The intermediate source sets are proof devices, not further example spaces. Hausdorffness is separately recorded by `linearly-orderable-implies-t2`. |
| 7: compactness and order completeness | `complete-linearly-orderable-implies-compact` and `compact-linearly-orderable-implies-complete-linearly-orderable`, with the latter explicitly nonempty. The source quantifies over nonempty subsets; the library's complete-order structure also supplies endpoints and the empty-set bounds. For the empty carrier the source's nonempty-subset condition is vacuous and compactness still holds, whereas a `CompleteLinearOrder` structure cannot exist. The existing empty-space page preserves this distinction. |
| 8: connectedness, no jumps and bounded completeness | The new `connected-order-necessary-conditions` theorem proves density and both bounded completeness conclusions. Its existing converse is `dense-complete-order-connected`; this is a genuine two-direction account, not a necessity-only replacement. The precise convention is preconnectedness, allowing the empty space, as on the project's connectedness property page. |
| 9: interior points are cut points | `order-interior-point-disconnects` proves that deleting a point with a point on either side gives a disconnected subspace. This includes the source's connected-ambient case. |

The compactness, connectedness and normality accounts reuse existing proofs.
The finite supplement adds the remaining source-facing statements without
reconstructing those foundations. Both directions of the order-connectedness
criterion are linked explicitly in this audit.

## Example 134

The source changes metrics without changing their topologies. The existing
topological representatives are therefore retained, and metric-dependent
assertions are recorded as results rather than fresh grid rows.

| Item | Exact account |
| --- | --- |
| 1–2: fractional compression and unchanged topology | `BoundedMetrics.fractionMetric_spec` and `fractional-bounded-metric`: the displayed formula, metric axioms, bound and exact topology equality. |
| 3: bounded need not mean totally bounded | `BoundedMetrics.real_fraction_not_totallyBounded`, published on the real-line page. A radius-one-half ball is an ordinary radius-one interval, so finitely many do not cover. |
| 4: iterated compression | `BookIllustrations.iterated_metrics` and `iterated-fractional-metrics`: every iterate is a compatible metric, every positive iterate is bounded, and the exact nth distance is d/(1+nd). |
| 5: truncated metric | `BoundedMetrics.cappedMetric_spec` and `truncated-bounded-metric`: the exact minimum formula, bound, metric and topology equality. |
| 6: closure of an open ball versus the closed ball | `BookIllustrations.capped_balls`, published on the real-line page: the open unit ball is (-1,1), its closure is [-1,1], and the closed unit ball is all of ℝ. |
| 7: countable weighted product metric | `Theorems/FrechetProductMetric.lean` and `frechet-weighted-product-metric`: the displayed metric and its product topology are already integrated. |
| 8: incomplete compressed real metric | `CompressedRealMetric.metric_spec` and `compressed-real-metric` construct the exact metric and identify its topology and isometric image. The new `metric_dist_le`, `metric_dist_nat`, `metric_cauchy_nat` and `metric_nat_not_mapClusterPt` supply the distance comparison and precise integer-sequence illustration. `BookIllustrations.compressed_sequence` is published on the real-line page. |

All eight items have exact accounts. The independently reviewed supplement
retains explicit uniform-space arguments where a carrier has more than one
metric; the ordinary topology does not silently select its ordinary uniformity.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
