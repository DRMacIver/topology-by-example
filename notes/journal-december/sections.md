# Sections over a countable base

The merged open-map argument uses first countability of the source.
Here is the proposed strengthening, to be checked in Lean.

Let an open surjection $q:X\to Y$ have a countable zero-dimensional
$T_1$ target. Suppose each $x$ has a sequence $B_n(x)$ of neighbourhoods
such that each neighbourhood $U$ of $x$ contains
$B_n(x)\cap q^{-1}(V)$ for some $n$ and some neighbourhood $V$ of $q(x)$.
Then every continuous section over a closed subset $A$ extends to $Y$.

Start with arbitrary lifts extending the given section. As before, keep a
locally constant family of open sets of allowed lifts. At a turn for $(y,n)$,
shrink the allowed set at $y$ inside $B_n$ of the current lift. By openness,
there is a clopen neighbourhood of $y$ on which such lifts are possible,
the old allowed set is constant, and all earlier distinct points are avoided.
Shrink further so all prescribed lifts there lie in the new open set.
At a point outside $A$ use closedness, and on $A$ use continuity on $A$.
Make the change on the whole clopen set. Preserve every lift over $A$ and
all previously treated points. Once all pairs have been treated, the
permanent lifts form a section continuous at each $y$, by intersecting the
clopen neighbourhood from the appropriate turn with $V$.

For a closed map from a regular space with first countable fibres take a
local base within the fibre, lift each member to a neighbourhood in $X$,
then shrink to a closed neighbourhood. Given an open $U$ containing $x$,
choose one of these closed neighbourhoods $B$ whose trace lies in $U$.
The complement of $q(B\setminus U)$ supplies $V$. In a Hausdorff group
take the quotient by a compact first countable normal subgroup of countable
index. Translation identifies each fibre with the subgroup and compactness
makes the quotient closed. A section recovers a product of spaces. For the
identity path component of a group with an essential loop and a countable
dispersion set, the circle theorem supplies precisely these assumptions.

## Arbitrary closed subgroups, before formalisation

Compactness can be dropped in the coset case. Let H be a first countable
closed subgroup of a topological group G. For the quotient q by left
cosets one needs a countable base modulo inverse images. Take ambient
neighbourhoods Vᵢ of the identity whose traces on H form a base there.
For x in G choose neighbourhoods Bᵢ of x so that a⁻¹b lies in Vᵢ whenever
a,b belong to Bᵢ. Given W about x, take U about x and D about the identity
with U D contained in W. Choose i with the trace of Vᵢ contained in D.
If b belongs to Bᵢ and to q⁻¹ q(U ∩ Bᵢ), take a in U ∩ Bᵢ with q(a)=q(b).
Then a⁻¹b belongs to H and Vᵢ, so b belongs to W.

The coset space is regular. Given W about q(x), take a neighbourhood U
of the identity so small that q(a⁻¹b x) belongs to W for a,b in U. If
q(z) belongs to the closure of q(U x), then q(U z) meets q(U x), so
q(az)=q(bx) for a,b in U. Thus q(z) belongs to W. Closedness gives T₁.
For countable index this proves zero-dimensionality. The extension
theorem now applies to any section prescribed on a closed part, and
multiplying the resulting representatives on the right by H gives a
product homeomorphism even for nonnormal H.

## Recognising the second factor, before formalisation

For connected nonempty A and B and totally disconnected Y and Z,
a homeomorphism f from A × Y to B × Z induces a homeomorphism Y → Z.
Fix a in A, send y to the second coordinate of f(a,y). This coordinate
is independent of a by connectedness. The same procedure applied to
the inverse gives a continuous inverse. The induced homeomorphism
is the unique one compatible with the second projections. Apply this
to the circle products to see that the quotient by the identity path
component is intrinsic as a space. The fundamental group being
nontrivial somewhere and being infinite somewhere are equivalent
here, since the product in the classification cannot have all its
fundamental groups finite.

## Selection extension before formalisation

Read Michael's Continuous selections and countable sets, Fund. Math.
111 (1981), Theorem 1.1, footnote 1 and Section 3. His theorem in
the first countable case applies to the multifunction of fibres of
an open map. In the other direction use our result on the graph of a
lower hemicontinuous multifunction. Projection to the base is open
by testing on rectangles. At (y,x) in the graph it suffices to have
countably many neighbourhoods B_i of x such that for every W about x
some B_i meets the values over all sufficiently near points only in W.
This gives the required neighbourhood family on the graph by taking
inverse images under the other projection. A section of the graph
projection is a selection. First countability implies this relative
condition, so this contains Theorem 1.1 for a regular T₁ domain. The
graph construction preserves any prescribed continuous selection over
a closed set. No closedness of the values is used.

## Article 79 claim map

