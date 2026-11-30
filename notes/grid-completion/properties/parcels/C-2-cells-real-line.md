# Parcel C-2: refinements of the real line

Brief for one agent. Size: **medium**. Depends on: T-C (the π-base Baire theorem), T-K (the
isolated-points pseudocompactness theorem), T-P (Jones's lemma for countable paracompactness). Start the
easy facts at once; the three general theorems can be taken as hypotheses until their parcels land.

Read: research §5.3 rows for these spaces; the spaces' pages and Lean files; the existing non-normality
proofs `TopologyByExample.SorgenfreyLine.not_normalSpace_prod` and
`TopologyByExample.RationalSequence.not_normalSpace` and the result
`content/spaces/rational-sequence-topology/results/irrationals-closed-discrete.md` (they supply the
closed discrete sets of size 𝔠).

## Lean file

`lean/TopologyByExample/Wip/GridCellsRealLine.lean`, sections per space.

## The facts

| space | facts |
|---|---|
| K-topology (`KTopology.lean`) | functionally Hausdorff (identity to ℝ continuous); not semiregular (regular open sets are Euclidean-open: **medium**); not pseudocompact (x ↦ x); not totally path disconnected (t ↦ 1 + t); second category (π-base Baire theorem: **medium**) |
| Sorgenfrey line (`SorgenfreyLine.lean`) | second category (π-base Baire theorem) |
| Sorgenfrey plane (`SorgenfreyPlane.lean`) | second category (the same theorem with half-open boxes over ℝ²; neither source knows this cell); not countably paracompact (Jones's lemma for countable paracompactness with the antidiagonal) |
| rational sequence topology (`RationalSequence.lean`) | scattered; not pseudocompact (the integers are a closed discrete set of isolated points); not countably paracompact (Jones's lemma for countable paracompactness: ℚ dense, irrationals closed discrete) |

The Sorgenfrey plane's pseudocompactness and scatteredness and the rational sequence compactification's
values come from the constructions; prove nothing for them.

## Done when

As C-1.
