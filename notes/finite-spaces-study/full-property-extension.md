# Extending the witness search to all 32 properties

The [solver-guided search](z3-search.md) and the [gap diagnosis](gap-diagnosis.md) worked over 23 of the
32 properties. The nine left out are the homotopy coordinates: simply connected, aspherical, abelian,
finite and torsion-free fundamental group, acyclic, rationally acyclic, torsion-free homology and trivial
first homology. This note records the groundwork for extending the witness and gap programme to all 32
coordinates by an automated search over terms built from known blocks. All witnesses are computed by the
evaluator of `tools/finite_poset_search.py`, with some homotopy coordinates derived by the transfer rules
below; none has a Lean certificate. Every rule stated here as a paper argument is unproved in Lean unless
the text says otherwise, and every rule labelled a conjecture is checked only against computed witnesses.

## Evaluator fix

`order_complex` grew chains by adding points in label order. That is correct only when the labels form a
linear extension; on a relabelled poset it silently dropped chains (the non-Hausdorff suspension of the
four-point circle with the suspension points labelled last gave Betti numbers 3, 1 instead of 1, 0, 1).
Chains are now grown in increasing order of the size of the principal lower set, which is a linear
extension whatever the labels. Two regression tests check this on that example and on every poset with
at most five points under reversed labels.

No stored value moved. Re-evaluating the 1,538 stored witnesses with covers (every JSON report under
`work/finite-poset-study/` with posets of at most 120 points) changed no coordinate; rerunning the
exhaustive search through nine points reproduced `search-9.json` exactly; and the 31 constructions
report is unchanged.

A second, small hook: `evaluate` accepts a replacement for its fixed-point-free map search. The
backtracking search hung on a 50-point presentation complex; the constructions tool now passes a SAT
encoding (pysat), which answers in about a second on every poset tried and agrees with the backtracking
search on all posets with at most six points and on the 31 constructions.

## Transfer rules

`tools/finite_poset_constructions.py` now carries, for each recipe term, the homotopy invariants of each
path component: integral homology (Betti numbers and primary torsion), a description of the fundamental
group (whether it is trivial, abelian, finite, torsion-free, each possibly unknown) and asphericity. The
coordinates `empty`, `connected`, the nine, and `euler-characteristic-zero` are derived from these.
`full_row` reports each of the 32 coordinates as computed by the evaluator, derived by the rules, both
(and then they must agree, or the tool raises), or undecided. The rules, all paper arguments:

* **Definitions.** By the definitions in `Profile.lean` (`CWComplexProperties.lean`), simply connected and
  the two acyclicities require a nonempty path-connected space; asphericity and the three properties of the
  fundamental group quantify over basepoints, so on a disjoint union they hold exactly when they hold on
  every component, and vacuously on the empty space; integral homology is the direct sum over path
  components, so torsion-free homology and trivial H₁ are componentwise and the Euler characteristic adds.
  The evaluator implements exactly these conventions.
* **Beat points.** Removing a beat point is a strong deformation retraction (Stong), so adding beat
  points, adding a maximal point directly above a point, and semiregularising change nothing.
* **Non-Hausdorff suspension.** The order complex of S(X) is the simplicial suspension of that of X, so
  H̃ₙ₊₁(S(X)) = H̃ₙ(X) and S(∅) is two points. For X with k ≥ 1 components X₁, …, Xₖ, S(X) is homotopy
  equivalent to the wedge of the S(Xᵢ) and k − 1 circles; each S(Xᵢ) is simply connected (van Kampen over
  the two cones), so π₁(S(X)) is free of rank k − 1. S(X) is aspherical exactly when every Xᵢ is integrally
  acyclic: then S(X) is a wedge of circles; otherwise some S(Xᵢ) is a simply connected homotopy retract
  with nonzero reduced homology, hence (Hurewicz) with a nonzero higher homotopy group. In particular
  S(S(C)), for C a finite model of the circle, is weakly equivalent to S³: simply connected, H₃ = Z, Euler
  characteristic zero, and not aspherical (a simply connected aspherical space is acyclic, which is one of
  the Lean-proved rules).