All identifiers have prefix TopologyByExample. The December
changes to the group classification (023fb3d40, PR 1036) credit David
R. MacIver and an earlier OpenAI model whose version is unrecorded.
Gemini's work under the same direction includes the Sierpiński theorem
and the circle, homology and dispersion facts. The contraction in
DendriteContraction generalises Gemini 4 Neon's original proof under
Lucas Wiman for TBE-OP-5473. This article uses the contraction, without
presenting the fixed-point problem. See also the audit for 76.

Before drafting we searched zbMATH Open and Crossref for continuous
sections of quotient maps, first countable groups of countable index,
dispersion in groups, zero-dimensional selections and countable
domains. We checked Sahleh's author summary (Zbl 1142.22300,
DOI 10.12988/ijcms.2007.07091), the record of Bello, Chasco,
Domínguez and Tkachenko (Zbl 1329.22003), and the review of Michael's
1992 refinements (Zbl 0763.54015). We read Michael 1981 (DOI
10.4064/fm-111-1-1-10) at the definition of selection extension, Theorem
1.1, its footnote and Section 3. A first countable target for the
multifunction already suffices in his paper. The two applications
use a relative condition. We make no priority claim.

* Theorem 1.1 is DispersionCosets.extend_coset_section and
  product_of_closed. Theorem 1.2 is countable_products_iff,
  hasLoop_iff, quotient_unique and products_iff, with component_eq,
  quotient, circle_product and component_circle. The abstracts
  and web essay are these results, with the homotopic translate
  argument and the clopen section construction below.
* Theorem 2.1 uses DispersionCosets.extend_section in
  DispersionCosetsSection, including its private Stage, refineStage
  and the stabilisation step. Corollary 2.2 uses regular_image,
  relative_basis_of_closed and extend_section_of_closed. For
  Corollary 2.3 see CountableSelection.isOpenMap_graph, extend
  and michael in CountableSelectionExtension. In this paragraph the
  regular countable T₁ case uses the usual clopen base theorem.
* Section 3 uses DispersionCosets.regular_cosets,
  relative_basis_of_subgroup, extend_coset_section, product_of_closed
  in CountableCosetSection, and the explicit product_of_section
  in DispersionCosetsProduct. The quotient carries left cosets.
* Lemma 4.1 uses LocalHomotopy.loop_contracts_of_no_circle in DendriteLocal,
  CurveRank.Test.contract_loop, exists_circle,
  NoSimpleClosedCurve.contractibleSpace and the path-image and
  unique arc results used in Lemma 5.1 of 76. In the Hausdorff
  case the argument applies to the actual path image. Check the
  private arc-height function and contraction in DendriteContraction.
* Lemma 4.2 uses CurveRank.range_eq_of_class_eq, range_eq_of_homotopic
  and image_circle_of_homotopic_id in CircleHomotopyRigidity. For
  the two-circle independence theorem see CurveRank.independent_circles
  and the proof map for 78, Lemmas 2.1 and 2.2 and Theorem 3.1.
  Proposition 4.3 is pathComponent_translate and group_component_circle.
* Lemma 5.1 is existsUnique_homeomorph_snd. The first half of the
  classification is countable_cosets, quotient, component_eq,
  circle_product, discrete_product and connected in DispersionCosets
  and DispersionCosetsProduct. The reverse implication uses
  of_countable_factor in DispersionCosetsIff, with
  PolishSpaces.circle_hasCountableDispersionSet,
  prod_hasCountableDispersionSet_of_cds_countable_td and
  CWManifolds.circle_not_finiteFundamentalGroup. The first-countable
  part uses countable_group, classify, SierpinskiRationals.nonempty_homeomorph_rat,
  products and products_iff. The cancellation and essential loop
  equivalences are in ConnectedProductCancellation.

The product assertion uses CWComplexes.prodFundamentalGroupMulEquiv
and prod_finiteFundamentalGroup_iff in SparseTwin031. For discrete
group laws use PolishSpaces.discrete_countable_nonempty_admitsTopologicalGroupStructure.

The first two exports include 48 declarations. A third includes
LocalHomotopy.loop_contracts_of_no_circle. The integrated catalogue
check passed for all 49 declarations. An independent reader reviewed
the proofs, compiled statements, essay, PDF and all fourteen pages.
The revised account specifies the T₁ hypothesis in Michael's theorem,
states the needed equality on the intersection of the two circles,
and uses the subgroup product theorem directly in the factor
uniqueness proof. The review also prompted clarifications about the
second factor, the finite avoidance step and the clopen bases. New modules
passed their targeted builds and lints. The six-page draft had no
bad boxes or unresolved references. The associated pages are

- countable-open-surjection-extend-section
- countable-open-closed-fibres-section
- regular-coset-space
- countable-index-subgroup-extend-section
- countable-index-closed-subgroup-product
- dispersion-group-arbitrary-products
- curve-homotopic-circle-rigidity
- curve-group-circle-components
- totally-disconnected-factor
- dispersion-group-unique-factor
- dispersion-group-essential-loop
- countable-graph-open-projection
- countable-selection-extension
- michael-countable-selection

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
