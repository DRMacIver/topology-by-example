# Novak space: construction audit and recursion

Status: in progress, 1 December 2026. No canonical space or grid values yet.

## Source fidelity

The second edition, Example 112, printed pp. 134–135, was read in the text
extraction and checked against both page images. Its construction uses the
continuous extension to beta N of the permutation swapping adjacent positive
integers. It selects a set P disjoint from its image under that involution,
meeting the accumulation set of every countably infinite subset of beta N.
The desired space is N union P with the subspace topology. The closed graph of
the involution then meets its square in an infinite discrete graph on N.
This graph is the source's obstruction to countable compactness of the square.

The pinned pi-Base description instead describes two collections of selected
points partitioning the remainder. That description is not used as a substitute
for the book's involution construction. No equivalence of the two constructions
has been established here. Source layers remain unchanged.

The printed proof bounds the union of earlier stages using only the individual
bounds and the number of earlier stages. Those bounds alone would require a
regularity hypothesis. Tracking the actual selected points supplies a stronger
bound without regularity: the previous points and their images are ranges of
two maps from the proper initial segment of the indexing initial ordinal.

## Verified recursion

`lean/TopologyByExample/Wip/NovakRecursion.lean` proves this stronger recursion
for any infinite cardinal kappa and any family of sets of size at least kappa.
At each stage it selects a point outside both ranges of earlier choices and
images. The chosen sequence is injective. For a fixed-point-free involution,
its range and its image are disjoint. No regularity assumption occurs.

The module compiled with warnings treated as errors (2,090 jobs). A separate
mathematical review checked the initial-ordinal bound, the finite cardinal sum,
the three order cases in the disjointness proof, and the use of the involution
in the reversed order case. These are general selection lemmas, not a completed
construction of Novak's space.

## Involution and infinite closed-set cardinality

Three further Wip modules now compile with warnings treated as errors:

- `NovakInvolution` represents the positive integer n+1 by n and swaps adjacent
  naturals. Pushforward on ultrafilters is continuous and extends this swap.
  The extension is involutive; the complementary parity sets prove it has no
  fixed point. The self-homeomorphism is constructed explicitly.
- `NovakUltrafilterEmbedding` extends a family p of ultrafilters by monadic
  bind. Its membership formula proves continuity. Pairwise disjoint supports
  allow their unions to encode arbitrary index sets, proving injectivity.
  Density of principal ultrafilters keeps the extension inside any closed set
  containing the family. Hence a disjointly supported sequence in a closed
  subset of beta N gives that subset cardinality two to the continuum.
- `NovakDisjointSupports` extracts that sequence from any infinite collection
  of ultrafilters. At each step two distinct points give a separating basic
  clopen set. At least one half has infinite trace; retain that half and choose
  a point in the other. The retained supports decrease, so all removed supports
  are pairwise disjoint. This proves `cardinal_infinite_closed` without any
  regularity assumption.

The endpoint build passed (6,634 jobs). A separate mathematical review checked
parity under the zero-based indexing, both directions of the union-membership
encoding, the closed-preimage density argument, both cases of the split, and
pairwise disjointness at nonconsecutive indices. No new canonical values are
claimed; these modules remain outside the library root pending integration.

## Actual carrier and square obstruction

`NovakAccumulation` proves the full cardinality of each eligible set: the
closure of a countably infinite subset minus that subset and the principal
ultrafilters. It also proves that the family of all countably infinite subsets
has cardinality two to the continuum. For the upper bound, choose a listing
of each subset; distinct subsets have distinct listings, and the cardinality
of the sequence space is computed explicitly. For the lower bound, adjoin one
nonprincipal ultrafilter to the principal set. This gives a bijective enumeration
by the initial ordinal, without repetitions.

`NovakSpace` applies the verified recursion to the eligible sets and the actual
adjacent-integer involution. Its carrier is precisely the principal set union
the selected range, with the subspace topology. It proves the selected range
has full cardinality, contains no principal point, and is disjoint from its
involution image. Every countably infinite ambient subset has a new closure
point in the selected range. Taking a countably infinite subset of an arbitrary
infinite set then establishes countable compactness of the carrier.

`NovakSquare` proves that the involution graph restricted to the square is
closed and its first-coordinate image is exactly the principal set. Were the
square countably compact, this image would be countably compact too; the dense
embedding of discrete N identifies its induced topology and yields a
contradiction. This verifies the source's square obstruction for the actual
constructed carrier.

The endpoint build passed with warnings treated as errors (6,676 jobs).
A separate mathematical review checked the countable-deletion inequality,
nonprincipal-point encoding of the family lower bound, absence of repetitions
in the enumeration, the accumulation point's inequality to every point of its
enumerated set, and both inclusions in the graph image identity. No regularity
of two to the continuum is assumed. These remain Wip modules, not canonical
content; no new grid row has yet been published.

## Compact subsets and initial grid properties