* **Wedge** (at a common maximal point; chains through it lie in one piece, so the order complex is the
  one-point union): reduced homology adds, π₁ is the free product, and the wedge is aspherical exactly when
  both pieces are (K(G,1) ∨ K(H,1) is a K(G∗H,1); each piece is a retract). A free product of two
  nontrivial groups is infinite and nonabelian, and its torsion is conjugate into the factors.
* **Product** (product order; the order complex realizes the product): Künneth for homology, direct
  product of fundamental groups, aspherical exactly when both factors are.
* **Known types** of atoms (`HOMOTOPY_TYPES`, `PRESENTATIONS`): declared, and merged with what the
  evaluator computes for the atom; any disagreement raises.

Homotopy types of the existing blocks: the circle model (a double mapping cylinder of degree-one and
degree-two maps from a circle; the degree-one map is a homotopy equivalence) is a circle; the rooted tree
is contractible; the bicycle is a wedge of two circles; the projective-plane triangulations are RP²; the
decorated suspensions are S(RP²), the Moore space M(Z/2, 2); the 33-point search poset
`z3-trial-dimension-one` is simply connected with H₂ = Z/2 and H₃ = 0, hence also M(Z/2, 2) (simply
connected Moore spaces are determined by their homology); `z3-sweep-242` is two circles. Its presentation
collapses completely, so all its coordinates are computed.

**Result for the 31 constructions.** The evaluator decides all 32 coordinates of every construction, and
every derived coordinate agrees with it (`source` is `computed+derived` for all twelve derived
coordinates of all 31 constructions); no cell is undecided. Their nine coordinates, grouped by homotopy
type:

| Constructions | Type | sc | asph | ab | fin | tf | acyc | ℚ-acyc | tfH | H₁=0 | χ |
|---|---|---|---|---|---|---|---|---|---|---|---:|
| circle model and its five decorations | S¹ | F | T | T | F | T | F | F | T | F | 0 |
| sweep-242 plus beat point | S¹ ⊔ S¹ | F | T | T | F | T | F | F | T | F | 0 |
| decorated suspension (and plus beat point); dimension-one search plus beat points, semiregular | M(Z/2,2) | T | F | T | T | T | F | T | F | T | 1 |
| projective-plane faces plus one or two beat points | RP² | F | F | T | T | F | F | T | F | F | 1 |
| doubled / distinct suspensions (and plus beat point, plus point) | 2 × M(Z/2,2) | F | F | T | T | T | F | F | F | T | 2 |
| doubled / distinct rigid projective planes (and plus point) | 2 × RP² | F | F | T | T | F | F | F | F | F | 2 |
| doubled rooted tree | 2 points | F | T | T | T | T | F | F | T | T | 2 |
| two rooted trees and two bicycles | 2 pt + 2 (S¹∨S¹) | F | T | F | F | T | F | F | T | F | 0 |
| three suspensions and three bicycles | 3 M(Z/2,2) + 3 (S¹∨S¹) | F | F | F | F | T | F | F | F | F | 0 |
| symmetric suspension and bicycle | M(Z/2,2) + S¹∨S¹ | F | F | F | F | T | F | F | F | F | 0 |
| the six double suspensions of the circle model | S³ | T | F | T | T | T | F | F | T | T | 0 |

The derivations, sources and component homology of every construction are in the `--manifest` output
(`full_values`, `full_source`, `homotopy`, `transfer_rules`).

## New blocks and the term search

Three operators and a family of atoms were added to the recipe language.

