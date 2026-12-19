# Graph recognition by a single homology group

## Informal proof before formalisation

Use either of the two compact tests of CurveRank.Test. For any linearly
ordered family of injective circle maps, mark on each image a point
missed by all later maps. Their degree-one classes are independent over
every commutative coefficient ring. Indeed a relation involves only a
finite subfamily. Enumerate it in order and use the existing marked
circle argument. In particular, two different images force rank at
least two over every nonzero commutative ring. Reverse the order if the
marks are missed by all earlier images.

Suppose the space is connected, locally path connected, nondegenerate
and has no cut point. If it is not a finite graph, no finite union of
simple paths meeting only at common endpoints can exhaust the space, by the separation and realisation
lemmas. Take a simple path joining distinct points. Whenever a
nondegenerate path connected finite union has been constructed, the
ear lemma extends it to another such union and supplies an injective
circle in the larger union with a marked point outside the smaller
one. Iterate this fixed choice. The earlier circles all lie in the
smaller union, so the sequence is independent simultaneously over
every coefficient ring. Thus a rank below aleph zero for just one
nonzero commutative ring forces a finite graph. This includes finite
generation without having to assume the module is free.

If rank is at most one, the finite graph is Hausdorff and contains a
circle by the absence of cut points. Failure of surjectivity produces
an extra circle with a different image, which contradicts the
two-circle bound. This gives a circle criterion without a hypothesis
on the fundamental group or any other homology group.

## A homological proof, before formalisation

In either compact test of CurveRank, two continuous injections of the
circle with equal fundamental classes in H₁ over a nonzero commutative
ring must have the same image. An unshared point would mark the first
in a list of two circles, and their independence from GraphHomology
would contradict equality. In particular freely homotopic circles have
equal images by naturality and homotopy invariance. This forces every
self-map homotopic to the identity and injective on the given circle
to preserve its image.

For a topological group under either test take an injective circle e
and the translates x e(1)⁻¹ e. Translates associated with path-joined
points are homotopic by translating along the path. Thus the circle
through x contains each point path-joined to x, and equals the path
component. A nontrivial loop supplies such a circle by the compact
test theorem. This also proves the conclusion in weak Hausdorff groups
of dimension at most one without a dispersion hypothesis.

## Manuscript 78

### Context and credit

Searched zbMATH Open and Crossref before drafting for finite graph
characterisations, one-dimensional Peano continua, first Betti
numbers, graph-like continua and first homology. Also searched for
cut points and finite graphs while drafting. Reviewed the record and
Žiga Virk's review of Eda (Zbl 1335.55005, DOI 10.4064/fm232-2-1)
for the comparison of the two integral homology possibilities.
The reviewer also verified Sørensen and Thiel, arXiv:1101.1856v2,
Theorem 4.12 on the core of a one-dimensional Peano continuum, and
Lemma 4.14 on attachments. No priority assertion. The two compact tests are in 76. The paper
proves the facts it needs about them.

The graph work in 2a25f08e9 and the curve and separation modules
is credited to David R. MacIver, with OpenAI proofs of unrecorded
model version. The homology computations include Gemini under the
same direction. PathToArc preserves original OpenAI notices and
credits Google for consolidation. GPT-6 supplied the ordered and
infinite versions, the single-ring results and the exposition.
No named question is being resolved here.

### Claim map

All identifiers have prefix TopologyByExample. The four pages are
independence-marked-circles, finite-graph-or-independent-circles,
finite-graph-first-rank and finite-graph-rank-one-circle. Their
arguments, the essay and summaries use 3.1, 4.3 and the proof of 1.1.

* Theorem 1.1(1) in GraphHomology is GraphRecognition.independent_sequence
  using marked_sequence. Part (2) uses graph_of_rank_lt_aleph0,
  graph_of_fg_first and graph_of_alternatives. See also the private
  PolishSpaces.fg_first_of_fg_pi and GraphRecognition.bound.
  Part (3) is circle_of_rank_le_one and the abelian alternative in
  circle_of_alternatives.
* Lemma 2.1 combines GraphRecognition.t1 and CurveRank.Test.factor,
  CompactTests.t2_range_of_weakHausdorff, DispersionCompact.factor
  and PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
  in PolishSpacesCompactDim specialised to compact Hausdorff K.
* Lemma 2.2 uses PolishSpaces.circle_extension in PeanoRecognition
  and pinch in PeanoRecognitionPinch. See supported_degree in
  PeanoRecognitionFundamental for the extension over a closed union.
* Theorem 3.1 is CurveRank.independent_circles via restriction to
  finite subsets, independent in CurveRankEuler, CompactCircleLocal's
  compact_relation and independent_marked and the corresponding
  DispersionCompact.independent. The consequence about pairs is
  CurveRank.subset_of_rank_le_one.
* Proposition 3.2 is CurveRank.equal_of_commuting with eq_of_subset
  and the lifting, free subgroup and bouquet arguments in CurveRankAbelian.
  The specialisation is equal_of_abelian.
* Section 4 uses Drawing, Patch, patch_range and Patch.union in
  GraphPatches. Lemma 4.1 is closed_on_path and Patch.closed_on_path
  in GraphSeparation and erase in GraphEars, using
  PathLoopErasure.path_contains_injective. Lemma 4.2 is extend with
  first_contact and new_circle. Lemma 4.3 uses Patch.hausdorff in
  GraphSeparation and Patch.realisation in GraphRealisation.
* Section 5 uses the recursion in marked_sequence, order reversal in
  independent_sequence and the implications in 1.1. The final two
  circles are PolishSpaces.contains_circle_of_no_cutPoint and
  extra_circle with circle_in_union and circle_not_subset_arc from
  PeanoRecognitionExtraCircle.

All 34 manifest names occur in the export of the compiled modules.
GraphHomology passed its targeted build and lint. The first
typesetting pass produced five pages without box warnings or
unresolved references. The independent review checked all 34 types,
the four pages, sources and all five PDF pages. We qualified the
index summary and the marking rule, described subdivision on the
sequence page and followed the precise two retractions used in
CurveRankAbelian.obstruction. The literature comparison now also
covers the core criterion cited above.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
