# Remaining geometry for Good's manifold

The ordinal foundation is proved. The manifold and its six anticipated study
patterns are not yet proved. This note proposes proof-development parcels;
none of the topological statements below is to be introduced as an axiom.

## Available ordinal input

`GoodDowker.OrdinalDowker (h : OrdinalCombinatorics.ClubGuessingStar)` is the
actual constructed ordinal space. `ordinal_properties`, `ordinal_compact_bases`
and `ordinal_initial_segments` expose its normality, the two obstructions,
compact clopen bases, and countable metrizable clopen initial segments.
The lower-level attachment pieces are the explicit sets `piece G level a j`;
`basic_limit` gives their precise tail decomposition and `trimIndex_spec`
their disjoint ordinal interval supports. No auxiliary topological existence
hypothesis is required.

## Parcel A: one controlled planar attachment

Use an explicit planar slit or Prüfer model whose old part is an open copy of
`ℝ × ℝ` and whose complement is one copy of `[0,1)`. Prove the final carrier
is a plane by an actual homeomorphism. The useful output is an extension of a
specified old-plane chart, preserving the old topology, together with compact
neighbourhoods at the added origin.

The hard additional theorem is the controlled placement, not the elementary
slit model alone. Given the ordinal neighbourhood data at a countable stage,
construct the old-plane chart so that the new origin's trace on earlier origins
is exactly the specified basic set; whole compact initial portions of each
selected earlier fibre eventually lie in each new neighbourhood; and the
neighbourhoods have the required ordinal and strip-coordinate support. Prove
these conditions rather than placing them in an assumed existence structure.
Good's paragraph following Figure 1 is the source specification.

Expose the topology and homeomorphism on the exact sum carrier, an open
embedding of the old stage, the added-fibre embedding, origin trace equality,
and the compact-fibre tail containment as separate checked lemmas. Keep chart
model details out of the transfinite-recursion interface.

## Parcel B: compatible countable stages

Build the stage recursion from Parcel A. Each stage should expose a topology
on a fixed subset of the eventual carrier, a proved plane homeomorphism,
coherent open embeddings of earlier stages, and the retained fibre/origin
control. At countable limit stages, local Euclidean charts follow from the
existing `CoherentOpenUnion`; however a plane homeomorphism of the entire
limit stage still needs proof for the next attachment. Nyikos's Handbook p.652
uses Brown's monotone union of open cells theorem here. Either formalise the
needed theorem or construct a compatible planar exhaustion with enough
control to give a direct homeomorphism. First countability or local planarity
alone does not settle this obligation.

Coordinate ownership of the common stage-data structure before writing it.
The two parcels should return actual existence theorems, not just properties
conditional on an unconstructed family of charts.

## Parcel C: assembly and normality

From the proved stage family, form the coherent open union and obtain
Hausdorffness, connectedness and local Euclidean charts. Prove that the origins
are closed and have precisely the ordinal topology. Use compact-fibre tail
containment and club guessing to show that disjoint closed sets cannot both
meet unboundedly many fibres. Prove the strip-tail separation lemma used in
Fact 3.5, then derive normality with explicitly open separators. The final
normality formula in the author manuscript contains a visibly faulty union;
it cannot be copied as a proof.

The manifold endpoint then inherits the two negative properties from the
closed ordinal subspace and its nonnormal subspace. Euclidean chart arcs give
the connectedness and local connectedness coordinates. Only after these proofs
should the anticipated 28-coordinate profile and propagated patterns be checked.

## Indexing and source details

Good's manifold carrier omits the fibre at ordinal zero, whereas the later
closed-copy sentence indexes all of `ω₁`. Choose an explicit initial attachment
including this fibre, or embed the ordinal space with its isolated least point
removed and prove that the two obstructions survive that removal. The latter
is a small additional ordinal-space lemma; do not silently identify the two
carriers. Ordinal zero is isolated by `basic_nonlimit`, regardless of its level.

The triangle-support inequality printed with `1/j` is impossible at `j=1` in
the open unit strip. Choose and state a shifted positive sequence, and check
which direction of convergence the later strip-tail proof actually requires.
Do not infer the required coordinate control merely from local Euclideanity.

Source: Chris Good, *Dowker spaces, anti-Dowker spaces, products and manifolds*,
June 1996 author manuscript, Section 3, pp.8–11; Peter Nyikos, *The theory of
nonmetrizable manifolds*, Handbook of Set-Theoretic Topology, pp.633–684,
especially p.652. The coordinator independently reviewed these dependencies.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