* `presentation`: a finite model of the presentation complex of a group presentation. The 1-skeleton is
  a wedge of four-point circles; each relator of length L is attached along a crown of 2L minimal and 2L
  maximal points by the non-Hausdorff mapping cylinder of the order-preserving map onto its edge path, and
  the crown is coned off by one point. The model of ⟨a | a²⟩ has 13 points, the size of the minimal finite
  model of RP². Presentations included: RP², M(Z/3,1), torus, Klein bottle, genus-two surface, the binary
  icosahedral group ⟨r, s | r² = s³ = (s⁻¹r)⁵⟩ (balanced and perfect, so the 77-point complex is acyclic
  with finite nonabelian π₁ of order 120), S₃, and Higman's group (97 points; acyclic, infinite,
  torsion-free; that its presentation complex is aspherical is a literature claim of Baumslag, Dyer and
  Heller that we have not checked, so rows that use its asphericity carry that caveat). For the torus,
  Klein bottle, genus-two surface, binary icosahedral group, S₃ and Higman's group the evaluator leaves the
  fundamental-group coordinates (and asphericity) undecided, and the declared types supply them; the
  homology is always computed and checked.
* `wedge` and `product` as above; `circle-4` is the four-point circle.

`--term-search` evaluates a pool of terms: 19 connected blocks (point, circle, circle model, S², S² and
S³ with the fixed-point property, S³, wedge of two circles, RP², M(Z/3,1), M(Z/2,2), torus as a product of
circles, Klein bottle, genus-two surface, binary icosahedral complex, S₃ complex, Higman complex, S¹ × RP²,
RP² ∨ M(Z/3,1)), each wedged with up to one or two factors, suspended, and decorated (plain,
semiregularised, one beat point, three twin beat points); unions of pairs of blocks; and, with
`--union-from`, unions of pairs (with and without an extra point) of the smallest connected witness of
each homotopy key of an earlier report. Each term is evaluated with a time budget; one witness is kept per
full profile, with its recipe, sources and component homotopy data.

## Audit over all 32 coordinates

The candidate rows are the satisfying assignments of the same theory as the exclusion audit (canonical
content theorems, the finite-space rules of `finite_poset_frontier.py`, and the sixteen unconditional Lean
rules of `lean-exclusions-symmetry.json`); there are 2,320 of them, and the enumeration is complete.

| Witness set | Witnessed rows | Unwitnessed rows |
|---|---:|---:|
| Before this work (projected audit, extended) | 228 | 2,092 |
| Every stored witness, with the 31 constructions | 306 | 2,014 |
| + term search 1 (945 terms, about 2 minutes) | 481 | 1,839 |
| + term search 2 (1,161 terms, 3 minutes) | 524 | 1,796 |
| + wedges of two fixed-point-property factors (1,672 terms, 10 minutes) | 584 | 1,736 |
| + unions of pairs of homotopy representatives (7,956 terms, 26 minutes) | 658 | 1,662 |
| + opposite orders of every term-search witness (1,884 terms, 8 minutes) | 853 | 1,467 |
| + unions keyed on the Euler characteristic itself (7,310 terms) | 872 | 1,448 |
| + opposite orders, decorated (1,836 terms) | 906 | 1,414 |
| + wedges of two factors on perfect and circle blocks (1,656 terms) | 939 | 1,381 |

So the unwitnessed rows fall from 2,092 to 1,381 (by a third), and the witnessed rows rise from 228 to 939.
Eleven minimal unresolved combinations of width at most 3 remain.

The `dual` operator (the opposite order) is cheap and productive: it has the same order complex, hence
the same homotopy type, but different automorphism-sensitive and dimension-sensitive coordinates, and the
fixed-point property can change. One pass over every witness found 195 new profiles.

Every witness is consistent with the theory. The minimal gaps over 32 coordinates (gap diagnosis with
`--properties full`) number 1,861 at the end (against 1,742 before the term search, and 2,613 midway): as short gaps are witnessed they split into more, longer ones. Of them 1,791 are classified `decorate` (a witness of the same core-invariant profile exists, so a decoration should close it) and 70 `new-core`; by width, 11 have three literals, 176 four, 461 five, 719 six, 324 seven, 169 eight and 1 nine.

