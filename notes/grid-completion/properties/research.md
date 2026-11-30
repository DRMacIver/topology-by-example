# Grid completion, property phase: definitions, theory, the 702 cells, parcels

Research note by an AI agent (Claude), 2026-11-30, for the coordinator and the owner. Planning only:
nothing outside `notes/grid-completion/properties/` was changed, nothing was built or committed. It
follows `notes/grid-completion/plan.md` (§1, §1.4) and the decision recorded there: 18 properties join
the 26 main ones (three promoted from secondary, fifteen new), to be settled on all 39 spaces.

Tags: **[SS]** the book (second edition), read in the text cache or page images by a helper agent
(pages printed); **[W]** Willard, by item; **[E]** Engelking (OCR of the page images, by item and printed
page); **[EGT]** the Encyclopedia, by article; **[πB]** the pinned π-Base snapshot, through
`topology_by_example.pibase` (its deduction engine and `refute`); **[ML]** Mathlib at the pin, read in
`lean/.lake/packages/mathlib`; **[own]** my argument, unverified until formalised; **[est]** estimate.
Where a claim is only expected, it says so.

Files beside this note (`data/`; the scripts are one-off and untested, run from the repository root in
the order given; paths inside them point at `data/`):

- `proposed.txt`: the proposed implication theory (91 lines, one clause each, `&`/`=>`/`~`: the 85
  unconditional clauses of §2.2 that do not involve Mathlib's locally compact, plus six redundant variants
  used while checking), the input of the checks; statuses are in §2 below.
- `facts.txt`: the proposed direct facts per space (`D:`) and values from constructions (`X:`).
- `cells.csv`: the 702 cells: expected value, how it is obtained, π-Base's value, the book's merged mark.
- `pairs.py` → `pairs.json`; `triples.py` → `theory.txt` (π-Base's minimal 2- and 3-clauses over the 44
  properties that mention a new one); `check.py` (does `proposed.txt` plus our existing implications
  entail every one of them: **yes, all 1,822**); `sanity.py` (does any π-Base space violate a proposed
  clause: **none**, and none is unknown on a space satisfying the hypotheses); `cells.py`/`cells2.py`
  (propagate the current rows plus `facts.txt` through the theory); `flags.py` (source disagreements).

## Summary

1. **Definitions.** All 18 are settled without the owner except one optional point (§7). Recommended
   Lean statements are in §1; seven are Mathlib classes (`DiscreteTopology`, `ParacompactSpace`,
   `PreirreducibleSpace`, `ExtremallyDisconnected`, `IsCompletelyMetrizableSpace`, and for the secondary
   ones `BaireSpace`, `LocallyCompactSpace`), the rest one-line formulas, each best given a small class
   with an `_iff` lemma in our library (as `PathPreconnectedSpace` was). Every property holds of the
   empty space **except second category** (the empty space is meagre in itself); every property holds of
   the one-point space.