`NovakCompactSets` proves every ambient closed subset contained in the carrier
is finite. If such a subset K were infinite, take a countably infinite subset
of its involution image. The construction supplies a selected point in its
closure, hence in the closed image of K. Its inverse image is in K and cannot
be principal, so is selected too, contradicting disjointness of the selected
range and its involution image. Compact carrier subsets have closed ambient
images, so all compact subsets of the carrier are finite.

`NovakProperties` proves separability from the principal points and extremal
disconnectedness by dense-subspace inheritance from beta N. Compactness and
sequential compactness contradict the square obstruction via their product
results. First countability would give sequential compactness. Weak local
compactness, together with finiteness of compact subsets, would give finite
neighbourhoods at every point and hence discreteness, again contradicting first
countability's failure. Sigma compactness would make the carrier countable,
contrary to its verified cardinality.

The endpoint build passes with warnings treated as errors (6,838 jobs).
Separate mathematical review checked the use of closedness after the
involution, both possibilities for the inverse image point, the ambient image
of a compact subtype set, and each compactness-to-discreteness implication.
These results are still in Wip; staging the content and calculating the exact
remaining row are next. Normality, complete normality and scatteredness still
need separate work; no unknown status is assigned merely for lack of a proof.

## Staged row and separation research

The space now has a staged definition, twelve direct values and four results.
Its generated property row resolves 54 of 57 main properties; normality,
complete normality and scatteredness remain. The staged content checker
reports precisely those three unsettled cells and no space-specific blocking
errors or source disagreements. The cardinality wrappers and isolated
principal-point theorem compile in the 6,838-job endpoint build.

A separate prose review checked the zero-based parity convention, the
bijection rather than a repeated enumeration, all forbidden sets in the
recursion, and each result statement against its declaration. The definition's
choices are the choices in the actual carrier. The pi-Base cross-ID inserted
by the scaffold was removed: its pinned description differs from the book's
involution construction, and an equivalence has not been established. The book
cross-ID remains, so its chart is compared directly.

A search located Eric K. van Douwen, *The product of two normal initially
kappa-compact spaces*, Transactions of the AMS 336 (1993), 509–521. The
indexed text of Section 3 says that related countably compact intermediate
subspaces between N and beta N are nonnormal under CH, using a theorem that
under CH no proper dense subspace of the remainder is C-star-embedded.
This is a research lead, not a verified result for our carrier. The complete
paper and cited theorem still need to be checked, including their precise
hypotheses and a serious formalization attempt. No unconditional value or
independence claim is inferred from this search.

The real content generator was run on a scratch copy containing canonical
content plus the staged Novak row. A temporary import module exposed its Wip
proofs. The complete generated check passed with warnings treated as errors
(19,310 jobs), verifying the values, nonemptiness, results and derivations.
The temporary generated and import modules were removed after success.

## Scatteredness and complete normality

`NovakScattered` proves that P has no isolated points in its subspace topology.
Every basic support A at a selected point p is infinite. Split a countable
subset of A into two infinite pieces and choose one, T, absent from p.
The construction supplies a selected closure point of the principal points
on T. That point contains T and A, and differs from p. The nonempty subspace
P therefore witnesses failure of scatteredness.

`NovakCompleteNormal` uses the existing binary-branch encoding to obtain
continuum many infinite supports with pairwise finite intersections. For each
support, the actual Novak construction supplies a selected accumulation point
of its principal points. Each support belongs to precisely its own chosen
point. Consequently these points form a discrete subspace of cardinality
continuum. Separability and the existing Jones-lemma consequence rule out
complete normality. The endpoint compiles with warnings treated as errors
(6,842 jobs).

Both negative values and the discrete-subspace result are staged. A separate
mathematical review checked the choice of an infinite support absent from p,
the use of closed basic sets to retain that support at the selected limit,
the absence of finite sets in selected ultrafilters, and the topology of the
discrete subspace of the actual carrier. Prose statements were compared with
the declarations independently of writing them. Normality is the only
remaining main-property entry; no value is yet recorded for it. The expanded
real generated scratch check also passed with warnings treated as errors
(19,314 jobs). Temporary import and generated modules were removed.

## Normality reduction and remainder lemmas

`NovakNormalReduction` proves that the selected set P has ambient closure
exactly beta N minus N, and omits a point of that remainder: the involution
image of any selected point is omitted. Its copy inside the actual carrier
is closed. Every continuous map from the carrier to a compact Hausdorff
space extends over beta N, by extending its restriction to N and using
density for equality. Tietze's interval-preserving extension theorem therefore
shows that normality would extend every continuous interval-valued map on P
to beta N. An explicit nonextension criterion records the remaining obligation.
No nonnormality theorem follows from the reduction alone.

`StoneCechRemainder` supplies two preparatory arguments without CH. Countably
many basic neighbourhoods of a free ultrafilter have a common infinite
pseudo-intersection; the corresponding nonempty basic open subset of the
remainder lies in every neighbourhood in the sequence. It need not contain
the original ultrafilter. For countable families A_n and B_m with finite
cross-intersections, the union of A_n minus the first n+1 sets B_m almost
contains every A_n and almost avoids every B_m. In the free-ultrafilter
remainder this gives a clopen separator of two disjoint countable unions
of basic sets.