`tools/finite_poset_gap_diagnosis.py` takes `--properties full`. The nine coordinates are classified as
core-invariant (beat-point removal is a strong deformation retraction preserving path components, and
they depend only on homotopy groups or singular homology); the beat-point check through five points agrees
(`test_full_property_set`).

## Rule mining

**The standard facts are already in the theory.** Each of the following excludes no allowed row and is
violated by no witness. Their source in the theory:

| Fact | Where the theory gets it |
|---|---|
| simply connected ⇒ abelian, finite, torsion-free π₁ and trivial H₁ | canonical content theorems |
| acyclic ⇒ rationally acyclic, torsion-free homology, trivial H₁, χ = 1 | canonical content theorems |
| rationally acyclic ⇒ connected and χ = 1; rationally acyclic ∧ torsion-free homology ⇒ acyclic | canonical content theorems |
| fixed-point property ⇒ connected; disconnected ⇒ not simply connected, not (rationally) acyclic | canonical content theorems |
| simply connected ∧ aspherical ⇒ acyclic | Lean export |
| abelian π₁ ∧ trivial H₁ (connected, nonempty) ⇒ simply connected | Lean export |
| rationally acyclic ∧ abelian π₁ ⇒ finite π₁; finite π₁ ∧ torsion-free homology ⇒ trivial H₁ | Lean export |
| connected H-space ⇒ simply connected and acyclic (Stong) | Lean export |
| aspherical ⇒ torsion-free π₁ (finite dimension) | Python finite rules (Hatcher 2.45), not in the Lean export |
| aspherical ∧ finite π₁ (connected, nonempty) ⇒ acyclic | Python finite rules |
| aspherical ∧ abelian π₁ ⇒ torsion-free homology; and infinite ⇒ χ = 0 | Python finite rules |
| rationally acyclic ⇒ fixed-point property (finite-poset Lefschetz) | Python finite rules |

(The layer named is the first of canonical, then Lean export, then Python finite rules that implies the
fact; `work/finite-poset-study/full32_provenance.py`.)

**No pure-homotopy rule is missing, up to the literature.** Every finite simplicial complex has a finite
T₀ model (its face poset), so the realizable projections onto the homotopy coordinates are those of
finite complexes. A theoretical catalogue (`full32_rules.py`: 574 connected types from blocks, wedges and
products, with up to three components, and a point component modelled either contractibly or by a weakly
contractible non-contractible space) realizes 143 of the 149 allowed projections onto empty, connected,
H-space, the nine and χ = 0, and none outside the theory. It includes, as literature-only blocks, finite
aspherical complexes with prescribed homology (Kan–Thurston; finite by Baumslag–Dyer–Heller). The six
projections it misses are realizable by wedges of more blocks (for instance a point beside
P(S₃) ∨ S³ ∨ S³ ∨ S³), except one we could not settle: a connected, acyclic, non-aspherical space with
infinite torsion-free nonabelian π₁. We expect it to exist but have no construction.

**Mined candidates.** The negations of the minimal gaps with at most four literals are exactly the short
clauses that hold on every witness and are not consequences of the theory. Ranked by allowed unwitnessed
rows excluded, the leading candidates are:

| Clause (the gap whose negation is the candidate) | Rows | Status |
|---|---:|---|
| abelian homeomorphism group ∧ ¬homeomorphism-FPP ∧ infinite π₁ ∧ ¬torsion-free homology | 120 | empirical: involves core-sensitive coordinates; expected to be a missing decoration |
| abelian homeomorphism group ∧ ¬homeomorphism-FPP ∧ nonabelian π₁ ∧ ¬torsion-free homology | 108 | empirical, decoration |
| rigid ∧ ¬aspherical ∧ ¬torsion-free homology ∧ χ = 0 | 104 | empirical, decoration |
| ¬homeomorphism-FPP ∧ H-space ∧ ¬aspherical ∧ nonabelian π₁ | 104 | empirical, decoration |
| aspherical ∧ ¬torsion-free homology ∧ trivial H₁ | 78 | refuted only by a Kan–Thurston space with the homology of M(Z/2,2); no finite model built |
| aspherical ∧ nonabelian (or infinite) π₁ ∧ trivial H₁ ∧ χ = 0 | 72 | refuted only by Kan–Thurston types |
| dim ≤ 1 ∧ fixed-point property ∧ ¬simply connected (also with nonabelian or infinite π₁, or nontrivial H₁) | 60 each in the earlier pass | conjecture C1 below |
| aspherical ∧ rationally acyclic ∧ ¬acyclic (and variants) | 12 | refuted only by a Kan–Thurston type with the homology of RP² |
| ¬aspherical ∧ torsion-free π₁ ∧ acyclic | 6 | candidate rule: no catalogue type; we expect a counterexample |

Earlier gaps closed by the search include H-space ∧ trivial H₁ ∧ χ = 0 (120 rows: a point beside S³ ∨ S³)
and connected ∧ infinite π₁ with torsion ∧ trivial H₁ (76 rows: P(2I) ∨ P(2I)), both refuted in theory first.

Of 187 mined clauses at width at most 4 (from the 1,861 final gaps), 174 involve a core-sensitive or
fixed-point coordinate (empirical), 11 are refuted by a catalogue type (all but one only through
literature-only Kan–Thurston blocks), and 2 have no catalogue type (the acyclic torsion-free projection
above). Apart from the facts in the provenance table, none is in the Lean export; every other clause is
a conjecture or a missing witness.

**Conjecture C1 (empirical).** A finite T₀ space of dimension at most one with the fixed-point property is
simply connected (equivalently, for a graph-like poset, a tree). We have not looked for a proof or a
reference; the known fact that finite trees have the fixed-point property is the converse direction.

**Conjecture C2 (empirical).** A wedge at maximal points of spaces with the fixed-point property has the
fixed-point property; every such wedge we evaluated did.

**Observation.** S(X) with X disconnected never has the fixed-point property (swap the two suspension
points and send each component into another); this is a short argument, not a new result.

## Remaining gap classes and the term-search plan

After the last pass the 1,381 unwitnessed rows split as follows (`full32_classes.py`).

| Class | Rows | What would close it | Plan |
|---|---:|---|---|
| Decoration: a witness with the same homotopy and fixed-point projection exists | 1,145 | changing semiregularity, rigidity, the automorphism group, dimension ≤ 1 or the homeomorphism fixed-point property while keeping the core | most are one or two coordinates from a witness (713 at distance one in the earlier pass: semiregular 225, ¬homeomorphism-FPP 188, abelian automorphism group 128, rigid 125, dim ≤ 1 102). Add targeted decorations: rigidifying beat chains of distinct lengths, a semiregular rigid cone, symmetric twin pairs that break an abelian group, and operations lowering dimension (barycentric subdivision raises it, so dimension one needs graph-like cores). Expected yield: several hundred rows for a few hours of search. |
| Aspherical with nonabelian π₁ and perfect, torsion or rationally acyclic homology | 148 | finite aspherical complexes with prescribed homology (Kan–Thurston, Baumslag–Dyer–Heller) | the theory cannot exclude them and the literature says they exist; finite models are large. A Higman-type acyclic aspherical model (97 points, asphericity unchecked) is in hand; models with torsion homology need further groups. Low yield per effort. |
| Perfect nontrivial π₁ combinations | 46 | wedges and unions of P(2I), Higman with S¹, S², S³, M(Z/2,2) | the dedicated wedge search over these blocks (`--blocks/--factors`) cut this class from 118; the rest are mostly disconnected (unions with a perfect component) and need unions of the new witnesses. |
| Fixed-point models of non-rationally-acyclic types with trivial H₁ or abelian π₁ | 30 | FPP models of S³-like or P(2I)-like spaces | need FPP versions of the perfect blocks (cone-free models with no fixed-point-free self-map), unknown. |
| Other connected types | 12 | wedges of three or more distinct blocks | wedge search with three factors. |