2. **The "contested" strongly locally compact is not contested.** The book's definition (every point
   has an open neighbourhood with compact closure) is *equivalent*, for every space, to π-Base's P24 (a
   neighbourhood base of sets with compact closure; equivalently a closed compact neighbourhood). The
   π-Base crosswalk already says so; the plan's §1.3 misread the two crosswalks. The genuinely different
   notion is Mathlib's `LocallyCompactSpace` (a base of compact neighbourhoods, π-Base P130). The three
   notions (WLC, this one, Mathlib's) coincide for Hausdorff spaces, and none of the four implications
   between the last two holds in general. Recommendation: id `locally-relatively-compact` (π-Base's
   name), alias "strongly locally compact"; Mathlib's notion as a **secondary** property
   `locally-compact` now (optional promotion, §7).
3. **Theory.** 87 implications proposed (§2): **15 Mathlib** (instance or theorem, a wrapper at most),
   **2 already in our library** (Sierpiński's countable-T₁ paths, hyperconnected ⇒ locally connected),
   **57 easy**, **8 needing a real proof** (sketched), **5 optional real proofs** not needed for any of
   the 39 spaces; plus 6 general theorems used by direct proofs and a small regular-open-set API. Together with our existing 95 implications they **entail every minimal 2- and 3-clause
   π-Base's theory gives over the 44 properties** (93 + 1,729 that mention a new property; checked
   with a SAT solver), and no π-Base space contradicts any of them. Five book or π-Base statements are
   false as stated for unbundled definitions (§2.4). Transfers: §2.5; about 40 transfer clauses are true
   and cheap, 12 of them needed by the 39 spaces.
4. **The 702 cells** (§5): **102** already settled (the promoted three), **536** derived by the
   theory once the facts are asserted, **16** from constructions, **46** direct proofs of main values
   (plus 4 secondary facts: two spaces' countability and two "no isolated point"), **2** independent of
   ZFC (limit point compactness and pseudocompactness of the initial part of the Franklin–Rajagopalan
   space, each with two cases that compose existing Lean results). **No open cell.** Of the 46 direct
   proofs, 29 are easy, 16 medium, 1 medium-hard (Mysior's space is not countably paracompact: my
   argument, not from the literature).
5. **Sources.** π-Base disagrees with none of our values on the 21 spaces it knows (it leaves three
   cells unknown that we settle). The book disagrees on 5 cells, all from its bundling Hausdorff into
   semiregular and extremally disconnected, and prints a dash for "topologically complete" on 12
   non-metrizable spaces. Proposal (§5.4): a property field `book_bundles` and reading a book dash as
   false, so that none of these needs a pin; otherwise 17 pins.
6. **Parcels** (§6, files in `parcels/`): one foundations parcel (definitions, invariance, API), six
   theory parcels in parallel, four cell parcels, one tooling parcel, one content-records parcel, one
   integration parcel: 14 in all, about the plan's 6–8 counted in the earlier studies' units since four
   are small.

## 1. Definitions

For each property: the sources (all read for this note unless marked), then the recommendation. "Empty"
and "point" give the value on the empty space and the one-point space under the recommended definition.

### 1.1 Limit point compact (promoted; id `limit-point-compact`)

- [SS] p. 19, "weakly countably compact": every infinite subset has a limit point. Countably compact ⇒ it;
  the converse in T₁ spaces (pp. 19–20); the odd-even topology separates them without T₁. [W] no name
  (17F.2: in T₁ spaces countable compactness is equivalent to it). [E], [EGT] d-6: not defined.
  [πB] P21 "Weakly countably compact", alias limit point compact. [ML] none (expressible with `AccPt`).
- **Recommended:** unchanged, `∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)`. Empty: true. Point: true.
  Only `role` changes.

### 1.2 Countable chain condition (promoted; `countable-chain-condition`)

- [SS] p. 22: every disjoint family of open sets is countable (nonempty is immaterial). [W] 16C, same.
  [EGT] a-3 p. 11 and [E] 1.7.12 p. 59 as cellularity ℵ₀ ("Souslin property"), nonempty sets.
  [πB] P29. [ML] none.
- **Recommended:** unchanged. Empty, point: true.

### 1.3 Discrete (promoted; `discrete`)

- [SS] Examples 1–3, p. 41; [W] 3.2(c); [πB] P52; [ML] `DiscreteTopology` (`Topology/Order.lean`).
- **Recommended:** unchanged, `DiscreteTopology X`. Empty, point: true.

### 1.4 Functionally Hausdorff (new; `functionally-hausdorff`)

- [SS] p. 16, "Urysohn space": any two distinct points are separated by a continuous map to [0,1] taking
  the values 0 and 1 (p. 13). Nothing bundled. The book's "completely Hausdorff" (p. 13) is our T₂½.
  [W] 14G "completely Hausdorff (functionally Hausdorff)"; Willard's 14F "Urysohn" is T₂½ (**names
  swapped**). [E] 1.7.7 p. 58: "Urysohn space" is T₂½. [πB] P9 "Functionally Hausdorff". [ML] no class
  (Mathlib's `T25Space` is T₂½).
- **Recommended:** `∀ x y : X, x ≠ y → ∃ f : C(X, unitInterval), f x = 0 ∧ f y = 1` (the Mathlib
  crosswalk's expression, which the validator requires). In Lean a class
  `FunctionallyHausdorffSpace` with `functionallyHausdorffSpace_iff` and the equivalent `C(X, ℝ)` form
  `∀ x ≠ y, ∃ f : C(X, ℝ), f x ≠ f y` as a lemma. Name note: the book's "Urysohn". Empty, point: true.

### 1.5 Semiregular (new; `semiregular`)

- [SS] p. 16: Hausdorff **and** the regular open sets (int cl U = U, p. 6) form a base. [E] 1.7.8(a)
  p. 58: also T₂-bundled, with the remark that the base condition holds in some non-T₂ T₁ spaces.
  [W] 14E: unbundled (14E.1 regular ⇒ semiregular; 14E.2 a T₁ semiregular space need not be T₂).
  [EGT] a-2 p. 8: unbundled (topology equals its semiregularisation). [πB] P10 unbundled. [ML] no
  regular-open predicate (grep for `RegularOpen`, `IsRegularOpen`: nothing).
- **Recommended (unbundled):** `TopologicalSpace.IsTopologicalBasis {s : Set X | interior (closure s) = s}`.
  Empty: true (∅ is a base of the empty space; check that `IsTopologicalBasis` accepts it, it does:
  the conditions are vacuous and `⋃₀ {∅} = univ = ∅`). Point: true. Indiscrete: true (the regular open
  sets are ∅ and X). Terminology note: the book and Engelking require Hausdorff.
- What the unbundling changes: the book's 0 on non-Hausdorff spaces settles nothing; on our spaces the
  only disagreement is the indiscrete pair (§5.4).
- Lean: a small API file (`IsRegularOpen s := interior (closure s) = s`, regular open sets are open,
  `interior (closure U)` is regular open for open U, the intersection of two regular open sets is regular
  open). This is the one piece of genuinely new infrastructure.

### 1.6 Pseudocompact (new; `pseudocompact`)

- [SS] p. 20: every continuous real function is bounded; nothing bundled. [W] 17J unbundled. [EGT] d-7
  p. 177: unbundled, noting that Hewitt's original definition assumed Tychonoff. [E] §3.10 p. 206:
  Tychonoff **and** bounded functions. [πB] P22. [ML] none.
- **Recommended:** `∀ f : C(X, ℝ), BddAbove (Set.range f) ∧ BddBelow (Set.range f)` (the crosswalk's).
  Class `PseudocompactSpace`. Empty, point: true. Terminology note: Engelking assumes Tychonoff.

### 1.7 Locally relatively compact = the book's strongly locally compact (new)

- [SS] p. 20: *locally compact*: each point has **a** compact neighbourhood (a neighbourhood being any set
  containing an open set around the point, p. 4); *strongly locally compact*: each point lies in **an**
  open set whose closure is compact. Strong ⇒ weak; equivalent in Hausdorff spaces; Example 52 separates
  them. (Single sets, not bases: read in the text and checked by the helper.)
  [W] 18.1: locally compact = a **base** of compact neighbourhoods at each point (18.2: in T₂ spaces
  equivalent to one compact neighbourhood). [EGT] d-5 p. 170: Hausdorff and the book's strong version.
  [E] §3.3 p. 148: each point has an (open) neighbourhood with compact closure, compactness including T₂.
  [πB] P23 (the book's weak), **P24 "Locally relatively compact"** ("a local base of neighbourhoods with
  compact closure; equivalently a closed compact neighbourhood"; "defined on page 20 as strongly locally
  compact"), P130 "Locally compact" (a local base of compact neighbourhoods). [ML]
  `WeaklyLocallyCompactSpace` (P23), `LocallyCompactSpace` (P130, `Topology/Defs/Filter.lean:327`).
- **The equivalence** [own, elementary]: for a point x the following are equivalent in every space:
  (a) some open U ∋ x has compact closure (the book); (b) x has a closed compact neighbourhood;
  (c) x has a neighbourhood base of sets with compact closure (π-Base). (a ⇒ b) take cl U. (b ⇒ c) if K is
  a closed compact neighbourhood and N any neighbourhood, N ∩ int K is a neighbourhood whose closure lies
  in K, so is compact. (c ⇒ a) take the interior of a member. So the two crosswalks agree (the π-Base
  crosswalk's note says exactly this) and there is nothing to decide about the book's meaning.
- Relations [own, with examples]: LRC ⇒ WLC; `LocallyCompactSpace` ⇒ WLC (Mathlib instance);
  WLC ∧ R₁ ⇒ both (Mathlib: `WeaklyLocallyCompactSpace.locallyCompactSpace` needs `R1Space`; compact
  sets have compact closure in R₁ spaces); LRC ⇏ Mathlib's (the one-point compactification of ℚ is
  compact, so LRC, but no point of ℚ has a compact neighbourhood inside a small ball); Mathlib's ⇏ LRC
  (the particular point topology on ℕ: {x, p} is a compact neighbourhood base at x, but every set
  containing p has closure X, which is not compact).
- **Recommended:** id `locally-relatively-compact`, name "Locally relatively compact", aliases
  ["strongly locally compact"], cross-ids book `strongly-locally-compact`, π-Base P24, Lean
  `∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact (closure U)` (the Mathlib crosswalk's). Empty,
  point: true. Conventions note: the book's name; Engelking and the Encyclopedia call this "locally
  compact" and assume Hausdorff.
- Mathlib's `LocallyCompactSpace`: a **secondary** property `locally-compact` now (π-Base P130, Mathlib
  cross-id), carrying the Baire category theorem (`BaireSpace.of_t2Space_locallyCompactSpace`, which needs
  `[R1Space X] [LocallyCompactSpace X]`). Whether to make it main is §7's one owner question.

### 1.8 σ-locally compact (new; `sigma-locally-compact`)

- [SS] p. 21: σ-compact and (weakly) locally compact. Not defined in [W], [E], [EGT]. [πB] P25 "Exhaustible
  by compacts", alias σ-locally compact, defined as P17 ∧ P23.
- **Recommended:** `SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X` (the crosswalk's). Three easy
  clauses make it a pure abbreviation (§2). Empty, point: true.

### 1.9 Paracompact (new; `paracompact`)

- [SS] p. 23: every open cover has an open locally finite refinement (covering); **unbundled**. [W] 20.6,
  [EGT] d-12, [E] §5.1 p. 299: all add Hausdorff. [πB] P30 unbundled. [ML] `ParacompactSpace`
  (`Topology/Compactness/Paracompact.lean:62`): every open cover indexed by a type in X's universe has a
  locally finite open refinement covering X; no separation axiom (checked).
- **Recommended:** `ParacompactSpace X`. Empty, point: true. Conventions note: most texts assume
  Hausdorff.

### 1.10 Countably paracompact (new; `countably-paracompact`)

- [SS] p. 23: every countable open cover has an open locally finite refinement; unbundled. [EGT] d-14
  p. 202: unbundled, open refinement. [E] §5.2 p. 316: Hausdorff and an open locally finite refinement.
  [W] 21.2: "a locally finite refinement" without "open" as read by the helper (not checked further; the
  book, the Encyclopedia, Engelking and π-Base all say open, so follow them). [πB] P32. [ML] **none**
  (grep for `CountablyParacompact`: nothing).
- **Recommended:** the crosswalk's expression (countable family of open sets covering ⇒ a family of open
  sets covering, locally finite, refining). Class `CountablyParacompactSpace`. Empty, point: true.
  Prove early the **Ishikawa direction** used for every negative cell: if X is countably paracompact and
  F₀ ⊇ F₁ ⊇ … are closed with empty intersection, there are open Gₙ ⊇ Fₙ with ⋂ cl Gₙ = ∅ (Engelking
  5.2.1 with T₂ bundled; the proof does not use it [own]).

### 1.11 Hyperconnected (new; `hyperconnected`)

- [SS] p. 29: no two (nonempty) open sets are disjoint; equivalently every nonempty open set is dense. No
  T-axiom. [EGT] a-2 p. 9 (also "irreducible", "D-space"). [πB] P39 (aliases anti-Hausdorff,
  irreducible). [ML] `PreirreducibleSpace` (`Topology/Irreducible.lean:163`, holds of ∅ and of subsingletons,
  instances for indiscrete spaces and for `CofiniteTopology X` with X infinite, line 263);
  `IrreducibleSpace` adds `Nonempty`.
- **Recommended:** `PreirreducibleSpace X` (the crosswalk's). Empty: true (deliberately: as for
  connectedness). Point: true.

### 1.12 Ultraconnected (new; `ultraconnected`)

- [SS] p. 29: no two (nonempty) closed sets are disjoint; equivalently closures of points meet. [πB] P40.
  Not in [W], [E], [EGT] as read. [ML] none.
- **Recommended:** `∀ x y : X, (closure ({x} : Set X) ∩ closure {y}).Nonempty` (the crosswalk's; class
  `UltraconnectedSpace`). Empty: true (vacuous). Point: true.

### 1.13 Strongly connected (new; `strongly-connected`)

- [SS] notes p. 223 (note on Example 92): no nonconstant continuous real function. Its Figure 31 (under CH)
  relates it to connectedness and cardinality. [πB] P60 "Strongly connected", alias
  "Ultrapseudocompact". [W] 18G mentions Hewitt's regular space with only constant functions, unnamed. Not
  in [E], [EGT] as read.
- The phrase "strongly connected" also names an unrelated notion for graphs and digraphs, and other
  authors use it for other strengthenings of connectedness; I found no settled alternative name for
  *this* property in the references. **Recommended:** keep id and name `strongly-connected` (the book's
  and π-Base's, so both comparisons work), aliases ["having only constant real functions"], and open the
  definition page with the defining sentence, plus a Conventions line saying the phrase has other
  meanings elsewhere. Lean: `∀ f : C(X, ℝ), ∀ x y : X, f x = f y` (the crosswalk's). Empty, point: true.
  (A choice the owner may want to know about, §7; it changes no cell.)

### 1.14 Totally path disconnected (new; `totally-path-disconnected`)

- [SS] p. 31 "totally pathwise disconnected": every path is constant; path components are points. [πB] P46.
  [ML] none (`Joined`).
- **Recommended:** `∀ x y : X, Joined x y → x = y` (the crosswalk's). Empty, point: true.

### 1.15 Extremally disconnected (new; `extremally-disconnected`)

- [SS] p. 32: Hausdorff **and** the closure of every open set is open (equivalent forms p. 33). [E] §6.2
  p. 368: Hausdorff-bundled. [EGT] g-1 p. 345: regular-bundled. [W] 15G: unbundled. [πB] P49 unbundled
  (its text notes the book's T₂). [ML] `ExtremallyDisconnected` (`Topology/ExtremallyDisconnected.lean:45`),
  unbundled; Mathlib has ED ∧ T₂ ⇒ totally separated (instance, line 58), preirreducible ⇒ ED (instance,
  line 317), ED ∧ preconnected ⇒ preirreducible (theorem `toPreirreducibleSpace`, line 324), sums of ED
  spaces (Sigma instance, line 294), and `ExtremallyDisconnected (StoneCech X)` for discrete X (through
  `CompactT2.Projective.extremallyDisconnected StoneCech.projective`,
  `Topology/Category/Stonean/Adjunctions.lean:33`).
- **Recommended:** `ExtremallyDisconnected X` (unbundled). Empty, point, indiscrete, every hyperconnected
  space: true. Terminology note for the book's, Engelking's and the Encyclopedia's bundling. The book's
  0 on non-Hausdorff hyperconnected spaces become disagreements explained by bundling (§5.4).

### 1.16 Scattered (new; `scattered`)

- [SS] p. 33: no nonempty dense-in-itself subset (isolated point of A: open set meeting A in it alone,
  p. 6), i.e. every nonempty subset has a point isolated in it. Unbundled; scattered ∧ T₁ ⇒ totally
  disconnected, and Example 57 is connected, scattered, not T₁ (the Sierpiński space is another). [W] 30E
  same. [E] 1.7.10 p. 59 same. [EGT] g-2 p. 350: assumes Hausdorff throughout. [πB] P51. [ML] `Preperfect`
  (`Topology/Perfect.lean:77`: every point of C is an accumulation point of C), and
  `Topology/CantorBendixson.lean`.
- **Recommended:** `∀ s : Set X, Preperfect s → s = ∅` (the crosswalk's; class `ScatteredSpace`).
  Without T₀ a scattered space is T₀ (two indistinguishable points form a subset without isolated
  points), so nothing weird happens; T₁ is needed only for "⇒ totally disconnected". Empty, point: true.

### 1.17 Completely metrizable (new; `completely-metrizable`)

- [SS] p. 37 "topologically complete": some complete metric induces the topology (so: completely
  metrizable, not Čech-complete). [W] 24.2 completely metrizable; **24F "topologically complete" is
  different** (Gδ in βX). [EGT] e-5 p. 251; [E] §4.3 p. 268 (and 4.3.26: completely metrizable ⇔
  metrizable ∧ Čech-complete). [πB] P55. [ML] `IsCompletelyMetrizableSpace`
  (`Topology/Metrizable/CompletelyMetrizable.lean:159`), with instances for metric complete spaces,
  countable products, sums, sigma types, discrete spaces (`discrete`, line 265), closed embeddings, Gδ
  subsets (`MetricSpace/Polish.lean:305`), and ⇒ `MetrizableSpace` (instance, line 219).
- **Recommended:** `TopologicalSpace.IsCompletelyMetrizableSpace X`; name "Completely metrizable", alias
  "topologically complete" with a terminology note that Willard and others use that phrase for
  Čech-completeness. Empty, point: true (the empty and one-point metrics are complete). A property of a
  subclass (metrizable spaces): false outside it, so the book's dashes are falses (§5.4).

### 1.18 Second category (new; `second-category`)

- [SS] p. 7: nowhere dense = the closure has empty interior; a set is of first category in X if it is a
  countable union of nowhere dense subsets of X, otherwise of second category; the chart column is "X is
  of second category in itself". **The book never defines Baire spaces** (searched). Stated: locally
  compact Hausdorff and countably compact regular spaces are of second category (p. 25); topologically
  complete ⇒ second category (p. 37); discrete and indiscrete spaces are of second category (p. 42). All
  three are false for the empty space. [W] 25.1: same definitions, plus Baire spaces; 25.2: X is of second
  category in itself iff countable intersections of dense open sets are nonempty; a Baire space is of
  second category, not conversely (25B). [EGT] e-6 p. 255 and [E] §3.9 p. 197: Baire spaces; first
  category only in passing. [πB] P56 "Meager" (second category = ¬P56), P64 "Baire". [ML] `IsMeagre`
  (`Topology/GDelta/Basic.lean:293`, with `IsMeagre.empty`, `nonempty_of_not_isMeagre`), `BaireSpace`
  (`Topology/Defs/Basic.lean:245`), `not_isMeagre_of_isOpen` (`Baire/Lemmas.lean:200`, for Baire spaces).
- **Recommended:** `¬ IsMeagre (Set.univ : Set X)` (the crosswalk's). **Empty: false**; point: true. This
  is the book's column (second category in itself), not Baire; it is the only one of the 44 properties
  that the empty space lacks. Consequences, all handled with existing machinery:
  - positive implications into it need the space nonempty. Two forms, both proposed: the unconditional
    clause **Baire ∧ ¬second category ⇒ subsingleton** (true: such a space is empty), which derives
    second category for every Baire space with two points without any condition; and the conditional
    theorem **Baire ∧ nonempty ⇒ second category** for one-point spaces;
  - `conditions.yaml`: `nonempty.implied_by` gains the positive literal `second-category` (and the
    negations of the other 17 new properties); `nontrivial.implied_by` gains all 18 negations;
  - the cross-id needs a negated π-Base id (`~P000056`), which the validator does not accept today
    (§5.4, tooling parcel).
- Baire (`BaireSpace X`, π-Base P64) becomes a **secondary** property: it is the property the theorems
  are about (Mathlib's two Baire theorems), and "second category" follows from it.

### 1.19 Secondary properties to introduce (or reuse)

| id | Lean | π-Base | why |
|---|---|---|---|
| `baire` (new) | `BaireSpace X` | P64 | carries both Baire category theorems (Mathlib) to second category |
| `locally-compact` (new) | `LocallyCompactSpace X` | P130 | Mathlib's notion; carries the locally compact Baire theorem; optional main (§7) |
| `has-isolated-point` (new) | `∃ x : X, IsOpen ({x} : Set X)` | P139 | isolated point ⇒ second category; scattered nonempty ⇒ it; countable T₁ second category ⇒ it; hyperconnected with it ⇒ separable, path connected |
| `sequentially-discrete` (new) | every convergent sequence is eventually constant | P167 | ED ∧ T₂ ⇒ it; with Fréchet–Urysohn ⇒ discrete; with sequential compactness ⇒ finite: settles ¬ED on 12 spaces |
| existing: `subsingleton`, `indiscrete`, `countable`, `finite`, `r0`, `frechet-urysohn`, `hereditarily-lindelof` | | | hubs of the new clauses |

Not proposed: realcompact, Čech-complete, metacompact, collectionwise normal (none is needed by the 39
spaces or the clauses above; Čech-completeness would give "countable power of a locally compact Hausdorff
space is Baire", which the countably compact route covers here).

## 2. Theory

### 2.1 Method

π-Base's theory (948 theorems) was projected onto the 44 properties by refutation [πB]: 93 minimal
2-clauses and 1,729 minimal 3-clauses mention a new property (`data/theory.txt`). The proposed clauses
(`data/proposed.txt`) plus our 95 existing implications entail all 1,822 (`check.py`, pysat). Each
proposed clause was checked against the unbundled definitions and the empty and one-point spaces by hand
[own], and against every π-Base space (`sanity.py`: no counterexample; for every π-Base space meeting a
clause's hypotheses its conclusion is known there). What the projection cannot give: combinations π-Base
cannot decide (§2.6).

### 2.2 The implications, by owner parcel

Status: **ML** Mathlib (instance or theorem; at most a wrapper), **have** in our library, **easy**,
**real** (a real proof, sketched), **opt** (true, real, not needed by any of the 39 spaces). Parcel letters
are those of §6.

**T-D: disconnectedness extremes** (discrete, scattered, extremally disconnected, totally path disconnected)

| clause | status | note |
|---|---|---|
| discrete ⇒ scattered | easy | |
| discrete ⇒ extremally disconnected | easy | |
| discrete ⇒ completely metrizable | ML | `IsCompletelyMetrizableSpace.discrete` (owned by T-C) |
| scattered ⇒ T₀ | easy | two indistinguishable points form a set without isolated points |
| scattered ∧ T₁ ⇒ totally disconnected | easy | a connected set with ≥2 points has no isolated point when T₁ |
| finite ∧ T₀ ⇒ scattered | easy | in a finite subset S of a T₀ space, a point of S in whose closure no other point of S lies (one exists: specialisation is a partial order) has a neighbourhood meeting S in itself alone |
| hereditarily Lindelöf ∧ scattered ⇒ countable | real | Cantor–Bendixson: each derived-set difference is discrete in a hereditarily Lindelöf space, hence countable; ω₁ many levels cannot all be nonempty (math.SE 4955301 cited by π-Base) |
| totally disconnected ⇒ totally path disconnected | easy | path image is connected |
| totally path disconnected ⇒ T₁ | easy | if y ∈ cl{x}, the map [0,1) ↦ x, 1 ↦ y is a path |
| totally path disconnected ∧ path connected ⇒ subsingleton | easy | |
| totally path disconnected ∧ locally path connected ⇒ discrete | easy | path components open |
| countable ∧ T₁ ⇒ totally path disconnected | have | `Joined.eq_of_countable` (`Theorems/SierpinskiContinuum.lean`) |
| extremally disconnected ∧ T₂ ⇒ totally separated | ML | instance |
| extremally disconnected ∧ T₂ ⇒ sequentially discrete | real | in an ED T₂ space a sequence xₙ → x with xₙ ≠ x: choose disjoint open sets around a subsequence's points (T₂ and induction) and split them into two families whose unions have disjoint closures by ED, both containing x: contradiction. One page |
| sequentially discrete ∧ Fréchet–Urysohn ⇒ discrete | easy | |
| sequentially discrete ∧ sequentially compact ⇒ finite | easy | |
| metrizable ∧ scattered ⇒ zero-dimensional | opt | |
| metrizable ∧ scattered ⇒ completely metrizable | opt | via strong Choquet in π-Base; not needed |

**T-B: connectedness extremes** (hyperconnected, ultraconnected, strongly connected)

| clause | status | note |
|---|---|---|
| indiscrete ⇒ hyperconnected | ML | instance |
| indiscrete ⇒ ultraconnected | easy | |
| hyperconnected ⇒ strongly connected | easy | preimages of disjoint open intervals |
| ultraconnected ⇒ strongly connected | easy | f(cl{x}) ⊆ {f x} |
| strongly connected ⇒ connected | easy | indicator of a clopen set |
| strongly connected ⇒ pseudocompact | easy | |
| hyperconnected ⇒ locally connected | have | `locallyConnectedSpace_of_preirreducibleSpace` (connectedness study) |
| hyperconnected ⇒ extremally disconnected | ML | instance |
| extremally disconnected ∧ connected ⇒ hyperconnected | ML | `ExtremallyDisconnected.toPreirreducibleSpace` |
| hyperconnected ⇒ countable chain condition | easy | |
| hyperconnected ∧ has isolated point ⇒ separable | easy | the isolated point is dense |
| hyperconnected ∧ has isolated point ⇒ path connected | easy | every point is in the closure of the isolated one |
| hyperconnected ∧ regular ⇒ indiscrete | easy | |
| hyperconnected ∧ T₂ ⇒ subsingleton | easy | |
| ultraconnected ⇒ path connected | easy | x ⇝ z ⇝ y through a common point of the closures (specialisation paths; reuse the connectedness study's `pathPreconnectedSpace_of_forall_specializes` ideas) |
| ultraconnected ⇒ normal | easy | vacuous |
| ultraconnected ⇒ limit point compact | easy | for s ≠ t in S, a point of cl{s} ∩ cl{t} is an accumulation point |
| ultraconnected ∧ R₀ ⇒ indiscrete | easy | |
| normal ∧ strongly connected ⇒ ultraconnected | easy | Urysohn's lemma (Mathlib `exists_continuous_zero_one_of_isClosed` for `NormalSpace`, no T₁) |
| strongly connected ∧ functionally Hausdorff ⇒ subsingleton | easy | |
| strongly connected ∧ completely regular ⇒ indiscrete | easy | |
| connected ∧ countable ⇒ strongly connected | easy | the image is a countable connected subset of ℝ |
| compact ∧ ultraconnected ⇒ sequentially compact | easy | the minimal nonempty closed set is unique; its points lie in every point's closure, so every sequence converges to them |
| hyperconnected ∧ completely normal ⇒ locally path connected | opt | the open sets form a chain (separated sets argument) |

**T-C: completeness and category** (completely metrizable, second category; Baire, has isolated point)

| clause | status | note |
|---|---|---|
| completely metrizable ⇒ metrizable | ML | instance |
| completely metrizable ⇒ Baire | ML | `BaireSpace.of_completelyPseudoMetrizable` |
| discrete ⇒ completely metrizable | ML | |
| metrizable ∧ weakly locally compact ⇒ completely metrizable | real | a locally compact dense subspace of the completion is open, and open (indeed Gδ) subsets of complete metric spaces are completely metrizable (Mathlib has the Gδ step) |
| regular ∧ weakly locally compact ⇒ Baire | ML | composition of instances: regular ⇒ R₁, WLC ∧ R₁ ⇒ `LocallyCompactSpace`, `BaireSpace.of_t2Space_locallyCompactSpace` |
| countably compact ∧ regular ⇒ Baire | real | nested closed neighbourhoods (regularity) and countable compactness; the book's p. 25 statement |
| Baire ∧ ¬second category ⇒ subsingleton | easy | univ meagre and dense-residual ⇒ empty |
| Baire ∧ nonempty ⇒ second category | easy | conditional theorem (condition `nonempty`) |
| has isolated point ⇒ second category | easy | an isolated point lies in no nowhere dense set |
| scattered ∧ ¬has isolated point ⇒ subsingleton | easy | (empty) |
| countable ∧ T₁ ∧ second category ⇒ has isolated point | easy | univ is the countable union of its singletons |
| general: a topology finer than a Baire topology, each of whose nonempty open sets contains a nonempty open set of the coarser one, is Baire | real (general theorem) | a set nowhere dense in the finer topology is nowhere dense in the coarser; used for the Sorgenfrey line and plane and the K-topology |

**T-K: compactness variants** (limit point compact, pseudocompact, locally relatively compact,
σ-locally compact; Mathlib's locally compact)

| clause | status | note |
|---|---|---|
| countably compact ⇒ pseudocompact | easy | |
| T₁ ∧ limit point compact ⇒ countably compact | easy | not in our library (only the converse); an infinite closed discrete set exists in a non-countably-compact T₁ space |
| normal ∧ pseudocompact ⇒ limit point compact | real | Tietze for normal spaces with no T₁ (Mathlib's `ContinuousMap.exists_extension'` needs only `[NormalSpace X]`); extend n on an infinite closed discrete set |
| compact ⇒ locally relatively compact | easy | |
| locally relatively compact ⇒ weakly locally compact | easy | |
| regular ∧ weakly locally compact ⇒ locally relatively compact | ML | R₁ and `IsCompact.closure` |
| σ-locally compact ⇒ σ-compact; ⇒ weakly locally compact; σ-compact ∧ WLC ⇒ σ-locally compact | easy ×3 | definitional |
| hyperconnected ∧ locally relatively compact ⇒ compact | easy | the open set with compact closure is dense |
| locally compact (Mathlib) ⇒ WLC; regular ∧ WLC ⇒ locally compact | ML ×2 | secondary |
| general: a T₁ space with an infinite closed discrete set of isolated points is not pseudocompact | easy (general theorem) | Σ n·1_{xₙ} is locally finite; used for the rational sequence topology and Mysior's space |
| indiscrete ⇒ compact; ⇒ second countable; ⇒ sequentially compact | easy ×3 | owned by the foundations parcel |

**T-S: separation refinements** (functionally Hausdorff, semiregular)

| clause | status | note |
|---|---|---|
| completely regular ∧ T₀ ⇒ functionally Hausdorff | easy | regular ⇒ R₀, R₀ ∧ T₀ ⇒ T₁ |
| totally separated ⇒ functionally Hausdorff | easy | indicator of a clopen set |
| functionally Hausdorff ⇒ Urysohn (T₂½) | easy | preimages of [0,1/3) and (2/3,1] |
| regular ⇒ semiregular | easy, on the new API | int cl V ⊆ U for cl V ⊆ U |
| hyperconnected ∧ semiregular ⇒ indiscrete | easy | regular open sets of a hyperconnected space are ∅ and X |
| extremally disconnected ∧ semiregular ⇒ zero-dimensional | easy | regular open sets are clopen in an ED space |

**T-P: paracompactness and chains** (paracompact, countably paracompact, countable chain condition)

| clause | status | note |
|---|---|---|
| compact ⇒ paracompact | ML | `paracompact_of_compact` |
| metrizable ⇒ paracompact | ML | `EMetric.instParacompactSpace` after choosing a metric |
| paracompact ∧ T₂ ⇒ normal; paracompact ∧ regular ⇒ normal | ML ×2 | `NormalSpace.of_paracompactSpace_r1Space` (T₂ ⇒ R₁; regular ⇒ R₁ instance at `Separation/Regular.lean:167`) |
| paracompact ⇒ countably paracompact | easy | universe care: `ParacompactSpace` quantifies over index types in X's universe |
| countably compact ⇒ countably paracompact | easy | a finite subcover is locally finite |
| Lindelöf ∧ countably paracompact ⇒ paracompact | easy | |
| paracompact ∧ countably compact ⇒ compact | real | in a countably compact space a locally finite family of nonempty sets is finite (decreasing closed sets of tails); book p. 23 |
| regular ∧ Lindelöf ⇒ paracompact | real | Michael's lemma, or the direct construction (Willard 20.8 with T₃); about a page; not in Mathlib (grep: no file mentions both `LindelofSpace` and `ParacompactSpace`) |
| paracompact ∧ ccc ⇒ Lindelöf | real (short) | in a ccc space every locally finite family of nonempty open sets is countable (maximal disjoint family argument; no separation axiom) |
| countably paracompact ∧ hyperconnected ⇒ countably compact | easy | π-Base T670's proof |
| ccc ∧ discrete ⇒ countable | easy | |
| general: the Ishikawa direction (§1.10) | real (general theorem) | |
| general: a separable space with a closed discrete subset of cardinality ≥ 𝔠 is not countably paracompact | real (general theorem) | [own] as Jones's lemma (already `IsClosed.not_normal_of_continuum_le_mk`), with the Ishikawa direction: for every φ : C → ℕ take Fₙ = φ⁻¹[n, ∞); the traces of the Gₙ on a countable dense set take ≤ 𝔠 values, and spaces with the same traces have the same closures, so some 𝔠-family of bounds would dominate every φ, refuted by diagonalising. π-Base's T838 cites Engelking 5.2.C(b) for it; I did not read that exercise |
| general: a space that is the union of a closed countably compact subspace and isolated points is countably paracompact | easy (general theorem) | finitely many members cover the closed part; add the remaining isolated points as singletons |
| perfectly normal ⇒ countably paracompact | opt | standard (Dowker); not needed by the 39 spaces |
| paracompact ∧ ultraconnected ⇒ compact | opt | π-Base reaches it through ultraparacompactness; not checked |

**Count (87):** 15 ML, 2 have, 57 easy (counting the three definitional σ-local-compactness clauses and
the three indiscrete clauses of the foundations parcel), 8 real (hereditarily Lindelöf scattered ⇒
countable; ED T₂ ⇒ sequentially discrete; metrizable WLC ⇒ completely metrizable; countably compact
regular ⇒ Baire; normal pseudocompact ⇒ limit point compact; paracompact countably compact ⇒ compact;
regular Lindelöf ⇒ paracompact; paracompact ccc ⇒ Lindelöf), 5 opt; plus 6 general theorems used by
direct proofs (the Ishikawa direction, the countably-paracompact Jones lemma and the π-base Baire theorem
real; the isolated-points pseudocompactness theorem, the countably-compact-plus-isolated theorem and the
product of two scattered spaces easy to medium) and the regular-open API (regular ⇒ semiregular is easy
once it exists).

### 2.3 Characterisation and the empty space

The existing characterisation ("at most one point ⇒ empty or one-point space") induces clauses only for
properties with an invariance lemma; all 18 get one (§3), so it will induce "subsingleton ⇒ P" for each
new P that both spaces have (all but second category, where the two listed spaces differ). Nothing else
is needed for the subsingleton hub.

### 2.4 False as stated for our definitions

| statement | where | why false | correct form |
|---|---|---|---|
| extremally disconnected ⇒ totally separated | book Fig. 9 | the indiscrete pair is ED (hyperconnected) | ED ∧ T₂ ⇒ totally separated |
| pseudocompact ∧ normal ⇒ countably compact | book p. 20, [W] 17J.3 | needs T₁: the left-ray topology on ω (open sets [0, n)) is hyperconnected, so pseudocompact, ultraconnected, so normal, and not countably compact. Not one of our 39 spaces (a candidate row of the right/left-order family) | normal ∧ pseudocompact ⇒ limit point compact |
| discrete ⇒ second category; completely metrizable ⇒ second category; locally compact T₂ ⇒ second category | book pp. 25, 37, 42 | the empty space | with `nonempty`, or Baire ∧ ¬2C ⇒ subsingleton |
| hyperconnected ⇒ not Hausdorff; ultraconnected ⇒ not T₁ | book p. 30 (for nontrivial spaces) | one-point space | hyperconnected ∧ T₂ ⇒ subsingleton; ultraconnected ∧ R₀ ⇒ indiscrete |
| scattered ⇒ totally disconnected | (folklore) | Sierpiński space | scattered ∧ T₁ ⇒ TD |

π-Base's theorems are all correct for these definitions as far as checked (`sanity.py`), as expected: π-Base
is unbundled where we are.

### 2.5 Transfers

✓ = true and cheap; "needed" = used by one of the 39 spaces. Conditions as in the existing transfer
theorems (`argN.nonempty` where X × ∅ or X ⊕ ∅ breaks the converse).

| property | sum X ⊕ Y | product X × Y | countable power X^ℕ | one-point compactification | open extension |
|---|---|---|---|---|---|
| LPC | iff ✓ | – | – (derived) | compact ⇒ (derived) | iff via countably compact (derived) |
| ccc | iff ✓ | result ⇒ args ✓ (× preservation not in ZFC) | result ⇒ arg ✓ **needed** (ω₁^ℕ) | iff ✓ | from hyperconnected (derived) |
| discrete | iff ✓ | iff (nonempty) ✓ | result ⇔ arg subsingleton ✓ | (derived) | (derived) |
| FH | iff ✓ | iff (nonempty) ✓ | iff ✓ | (derived) | ¬ for nonempty X (derived from ¬T₂) |
| SR | iff ✓ | args ⇒ result ✓ | args ⇒ result ✓ | (derived) | (derived: hyperconnected, not indiscrete) |
| PsC | iff ✓ **needed** (FR initial + ℕ) | result ⇒ args (nonempty) ✓ **needed** (Sorgenfrey plane) | result ⇒ arg ✓ | (compact) | (hyperconnected) |
| LRC | iff ✓ | iff (nonempty) ✓ | (derived from WLC) | (compact) | (derived) |
| σLC | derived from σ-compact ∧ WLC everywhere: no transfer needed | | | | |
| Pa | iff ✓ | arg1 Pa ∧ arg2 compact ⇒ result (ML instance) | – | (compact) | (derived) |
| CPa | iff ✓ **needed** (FR initial + ℕ) | – | – | (compact) | (derived via countably compact) |
| HC | result ⇒ args ✓; two nonempty ⇒ ¬result ✓ | iff (nonempty) ✓ | iff ✓ | – | result always ✓ **needed** (both open extensions) |
| UC | as HC | iff (nonempty) ✓ | iff ✓ | – | iff ✓ |
| TPD | iff ✓ | iff (nonempty) ✓ | iff ✓ | (derived) | (derived from ¬T₁) |
| ED | iff ✓ (ML Sigma instance for ⇐) | – (βℕ × βℕ is not ED) | – | – | (hyperconnected) |
| Sc | iff ✓ **needed** (four sums) | iff (nonempty) ✓ (⇒ factors **needed**, Sorgenfrey plane; ⇐ used as a general theorem for the plank) | result ⇔ arg subsingleton ✓ **needed** (FR power, ω₁^ℕ) | iff ✓ **needed** (rational sequence compactification) | iff ✓ **needed** (both) |
| CM | iff ✓ (ML ⇐) | iff (nonempty) ✓ (ML ⇐) | iff ✓ (ML ⇐) **needed** (Baire space) | (derived) | (¬T₂) |
| 2C | result ⇔ arg1 ∨ arg2 ✓ | result ⇒ args ✓ (⇐ false in general) | result ⇒ arg ✓ | (derived) | result has an isolated point ✓ **needed** |
| SC | result ⇒ args ✓; two nonempty ⇒ ¬result ✓ | iff (nonempty) ✓ | iff ✓ | – | (hyperconnected) |

"–" means not true in general (or not worth stating now). About 40 transfer clauses are marked ✓; 12
are needed for the 39 spaces (they give the 16 cells marked X in §5).

### 2.6 What the projection does not decide

π-Base's own spaces witness all but four consistent pairs that mention a new property; all four have
witnesses among our constructions: ¬T₀ ∧ ¬LPC and ¬T₀ ∧ ¬ccc (discrete ℕ or ℝ ⊕ indiscrete pair),
ultraconnected ∧ ¬first countable (closed extension of [0, ω₁], a candidate operator), ultraconnected ∧
¬WLC (left ray on ω₁ to the power ℕ) [own]. Of the consistent 3-combinations that mention a new
property, 1,679 are witnessed by no single π-Base space and 906 by no binary sum of π-Base spaces
(`triples.py` with the sum rules of §2.5). Most of those are non-T₀ variants (a product with the
indiscrete pair, not computed) or meagre variants (a product with ℚ). The residue that needs spaces we
do not have, from inspection of the list: **Dowker-type** (T₁ ∧ completely normal ∧ ¬countably
paracompact: Rudin's Dowker space is normal, whether a completely normal one exists in ZFC I did not
check), **Hewitt-type strongly connected regular spaces** (regular ∧ strongly connected ∧ ¬first
countable, ∧ ¬separable, …: the corkscrews, book #90–92), and **semiregular/functionally Hausdorff
separations among countably compact Hausdorff spaces** (T₂ ∧ countably compact ∧ ¬FH: Tychonoff
corkscrew-like). None of this matters for the grid; it matters for a future study over these properties.

## 3. Homeomorphism invariance

Every property needs `lean_invariant` (`∀ e : X ≃ₜ Y, P X ↔ P Y`). All are immediate; ready-made in
Mathlib: `Homeomorph.paracompactSpace_iff`, `extremallyDisconnected_of_homeo` (one direction; apply to
`e.symm`), `Homeomorph.baireSpace` (one direction), discrete (existing
`TopologyByExample.Homeomorph.discreteTopology_iff`), LPC and ccc (existing). The rest are short:
- second category: a homeomorphism maps nowhere dense sets to nowhere dense sets (or the residual filter
  to the residual filter); the only one needing a lemma of its own (Mathlib has `IsMeagre` image lemmas?
  not found by grep; write it);
- semiregular: interior and closure commute with a homeomorphism;
- countably paracompact: covers and local finiteness transport (as Mathlib does for paracompactness);
- completely metrizable: `IsClosedEmbedding.IsCompletelyMetrizableSpace` applied to `e.symm`;
- hyperconnected: images of preirreducible sets (`IsPreirreducible.image`);
- the formula properties (FH, PsC, LRC, σLC, UC, TPD, Sc, SC): composition with `e`.

All go into `Theorems/HomeomorphInvariance.lean` (foundations parcel).

## 4. Secondary properties

See §1.19: `baire`, `locally-compact`, `has-isolated-point`, `sequentially-discrete` are new; the hubs
are existing. Each new one needs a property record (role secondary, forms, `lean`, `lean_invariant`).

## 5. The 702 cells

### 5.1 Totals

| how | cells |
|---|---|
| already settled (the promoted three: 102 of their 117 cells) | 102 |
| derived by the theory of §2 from current rows plus the facts below | 536 |
| from the construction (transfer theorems of §2.5) | 16 |
| direct proof of a main value | 46 (29 easy, 16 medium, 1 medium-hard) |
| independent of ZFC (asserted `independent`, two Lean cases each) | 2 |
| **total** | **702** |

Plus 4 secondary facts asserted directly (cofinite ℕ countable and without isolated points, ℚ without
isolated points, the double arrow space uncountable; all easy, some may already exist in Lean). The
promoted three's 15 missing cells: limit point compactness on 10 spaces (9 derived through the new T₁ ∧
LPC ⇒ countably compact, 1 independent) and the countable chain condition on 5 (discrete ℝ derived; ω₁,
Vaughan's space, Mysior's space and the cone direct; ω₁^ℕ from the power).

No cell is open. The expectations most at risk (my arguments, not checked against literature): Mysior's
space not countably paracompact; the non-Urysohn space pseudocompact; the Franklin–Rajagopalan space with
a point at infinity not semiregular; the initial part of the Franklin–Rajagopalan space countably
paracompact; the Sorgenfrey plane and the rational sequence topology not countably paracompact (the
general theorem of §2.2, which π-Base also asserts); the Sorgenfrey plane of second category (neither
source knows).

### 5.2 The grid

Legend: `+`/`−` expected value; `h` already settled; no tag: derived; **D** direct proof (see §5.3);
`X` from the construction; **I** independent. Source flags: `!b` the book says the opposite (bundling),
`–b` the book prints a dash, `?b` the book leaves it blank, `?π` π-Base leaves it unknown. π-Base agrees
wherever it has a value. Columns: LPC limit point compact, ccc, Dis discrete, FH functionally Hausdorff,
SR semiregular, PsC pseudocompact, LRC locally relatively compact, σLC, Pa paracompact, CPa countably
paracompact, HC hyperconnected, UC ultraconnected, TPD, ED, Sc scattered, CM completely metrizable, 2C
second category, SC strongly connected.

| space | LPC | ccc | Dis | FH | SR | PsC | LRC | σLC | Pa | CPa | HC | UC | TPD | ED | Sc | CM | 2C | SC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| arens-fort-space | − | +h | −h | + | + | − | − | − | + | + | − | − | + | −**D** | +**D** | −–b | + | − |
| baire-space | − | +h | −h | + | + | − | − | − | + | + | − | − | + | − | − | +X | + | − |
| cofinite-naturals | +h | +h | −h | − | − | + | + | + | + | + | +**D** | − | + | +!b | − | −–b | − | + |
| cofinite-reals | +h | +h | −h | − | − | + | + | + | + | + | +**D** | − | − | +!b | − | −–b | +**D** | + |
| comb-space | +h | +h | −h | + | + | + | + | + | + | + | − | − | − | − | − | + | + | − |
| cone-lexicographic-square | +h | −**D** | −h | + | + | + | + | + | + | + | − | − | − | − | − | − | + | − |
| discrete-naturals | − | +h | +h | + | + | − | + | + | + | + | − | − | + | + | + | + | + | − |
| discrete-reals | −h | − | +h | + | + | − | + | − | + | + | − | − | + | + | + | + | + | − |
| double-arrow | +h | +h | −h | + | + | + | + | + | + | + | − | − | + | − | − | −–b | + | − |
| empty-space | +h | +h | +h | + | + | + | + | + | + | + | + | + | + | + | + | + | −**D** | + |
| franklin-rajagopalan-initial | **I** | +h | −h | + | + | **I** | + | − | − | +**D** | − | − | + | − | +**D** | − | + | − |
| franklin-rajagopalan-initial-plus-naturals | − | +h | −h | + | + | −X | + | − | − | +X | − | − | + | − | +X | − | + | − |
| franklin-rajagopalan-plank | +h | +h | −h | + | + | + | + | − | − | + | − | − | + | − | +**D** | − | + | − |
| franklin-rajagopalan-plus-compactification | +h | +h | −h | + | + | + | + | − | − | + | − | − | + | − | +X | − | + | − |
| franklin-rajagopalan-point | +h | +h | −h | + | −**D** | + | − | − | − | + | − | − | + | − | +**D** | − | + | − |
| franklin-rajagopalan-power | +h | +h | −h | + | + | + | − | − | − | + | − | − | + | − | −X | − | + | − |
| franklin-rajagopalan-power-plus-compactification | +h | +h | −h | + | + | + | − | − | − | + | − | − | + | − | −X | − | + | − |
| franklin-rajagopalan-space | +h | +h | −h | + | + | + | + | − | − | + | − | − | + | − | +**D** | − | + | − |
| indiscrete-pair | +h | +h | −h | − | +!b | + | + | + | + | + | + | + | − | +!b | − | −–b | + | + |
| k-topology | − | +h | −h | +**D** | −**D** | −**D** | − | − | − | − | − | − | −**D** | − | − | −–b | +**D** | − |
| left-ray-omega-one | +h | +h | −h | − | − | + | − | − | − | +?π | +**D** | +**D** | − | + | +**D** | − | + | + |
| lexicographic-square | +h | −h | −h | + | + | + | + | + | + | + | − | − | −**D** | − | − | −–b | + | − |
| mysior-space | −h | −**D** | −h | + | + | −**D** | − | − | − | −**D** | − | − | + | − | +**D** | − | + | − |
| non-urysohn-space | − | +h | −h | − | +**D** | +**D** | − | − | − | − | − | − | + | − | +**D** | − | + | − |
| omega-one | +h | −**D** | −h | + | + | + | + | − | − | + | − | − | + | − | +**D** | −–b | + | − |
| omega-one-open-extension | +h | +h | −h | − | − | + | − | − | − | + | +X | − | − | + | +X | − | + | + |
| omega-one-power | +h | −X | −h | + | + | + | − | − | − | + | − | − | + | − | −X | − | + | − |
| omega-one-power-open-extension | +h | +h | −h | − | − | + | − | − | − | + | +X | − | − | + | −X | − | + | + |
| one-point-space | +h | +h | +h | + | + | + | + | + | + | + | + | + | + | + | + | + | +**D** | + |
| rational-sequence-compactification | +h | +h | −h | + | + | + | + | + | + | + | − | − | + | − | +X | − | + | − |
| rational-sequence-topology | −h | +h | −h | + | + | −**D** | + | − | − | −**D**?b | − | − | + | − | +**D** | −–b | + | − |
| rationals | − | +h | −h | + | + | − | − | − | + | + | − | − | + | − | − | − | − | − |
| sierpinski-space | +h | +h | −h | − | − | + | + | + | + | + | +**D** | + | − | +!b | + | −–b | + | + |
| sorgenfrey-line | − | +h | −h | + | + | − | − | − | + | + | − | − | + | − | − | −–b | +**D** | − |
| sorgenfrey-plane | −h | +h | −h | + | + | −X | −?π | − | − | −**D** | − | − | + | − | −X | −–b | +**D**?π?b | − |
| stone-cech-naturals | +h | +h | −h | + | + | + | + | + | + | + | − | − | + | +**D** | −**D** | −–b | + | − |
| two-limit-sequence | +h | +h | −h | − | −**D** | + | + | + | + | + | − | − | + | −**D** | +**D** | − | + | − |
| unit-interval | +h | +h | −h | + | + | + | + | + | + | + | − | − | − | − | − | + | + | − |
| vaughan-space | +h | −**D** | −h | + | + | + | + | − | − | + | − | − | + | − | +**D** | − | + | − |

(The derived cells use the theory of §2 including its "real" items but none of the "opt" ones: removing
the optional clauses leaves every cell settled, checked.)

### 5.3 The direct proofs

e easy, m medium, mh medium-hard. Parcel: §6.

| space | value | argument | diff. | parcel |
|---|---|---|---|---|
| arens-fort-space | ¬ED | the even columns form an open set whose closure adds only the special point, and is not open there | e | C-1 |
| arens-fort-space | scattered | one non-isolated point | e | C-1 |
| cofinite-naturals | hyperconnected | Mathlib instance `IrreducibleSpace (CofiniteTopology ℕ)` | e | C-1 |
| cofinite-naturals | countable; no isolated point (facts) | | e | C-1 |
| cofinite-reals | hyperconnected | the same instance | e | C-1 |
| cofinite-reals | second category | nowhere dense sets are finite; ℝ is uncountable | e | C-1 |
| cone-lexicographic-square | ¬ccc | an open subset homeomorphic to L × (0,1), and L has uncountably many disjoint open intervals | e/m | C-4 |
| double-arrow | uncountable (fact) | | e | C-1 |
| empty-space | ¬second category | `IsMeagre.empty` | e | C-1 |
| one-point-space | second category | {pt} is open | e | C-1 |
| franklin-rajagopalan-space | scattered | ℕ isolated; the remaining points form a copy of the well-ordered τ | m | C-3 |
| franklin-rajagopalan-initial | scattered | subspace of the above (hereditary; or the same argument) | e | C-3 |
| franklin-rajagopalan-initial | countably paracompact | general theorem: closed countably compact part (a copy of ω₁) plus isolated points | m | C-3 |
| franklin-rajagopalan-initial | LPC, PsC independent | cases: 𝔱 = ℵ₁ ⇒ countably compact ⇒ both; 𝔱 > ℵ₁ ⇒ ¬countably compact, T₁ ⇒ ¬LPC, normal ⇒ ¬PsC (existing cases of countable compactness) | e | C-3 |
| franklin-rajagopalan-plank | scattered | product of two scattered spaces (general theorem, owned by T-D) | m | C-3 |
| franklin-rajagopalan-point | scattered | as the space, plus ∞ | m | C-3 |
| franklin-rajagopalan-point | ¬semiregular | every regular open set containing ∞ contains tower points x_β for large β (their basic neighbourhoods lie in the closure of N(α'', F'')), so none lies inside N(α', F') | m | C-3 |
| vaughan-space | ¬ccc | uncountably many isolated points (α, i) | e | C-3 |
| vaughan-space | scattered | a point of least rank in a subset is isolated in it (rank structure of the basic neighbourhoods) | m | C-3 |
| k-topology | functionally Hausdorff | the identity to ℝ is continuous | e | C-2 |
| k-topology | ¬semiregular | int cl((−1,1) ∖ K) = (−1,1), so regular open sets are Euclidean open sets | m | C-2 |
| k-topology | ¬pseudocompact | x ↦ x | e | C-2 |
| k-topology | ¬TPD | t ↦ 1 + t is a path | e | C-2 |
| k-topology | second category | general theorem of T-C (finer than ℝ, nonempty open sets contain Euclidean ones) | m | C-2 |
| sorgenfrey-line | second category | the same general theorem | m | C-2 |
| sorgenfrey-plane | second category | the same, for half-open boxes over ℝ² | m | C-2 |
| sorgenfrey-plane | ¬countably paracompact | general theorem (separable, closed discrete antidiagonal of size 𝔠; existing result used for non-normality) | m | C-2 |
| rational-sequence-topology | scattered | rationals isolated; any set of irrationals is discrete | e | C-2 |
| rational-sequence-topology | ¬pseudocompact | general theorem: the integers form an infinite closed discrete set of isolated points | e | C-2 |
| rational-sequence-topology | ¬countably paracompact | general theorem (ℚ dense, irrationals closed discrete; existing result) | m | C-2 |
| left-ray-omega-one | hyperconnected; ultraconnected; scattered | every nonempty open set contains 0; closed sets are final segments; least elements are isolated | e ×3 | C-1 |
| lexicographic-square | ¬TPD | a vertical segment is a path | e/m | C-1 |
| omega-one | scattered; ¬ccc | well order; uncountably many isolated successors | e ×2 | C-1 |
| rationals | no isolated point (fact) | | e | C-1 |
| sierpinski-space | hyperconnected | | e | C-1 |
| stone-cech-naturals | ED | Mathlib (Stonean), for `StoneCech ℕ` | e | C-1 |
| stone-cech-naturals | ¬scattered | ℕ* has no isolated point (an infinite subset of ℕ lies in two free ultrafilters) | m | C-1 |
| mysior-space | ¬ccc; scattered | uncountably many isolated points; upper points isolated, base-line points isolated in the base line, then ∞ | e ×2 | C-4 |
| mysior-space | ¬pseudocompact | general theorem: points (−n, 1) form a closed discrete set of isolated points (it avoids the tails) | e | C-4 |
| mysior-space | ¬countably paracompact | Ishikawa direction with Fₙ = {(1/k, 0) : k ≥ n} (closed: base-line sets away from ∞ are closed); if Gₙ ⊇ Fₙ are open, all but countably many base-line points of (1, 2) are in every cl Gₙ (the vertical part of W_z meets the slopes of the wedges at the 1/k, and only countably many z lose all of those points) | mh | C-4 |
| non-urysohn-space | semiregular | the basic neighbourhoods of the poles and of the cₙ are regular open (checked by hand [own]) | m | C-4 |
| non-urysohn-space | scattered | rank 3 | e | C-4 |
| non-urysohn-space | pseudocompact | continuity at a forces f(cₙ) within ε of f(a) for n ≥ N; finitely many other columns are convergent sequences | m | C-4 |
| two-limit-sequence | ¬SR; ¬ED; scattered | every regular open set containing a contains b; the evens; rank 2 | e ×3 | C-4 |

### 5.4 Sources: disagreements and pins

π-Base: no disagreement on any of the 21 spaces it maps. It leaves unknown: left ray on ω₁ countably
paracompact (we: true, through countable compactness), Sorgenfrey plane locally relatively compact (we:
false, from ¬WLC) and second category (we: true). The existing `_flag` ignores a source's unknown, so no
pin.

The book: 5 cells say `lacks` where we say true, all because the book bundles Hausdorff: semiregular on
the indiscrete pair; extremally disconnected on cofinite ℕ, cofinite ℝ, the indiscrete pair and the
Sierpiński space. And 12 cells print a dash for topologically complete on non-metrizable spaces, which
`_flag` would report as "says inapplicable, we say false". Two ways:

1. **Recommended (tooling parcel, small):** (a) a property field `book_bundles: [t2]`, meaning the book's
   column is this property ∧ Hausdorff: the validator then compares the Mathlib crosswalk's expression with
   the conjunction and the π-Base crosswalk's `conjunction` with [own id, P3], and the grid compares the
   book's mark with our value ∧ T₂ (so no flag where the book is right about its own notion); (b) read a
   book dash as false in `grid` (the owner's rule: a property of a subclass is false outside it), flagging
   only where we say true; (c) accept a negated π-Base cross-id (`~P000056`) and negate π-Base's value.
   Then **no pin** for these 17 cells, and the two crosswalks need no change.
2. Otherwise: drop the book cross-id of semiregular and extremally disconnected (the validator forbids
   both cross-ids today because the crosswalks record the bundled notion) and pin 12 dash cells; second
   category still needs (c).

The crosswalks are right as they stand (the Mathlib crosswalk records the book's bundled semiregular and
extremally disconnected as the book's concept, the π-Base crosswalk the conjunctions, and both record the
book's strongly locally compact correctly). The plan's §1.3 claim that they disagree is wrong. One
crosswalk addition: Mathlib `LocallyCompactSpace` and `BaireSpace` need to be recorded in the Mathlib
crosswalk if the secondary properties carry `mathlib` cross-ids (they are there as variants; check that
the validator accepts a variant's declaration).

## 6. Parcels

Files in `parcels/`. Sizes relative to the earlier studies' parcels (small ≈ the connectedness
"sierpinski" parcel, medium ≈ "transfers", large ≈ "S6").

| parcel | content | size | needs |
|---|---|---|---|
| F0 `foundations` | Lean definitions (classes + `_iff`), invariance lemmas, empty/subsingleton/indiscrete instances, the regular-open API, the four new secondary properties | medium | – |
| T-D `disconnectedness` | §2.2 T-D clauses, sequentially discrete, transfers of discrete/Sc/ED/TPD, product of scattered | medium | F0 |
| T-B `connectedness-extremes` | T-B clauses, transfers of HC/UC/SC | medium | F0 |
| T-C `category` | T-C clauses, the π-base Baire theorem, transfers of CM/2C, has isolated point | medium | F0 |
| T-K `compactness` | T-K clauses, the isolated-points pseudocompactness theorem, transfers of LPC/PsC/LRC | small | F0 |
| T-S `separation` | T-S clauses, transfers of FH/SR | small | F0 |
| T-P `paracompactness` | T-P clauses incl. Lindelöf regular ⇒ paracompact, Ishikawa, CP-Jones, the CC-plus-isolated theorem; transfers of Pa/CPa/ccc | large | F0 |
| C-1 `cells-simple` | direct facts on 16 small or π-Base-mapped spaces | medium | F0 (+ T-C, T-D for the statements they cite) |
| C-2 `cells-real-line` | K-topology, Sorgenfrey line and plane, rational sequence topology | medium | T-C, T-K, T-P |
| C-3 `cells-franklin-rajagopalan-vaughan` | FR family and Vaughan's space | medium | T-D, T-P |
| C-4 `cells-own-hausdorff` | Mysior's space, the non-Urysohn space, the two-limit sequence, the cone | medium | T-K, T-P, T-S |
| R `tooling` | validator and grid changes of §5.4 | small | – |
| W `content-records` | property, theorem and value records, forms, order, conditions | large | names from F0 and T-*; prose pass |
| I `integration` | move Wip files, generated checks, differences, crosswalk and docs, clean build, lint | medium | all |

Shared lemmas and their single owner are listed in each parcel; the rule: a parcel that needs a lemma
owned elsewhere states it with `sorry`-free *assumption* (as a hypothesis) in its Wip file and lists it,
never proves it.

## 7. Decisions for the owner

**One question where the literature splits and the answer changes the grid:**

- **Mathlib's `LocallyCompactSpace` as a main property?** "Locally compact" has three non-equivalent
  unbundled meanings (one compact neighbourhood: the book, our main `weakly-locally-compact`; a
  neighbourhood with compact closure: the book's strongly locally compact, being added; a base of compact
  neighbourhoods: Willard 18.1, Mathlib, π-Base P130), all equal for Hausdorff spaces. Mathlib's is
  canonical in Lean. *Recommendation:* secondary now (it carries the Baire theorem), main later if wanted;
  making it main adds 39 cells, almost all derived (Hausdorff spaces: from WLC; non-Hausdorff: about 8
  direct proofs), and one new column to every later row.

**Choices made, for information (no ruling needed):**

- Unbundled semiregular, extremally disconnected, pseudocompact, paracompact, countably paracompact (the
  standing rule); the book's bundling recorded as terminology and handled by `book_bundles` (§5.4).
- The book's strongly locally compact is π-Base's "locally relatively compact" (equivalent for every
  space); id `locally-relatively-compact`, name from π-Base, the book's name an alias.
- Second category is the book's "of second category in itself" (`¬ IsMeagre univ`), false for the empty
  space; Baire becomes a secondary property. Positive implications into second category use the clause
  "Baire and not second category ⇒ at most one point" (no side condition) plus a conditional theorem for
  one-point spaces.
- Strongly connected keeps the book's and π-Base's name, with a note that the phrase has other meanings.
- Completely metrizable is the name; "topologically complete" an alias with a warning (Willard uses it for
  Čech-completeness).
- σ-locally compact kept as an abbreviation of σ-compact ∧ weakly locally compact (three definitional
  clauses), as decided.
- The book's "Urysohn" column is our `functionally-hausdorff` (our `urysohn` is T₂½, as Willard and
  Engelking use the word).
- New secondary properties `baire`, `locally-compact`, `has-isolated-point`, `sequentially-discrete`.
- Book dashes read as false (subclass rule) rather than pinned; a negated π-Base cross-id for second
  category.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