A separate mathematical review checked density using accumulation points of
principal supports, properness using the fixed-point-free involution,
compact-target uniqueness on the dense principal points, the interval bounds
in the Tietze application, and both finite-error bounds of the separator.
Both endpoints passed the targeted build with warnings treated as errors
(6,848 jobs). Canonical content is unchanged and the staged row remains 56/57.
The publisher download of Fine–Gillman's 1960 paper returned HTTP 403;
the original theorem has not been read in full or imported as an assumption.

## Butterfly extension step

`StoneCechButterflyStep` now proves the actual countable extension step.
Given two countable families of basic clopen sets, all avoiding a free
ultrafilter p and with disjoint unions, and a basic neighbourhood N of p,
it constructs two further basic clopen sets U and V. The enlarged wings
remain disjoint, both new pieces avoid p and meet N, and their union
covers the complement of N. The countable-index version handles empty,
finite and countably infinite initial segments uniformly by enumerating
an option type and assigning the empty support to its added point.

The construction first finds two disjoint nonempty basic sets inside N
and outside every earlier piece. These are obtained from a common infinite
pseudo-intersection, an infinite subset absent from p, and an even/odd
split. Separating the two old wings by a basic clopen set C, the new pieces
are C minus N together with the first fresh set, and the complement of C
minus N together with the second. A separate mathematical pass checked all
nine possible cross-intersections, the nonemptiness witnesses, exclusion
of p, and coverage of the complement of N. The endpoint and Novak reduction
passed their targeted build with warnings treated as errors (6,850 jobs).
No canonical content changes or new normality value result yet.

A page-image inspection of van Mill's *An introduction to beta omega*,
Remarks on printed p. 562, confirms a discussion of nonnormality of
punctured beta omega and punctured omega-star under CH, but that page
contains no butterfly proof and does not establish the required dense-subspace
extension theorem. It is corroborating context only. Fine–Gillman's theorem
still has not been checked in the original paper.

## CH nonnormality completed

`StoneCechButterflyRecursion` constructs one pair of basic clopen pieces at
every countable ordinal. Well-founded induction proves the full extension
invariant at every stage. Cross-disjointness of any two pieces follows by
comparing their indices. The two final unions are open, omit p, and are
disjoint. If the neighbourhood enumeration is exhaustive, they cover the
punctured remainder and both have p in their closure.

`StoneCechButterflyCH` supplies that enumeration from CH: the set of basic
neighbourhood supports is a nonempty subtype of the power set of N and has
cardinality at most continuum, hence at most aleph one. Its final theorem
proves the butterfly statement under the explicit hypothesis continuum =
aleph one, using no extra existence axiom.

`ButterflyNonextension` proves the general obstruction for any continuous
dense-range map omitting such a point. The inverse images of the two wings
form a clopen partition. The function taking values zero and one on its two
parts is continuous, but an extension would take both values at p. Density
makes the traces dense in each open wing, which is the key closure step.

`NovakNormalCH.not_normalSpace_of_ch` applies this to the actual selected
closed part of the actual Novak carrier. Its map into the free-ultrafilter
remainder is continuous with dense range and omits a free ultrafilter supplied
by the involution. The earlier Tietze reduction contradicts the resulting
nonextension. This completes a conditional nonnormality theorem, not an
unconditional theorem or an independence result.

Two general theorem pages and the conditional space result are staged.
A separate mathematical/prose pass checked the induction invariant, countable
initial segments including the empty one, cardinal bound for enumeration,
coverage and accumulation for the final wings, continuity of the two-valued
map, both uses of density, and the selected-part map and omitted point.
The prose states precisely the declarations' hypotheses and conclusions.
The endpoint build passed with warnings treated as errors (6,960 jobs).
The real generator was run on a scratch content copy with both theorem pages
and the expanded Novak row; its complete check passed with warnings treated
as errors (19,328 jobs). Temporary import and generated modules were removed.
Canonical content is unchanged; unconditional coverage remains 56/57.

## Integration status

The ZFC audit found no unconditional answer for the actual involution
construction. Section 3 of van Douwen's 1993 paper was read in the indexed
original text; its different normal examples do not answer this question.
The direct PDF download was unavailable. The normality question is now
recorded with the search limits and the proved CH negative result, without
an independence or literature-open-status claim.

All modules and pages are integrated locally. Canonical content validation
and both generator checks pass, with 247 spaces, 14,064 verified cells and
fifteen explained open cells. Full checkpoint verification passed: clean
19,369-job build, serial lint, 664 Python tests (one optional skip), and
strict 1,646-page site build. Checkpoint `88beb94b` is published on main;
Checks 46733577311 and Pages 46733577203 both passed. The detailed live record is `notes/grid-completion/book-space-integration.md`.
The pseudo-arc, Miller's set and construction audits remain in scope.

Novak's original paper was located bibliographically (Fundamenta Mathematicae
40 (1953), 106–112, DOI 10.4064/fm-40-1-106-112), but its proof has not yet been
read. The book construction is the source actually checked.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