The single homotopy projection we could not realize even in theory (acyclic, non-aspherical, infinite
torsion-free nonabelian π₁) accounts for 6 rows.

The term-search plan, in order of expected yield per hour: (1) targeted decorations of existing
witnesses; (2) the perfect-block wedge search; (3) unions of three components built from the
representatives; (4) FPP versions of further blocks (the perfect blocks first); (5) Kan–Thurston-type models, which need group
theory before search.

## Reproduce

From the repository root, with the scratch reports under `work/finite-poset-study/` (`W` below):

```sh
W=work/finite-poset-study
uv run pytest tests/test_finite_poset_*.py -n 0
uv run tools/finite_poset_constructions.py -o $W/full32-constructions.json --manifest $W/full32-manifest.json
uv run tools/finite_poset_constructions.py --term-search $W/full32-term-search-1.json --wedges 1 --unions 2
uv run tools/finite_poset_constructions.py --term-search $W/full32-term-search-2.json --wedges 1 --unions 2
uv run tools/finite_poset_constructions.py --term-search $W/full32-term-search-fpp.json --wedges 2 --unions 1 --fpp-factors
uv run tools/finite_poset_constructions.py --term-search $W/full32-term-search-unions.json \
  --union-from $W/full32-term-search-2.json
# full32-term-search-all.json: the "witnesses" lists of term searches 1, 2, fpp and unions, concatenated.
uv run tools/finite_poset_constructions.py --term-search $W/full32-term-search-dual.json \
  --union-from $W/full32-term-search-all.json --decorate-all --union-decorations dual,dual-semiregular
uv run tools/finite_poset_constructions.py --term-search $W/full32-term-search-unions-plain.json \
  --union-from $W/full32-term-search-all.json --union-decorations plain
uv run tools/finite_poset_constructions.py --term-search $W/full32-term-search-dual-decorated.json \
  --union-from $W/full32-term-search-dual.json --decorate-all --union-decorations semiregular,beat,three-twins
uv run tools/finite_poset_constructions.py --term-search $W/full32-term-search-perfect.json --wedges 2 --unions 1 \
  --blocks 'binary-icosahedral;higman;s3;S1;S1-fpp;point' \
  --factors 'S1;S2;S3;M(Z2,2);binary-icosahedral;higman;S1-fpp;S3-fpp' --seconds 15
# One report with every stored witness whose 32 coordinates are decided, one per profile.
uv run python $W/full32_collect.py $W/full32-witnesses-final.json $W/full32-constructions.json \
  $W/full32-term-search-*.json
uv run tools/finite_poset_frontier.py $W/full32-witnesses-final.json \
  --lean-rules $W/lean-exclusions-symmetry.json --frontier-width 3 -o $W/full32-frontier-final.json
uv run tools/finite_poset_gap_diagnosis.py --properties full --frontier $W/full32-frontier-final.json \
  --catalogue $W/search-9.json --known $W/full32-witnesses-final.json --format json \
  -o $W/full32-gap-diagnosis-final.json
uv run python $W/full32_rules.py $W/full32-frontier-final.json $W/full32-gaps-final.json $W/full32-rules-final.json
```

The term-search pool sizes and times: 945 terms in about 2 minutes, 1,161 in 3 minutes, 1,672 (two FPP
wedge factors) in 10 minutes, 26 minutes (about 0.2 seconds a term) for the unions. The scratch scripts `full32_collect.py`,
`full32_rules.py`, `full32_provenance.py`, `full32_split.py` and `full32_reevaluate.py` are under
`work/finite-poset-study/` (not tracked); the notebook is `full32-notebook.md`.

---

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
