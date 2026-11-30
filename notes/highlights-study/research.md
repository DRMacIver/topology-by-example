# Highlights study: sizing research note

Research note prepared by an AI agent (Claude) on 2026-11-30, to plan a "highlights" study that joins
a few separation properties with a few countability and compactness properties. It is a working
document, not reader-facing content. Other agents were editing the checkout while it was written:
nothing outside `notes/highlights-study/` and `work/` was changed, and `lake build` was not run.

Source tags: **[repo]** computed from `content/` by the package (ZFC derivations); **[πB]** the π-Base
snapshot; **[ML]** Mathlib at the pin, checked by grep; **[ref]** a cited work, page checked in
`work/refs/` (Handbook = *Handbook of Set-Theoretic Topology*, printed pages; Enc = *Encyclopedia of
General Topology*, printed pages); **[own]** my own argument, unverified until formalised; **[mem]**
memory only.

Data files beside this note (regenerate with `uv run python notes/highlights-study/analyse.py`):

- `variants.csv`: the headline numbers for every property set considered (§4).
- `<variant>/clauses.txt`: content's irredundant clauses (with the one new theorem), π-Base's clauses,
  and the rows on which they differ.
- `<variant>/base-rows.csv`: the base rows and the space chosen for each.
- `<variant>/rows.csv`: every consistent row with its canonical witness (a sum of base spaces), or
  `open`.
- `grid-19.csv`: rows of the 27 existing spaces on all 19 main properties [repo], and of the planned
  spaces [own/ref claims].
- `analyse.py`: the script. The planned spaces' rows (`NEW`) are hard-coded claims from §2.

Row order of the recommended set (§5): **T2 reg nor FC SC sep Lin cpt cc met sc**
(`t2, regular, normal, first-countable, second-countable, separable, lindelof, compact,
countably-compact, metrizable, sequentially-compact`). Rows on all 19 properties use the
`grid-19.csv` order: FC SC sep Lin met T2 cpt σc cc sc WLC | T0 T1 T2½ reg CR nor CN PN.

## Summary

1. **Drop completely regular; take sequentially compact instead** (the brief's own swap). The brief's
   eleven are fine as a theory (116 combinations, ZFC, equal to π-Base's after one new theorem), but
   completely regular costs three hard "Jones machine" constructions (regular, not completely
   regular, plus first countable, separable or countably compact) and one row I cannot witness with
   confidence. None of the classical theorems the study is about mentions complete regularity.
2. **Recommended: 11 properties, 122 consistent combinations, 19 basis implications, 19 base rows,
   4 open rows** (Nyikos's Problem 1, split by normality). Every other combination has a ZFC witness
   I can name: 100 from sums of existing spaces, 18 more with five new spaces.
3. **One new theorem: first countable, countably compact Hausdorff spaces are regular.** content
   lacks it, so content's projection allows two rows π-Base rules out. It has a ten-line proof and
   is easy in Lean (not in Mathlib). With it, content's projection equals π-Base's on every variant
   without perfect normality.
4. **The earlier research overstated two delicate families:**
   - "Separable, first countable, normal, not Lindelöf" has a ZFC example: the first ω₁ levels of the
     Franklin–Rajagopalan space (FR), summed with ℕ. Normality is FR's own Lean proof, essentially
     unchanged [own; confidence about 80%].
   - The non-Hausdorff, normal refinement of Nyikos's combination is realised in ZFC by the **left
     ray topology on ω₁** (π-Base S000217; π-Base lacks its countable compactness).
5. **Delicate rows of the recommended study:**
   - two Nyikos rows, normal and not normal, plus their non-Hausdorff regular copies. Open in ZFC.
     Under 𝔱 = ℵ₁ the normal one is FR. The non-normal one has **no example known to me under any
     axiom**: a new open problem, and so no conditional completeness theorem for now.
   - one row, "first countable, countably compact, regular, not normal" (not separable), is known
     in ZFC from Vaughan (1979), but I could not read the paper. Two Handbook chapters disagree on
     whether his space is completely regular.
6. **New spaces:**
   - left ray on ω₁: easy;
   - FR⁺, the one-point compactification of FR: easy;
   - Y, FR's first ω₁ levels, and Y ⊕ ℕ: medium;
   - FR with a point at infinity on the integers: medium;
   - FR × FR⁺: medium-hard;
   - Vaughan's space: literature, construction unread, probably hard.

   Three new grid cells would be `unknown`: complete normality of Y and of FR⁺, both tied to the
   existing FR complete-normality problem. The famous spaces in the brief (Niemytzki plane,
   Tychonoff planks, ω₁ + 1, Michael line) are **not needed**, because existing spaces already have
   their rows. They are optional extra pages (§2.5).

## 1. The theory

### 1.1 The brief's eleven (`main/`)

Properties: T2 reg CR nor FC SC sep Lin cpt cc met.

- **content's projection [repo]: 118 consistent rows. π-Base's: 116.** The two extra rows are
  T2, ¬regular, first countable, countably compact, not compact (separable or not). π-Base rules
  them out with T000028 + T000146 ("first countable, countably compact, Hausdorff ⇒ regular").
  content has no such theorem.
- **With the new theorem (§1.3): 116 rows, equal to π-Base's** (set-equal, checked). 19 irredundant
  clauses.
- **AND-closure.** All eleven properties are sum-conjunctive (existing `sum-*` transfers). The rows
  other than the 6 Nyikos rows are closed under AND (asserted by `analyse.py`). Base rows:
  20 meet-irreducibles plus top = 21.
- **Coverage.**
  - Existing spaces alone: 86 of 110 non-open rows.
  - With new spaces: 108. The remaining base row, completely regular, not normal, first countable,
    countably compact, not separable, depends on reading Vaughan's space as completely regular
    (§3.4).
  - The completely-regular-vs-regular split needs three **Jones machine** spaces (regular, not
    completely regular, first countable / separable / countably compact): `jones-niemytzki`,
    `jones-fr-product`, `jones-vaughan`, each hard (§2.6).

### 1.2 The recommended set (`no-CR-plus-sc/`)

T2 reg nor FC SC sep Lin cpt cc met sc. **122 consistent rows** (124 without the new theorem; π-Base
122, set-equal). The 19 clauses in decide's priority order (fewest literals, then key). Every theorem
named is an existing `lean` content theorem, except ★:

| # | impossible combination | theorem or chain |
|---|---|---|
| 1 | metrizable, ¬T2 | `metrizable-implies-t2` |
| 2 | metrizable, ¬normal | chain `metrizable-implies-perfectly-normal` → `perfectly-normal-implies-completely-normal` → `completely-normal-implies-normal` (or add a one-line theorem "metrizable ⇒ normal": Mathlib instance) |
| 3 | metrizable, ¬FC | `metrizable-implies-first-countable` |
| 4 | SC, ¬FC | `second-countable-implies-first-countable` |
| 5 | SC, ¬sep | `second-countable-implies-separable` |
| 6 | SC, ¬Lin | `second-countable-implies-lindelof` |
| 7 | compact, ¬Lin | chain `compact-implies-sigma-compact` → `sigma-compact-implies-lindelof` (σ-compact secondary here) |
| 8 | compact, ¬cc | `compact-implies-countably-compact` |
| 9 | sc, ¬cc | `sequentially-compact-implies-countably-compact` |
| 10 | T2, normal, ¬regular | chain `t2-implies-t1` → `t1-implies-r0` → `normal-r0-implies-completely-regular` → `completely-regular-implies-regular` (the separation study's chain with T2 prepended) |
| 11 | T2, compact, ¬normal | `compact-t2-implies-normal` |
| 12 | regular, Lindelöf, ¬normal | `regular-lindelof-implies-normal` |
| 13 | FC, cc, ¬sc | chain `first-countable-implies-frechet-urysohn` → `frechet-urysohn-implies-sequential` → `sequential-countably-compact-implies-sequentially-compact` (as in S3) |
| 14 | separable, metrizable, ¬SC | `separable-metrizable-implies-second-countable` |
| 15 | Lindelöf, metrizable, ¬sep | `lindelof-metrizable-implies-separable` |
| 16 | Lindelöf, cc, ¬cpt | `lindelof-countably-compact-implies-compact` |
| 17 | metrizable, sc, ¬cpt | `metrizable-sequentially-compact-implies-compact` |
| 18 | T2, FC, cc, ¬regular | ★ `first-countable-t2-countably-compact-implies-regular` (new) |
| 19 | T2, regular, SC, ¬metrizable | `regular-t2-second-countable-implies-metrizable` (Urysohn metrization) |

These are exactly the classical theorems the brief lists, plus the bookkeeping ones.

- Compact Hausdorff ⇒ normal; regular Lindelöf ⇒ normal; Urysohn metrization.
- Metrizable ⇒ normal and first countable; separable metrizable ⇔ second countable (#5 and #14).
- Countably compact Lindelöf ⇒ compact; metrizable countably compact ⇒ compact (derived from #13
  and #17, as in S3); first countable countably compact ⇒ sequentially compact.
- Hausdorff normal ⇒ regular (Urysohn's lemma, through R₀).
- First countable countably compact Hausdorff ⇒ regular.

The π-Base clause set (`no-CR-plus-sc/clauses.txt`) is logically equivalent. π-Base's
metrizable ∧ countably compact ⇒ compact is our #13 + #17, as in S3. Tooling should need nothing new:
chains are supported.

**Theory guard.** content's full ZFC projection onto these properties, with ★ added, equals the 19
clauses, so the slice check's guard will pass once ★ exists. Without ★ it would report the two rows.

### 1.3 The new theorem ★

**First countable, countably compact Hausdorff spaces are regular.** [own proof; standard: π-Base
T000028; Handbook ch. 12 (Vaughan) p. 571 calls it routine.]

1. Let x ∉ F, with F closed, and let U₀ ⊇ U₁ ⊇ … be a neighbourhood base at x. Suppose no Uₙ has
   closure disjoint from F, and pick yₙ ∈ cl Uₙ ∩ F.
2. By countable compactness, (yₙ) has a cluster point y. Then y ∈ F, so y ≠ x.
3. Take disjoint open V ∋ x and W ∋ y, and m with Uₘ ⊆ V. Then cl Uₘ ∩ W = ∅.
4. So yₙ ∉ W for all n ≥ m, contradicting that y is a cluster point.

It also uses that Mathlib's `RegularSpace` is equivalent to "every neighbourhood contains a closed
neighbourhood" (`regularSpace_iff_closure` or similar). **Mathlib: absent** (no regularity result in
`Topology/Compactness/CountablyCompact.lean`). **Lean: easy**, about 60–100 lines, using Mathlib's
`CountablyCompactSpace` cluster-point API.

It changes content's projection of *every* study whose properties include T2, regular, FC and cc. In
the merged 19-property world it was already in the separation note's list (§4.2 there). Adding it
changes nothing in the published studies: none has regular together with FC and cc.

### 1.4 Sum-conjunctivity

All eleven properties have `sum-*` transfer theorems in content (`iff-all`), so they are
sum-conjunctive. AND-closure of the non-open rows is checked by `analyse.py`.

## 2. Witnesses

### 2.1 Base rows of the recommended study (T2 reg nor FC SC sep Lin cpt cc met sc)

| # | base row | space | status | row on the 19 (FC SC sep Lin met T2 cpt σc cc sc WLC \| T0 T1 T2½ reg CR nor CN PN) |
|---|---|---|---|---|
| 0 | `11111111111` | `one-point-space` (top) | existing | `11111111111 \| 11111111` |
| 1 | `01111111101` | `indiscrete-pair` | existing | `11110011111 \| 00011111` |
| 2 | `00111111101` | `sierpinski-space` | existing | `11110011111 \| 10000110` |
| 3 | `00011111101` | `cofinite-naturals` | existing | `11110011111 \| 11000000` |
| 4 | `11110111101` | `double-arrow` | existing | `10110111111 \| 11111111` |
| 5 | `11100111101` | `rational-sequence-compactification` | existing | `00110111111 \| 11111100` |
| 6 | `11110011101` | `lexicographic-square` | existing | `10010111111 \| 11111110` |
| 7 | `11100100101` | `franklin-rajagopalan-plus-compactification` | existing | `00100100111 \| 11111100` |
| 8 | `11110000101` | `omega-one` | existing | `10000100111 \| 11111110` |
| 9 | `11111110010` | `baire-space` | existing | `11111100000 \| 11111111` |
| 10 | `11110000010` | `discrete-reals` | existing | `10001100001 \| 11111111` |
| 11 | `11100111100` | `stone-cech-naturals` | existing | `00110111101 \| 11111100` |
| 12 | `10011110000` | `k-topology` | existing | `11110101000 \| 11100000` |
| 13 | `11010100000` | `rational-sequence-topology` | existing | `10100100001 \| 11111000` |
| 14 | `00110100101` | **`left-ray-omega-one`** | new, easy | `10100000111 \| 10000110` |
| 15 | `11110100000` | **`franklin-rajagopalan-omega-one` ⊕ `discrete-naturals`** | new, medium | `10100100001 \| 111111?0` |
| 16 | `10000100101` | **`franklin-rajagopalan-plus-point`** | new, medium | `00100100110 \| 11100000` |
| 17 | `11000100101` | **`franklin-rajagopalan` × `franklin-rajagopalan-compactification`** | new, medium-hard | `00100100111 \| 11111000` |
| 18 | `11010000101` | **`vaughan-space`** | literature, hard? | `10000100111 \| 1111?000` with WLC and CR disputed (§3.4) |

`?` = not settled in ZFC: an explicit `unknown` grid cell with a problem (§3.5). Supporting spaces,
not base spaces but needed as construction arguments:

- `franklin-rajagopalan-omega-one` (Y): `10100100??1 | 111111?0`. Its cc and sc are independent: true
  iff 𝔱 = ℵ₁.
- `franklin-rajagopalan-compactification` (FR⁺): `00110111111 | 111111?0`.

The 14 existing spaces already have their rows in Lean [repo]. The canonical witness of every other
non-open row is the sum of the base spaces above it (`rows.csv`): 100 rows need only existing
spaces, 18 need at least one new one.

### 2.2 `left-ray-omega-one`: ω₁ with the downward-closed sets open

π-Base S000217, "Left ray topology on ω₁". Not in the book.

- **Lean type:** `WithLowerSet OmegaOne` (Mathlib `WithLowerSet`, `Topology.IsLowerSet`,
  `Mathlib/Topology/Order/UpperLowerSetTopology.lean`) [ML]. The open sets are the initial segments.
  [own]
- **Values:**
  - The minimal neighbourhood of α is [0, α], so the space is first countable and weakly locally
    compact: [0, α] is compact, since any open set containing α contains it.
  - {0} is dense, so separable.
  - **Countably compact:** a countable union of proper initial segments is bounded, so a countable
    open cover contains the whole space.
  - **Sequentially compact:** a sequence converges to any upper bound of it.
  - **Not Lindelöf, not compact:** the cover {[0, α]}.
  - **Normal and completely normal:** in every subspace any two nonempty closed sets, which are final
    segments, meet.
  - T₀, not T₁. ¬regular, ¬T2 follow. ¬PN: a nonempty proper final segment is closed and not G_δ.
- **Row:** `10100000111 | 10000110`. The separation half is Sierpiński's. π-Base agrees except where
  it has no value: cc and sc are unknown there, so asserting them is a fill, not a pinned difference.
- **Lean: easy**, 150–250 lines.
- **Why it matters (page content):** Nyikos's question asks for a Hausdorff space. Drop the
  separation and a ZFC example is trivial. A first countable, countably compact Hausdorff space is
  regular (★), so a regular one is the real question. Its T₀ quotient is itself.

### 2.3 `franklin-rajagopalan-omega-one` (Y) and Y ⊕ ℕ: separable, first countable, normal, not Lindelöf

**Definition.** Y is the open subspace of FR of the natural numbers and the indices with countably
many predecessors (the first ω₁ levels). If 𝔱 = ℵ₁, Y = FR.

- **Open:** basic neighbourhoods of an index i lie in {j ≤ i} ∪ ℕ.
- **First countable in ZFC:** each index has countably many predecessors, hence countably many basic
  neighbourhoods. This is the argument of `firstCountableTopology_of_towerNumber_eq`, localised.
- **Separable, locally compact, Hausdorff, CR:** inherited (open subspace of a locally compact T2
  space).
- **Normal [own, about 80%]:** FR's normality proof (`FranklinRajagopalan.instNormalSpace`; van
  Douwen's route) uses only that:
  - an increasing sequence of indices converges to its supremum, which stays in Y, since countable
    unions of countable sets are countable;
  - two disjoint closed sets cannot both have unboundedly many indices;
  - a closed set with bounded indices lies in a compact `downSet α` plus finitely many points.

  All three hold in Y.
- **Not Lindelöf:** the indices of Y form a closed copy of ω₁. Uncountably many indices exist since
  ℵ₁ ≤ 𝔱 (`tower-number-uncountable`).
- **Not perfectly normal:** the closed copy of ω₁ (`well-order-not-perfectly-normal`).
- **cc and sc: independent.**
  - True if 𝔱 = ℵ₁ (Y = FR).
  - False if 𝔱 > ℵ₁: the first ω₁ tower members, a ⊆*-decreasing family of fewer than 𝔱 sets, have
    an infinite pseudo-intersection A. A meets every `cotower i`, i < ω₁, finitely, so it is an
    infinite closed discrete set in Y.

  Both cases are Lean-feasible: medium-low.
- **Completely normal: unknown.** The successor indices are a discrete subspace of size ℵ₁ of a
  separable space, so Y is not CN when 2^ℵ₁ > 𝔠 (the existing `separable-large-discrete-subspace-not-completely-normal`).
  When 2^ℵ₁ = 𝔠 (e.g. under MA_ℵ₁) I have no argument. With 𝔱 = ℵ₁ this is exactly the open FR
  question.
- **The base space is Y ⊕ ℕ:** row `10100100001 | 111111?0`, with cc and sc false in ZFC (the ℕ
  summand).
- **Lean: medium**, 300–500 lines reusing FR's lemmas. Most work is in restating `downSet` and the
  normality proof for the subtype.

**Why this matters.** The earlier note classed "separable, FC, normal, not Lindelöf" as delicate, via
𝔱 = ω₁ or a Q-set from 𝔭 = 𝔱 > ω₁ (Malliaris–Shelah). Y gives one example in ZFC without case
analysis. It is a non-metrizable separable normal first countable locally compact space, so it is
the page to show *why* "separable normal" does not give Lindelöf, against the Jones lemma: its only
large closed set is a copy of ω₁, not discrete.

**Caveat.** I found no literature statement of Y's normality. It is a small variant of FR's, but it
is [own]. Check it first: parcel D, before anything depends on it.

### 2.4 The other new spaces

**`franklin-rajagopalan-compactification` (FR⁺ = OnePoint FR).** Construction
`one-point-compactification(franklin-rajagopalan-space)`, existing operator.

- Its existing transfers give compact, T2, CR, normal.
- New: sequentially compact (no sequence of FR converges to ∞; FR is sc), separable, ¬FC (∞ has
  character 𝔱).
- CN unknown, tied to FR's problem: CN is hereditary, and FR⁺ CN ⇒ FR CN.
- **Easy-medium.** Row: the rational sequence compactification's on the eleven.

**`franklin-rajagopalan-plus-point`** (separation note §4.3) [own]. FR plus a point ∞ whose
neighbourhoods are {∞} ∪ (ℕ ∖ K) for compact K ⊆ FR.

- Hausdorff and Urysohn: the downSets are clopen, compact and avoid ∞'s neighbourhoods.
- Separable. Sequentially compact: FR is, and no sequence of naturals converges to ∞, since that
  would need a pseudo-intersection of the tower.
- Not regular: ∞ against the closed index set.
- Not first countable: ∞ has character cf 𝔱 > ω.
- Not WLC.
- **Medium**, 300–500 lines.
- **Page interest:** the separable analogue of the book's altered long ray (#47). It is the
  canonical Hausdorff, countably compact, non-regular space, and it shows why ★ needs first
  countability.

**FR × FR⁺** [own]. Product operator, existing.

- Separable, CR, WLC.
- Sequentially compact: a product of two sc spaces. Needs a new product transfer for sc (and cc); the
  general theorem `countable-product-sequentially-compact` exists.
- Not FC; not compact.
- **Not normal:** it contains the closed subspace (indices) × (indices ∪ {∞}) ≅ 𝔱 × (𝔱 + 1). The
  Tychonoff-plank argument separates the diagonal from the top edge, using only that countable sets
  of indices are bounded (no Fodor).
- Lean: FR⁺'s index part with ∞ as a closed copy of 𝔱 + 1, the plank argument for a regular
  uncountable well order, closed subspaces of normal spaces are normal (Mathlib). **Medium-hard**,
  400–700 lines.
- Alternative from the literature: van Douwen, "Hausdorff gaps and a nice countably compact nonnormal
  space", Topology Proc. 1 (1976) 239–242 [ref: cited in Handbook ch. 17 (Rudin), p. 779 bibliography;
  not read]. Probably separable and locally compact. The product is preferred: FR already exists.

**`vaughan-space`** [ref, not read]: J. E. Vaughan, "A countably compact, first countable,
nonnormal T₂-space", Proc. AMS 75 (1979) 339–342.

- It is a ZFC example of a first countable, countably compact, non-normal Hausdorff space. Evidence:
  - Enc d-6 (Vaughan), p. 175: "there is a countably compact, first-countable non-normal Hausdorff
    space";
  - Handbook ch. 17 (Rudin), p. 777: listed among "'real' … examples", the Handbook's term for ZFC;
  - Handbook ch. 12 (Vaughan), p. 571: such a space "need not be completely regular" (T₃½),
    citing it. **Checked against the page image.**
- **Conflict:** Rudin (p. 777) calls it "locally compact and countably compact". A locally compact
  Hausdorff space is completely regular, contradicting p. 571. Possibly the paper has two versions.
  For the recommended study it does not matter: the row needs only regular (by ★) and non-normal.
  For the brief's eleven it does (§1.1).
- Presumably not separable, or it would solve Nyikos's problem.
- **Lean: unknown until the paper is read**; I would guess hard. I could not fetch it (AMS returned
  403). **Decision D3.**

### 2.5 Famous spaces the brief suggested: not needed, optional pages

Their rows are already realised by existing spaces, so they are not base spaces of this study. Rows
are [own], checked against the book's charts where it has them.

| space | row on the 19 | same 11-row as | interest |
|---|---|---|---|
| Niemytzki plane (book #82) | `10100100000 \| 11111000` | `rational-sequence-topology` / Sorgenfrey plane (one non-WLC: AND with ℚ) | the classical separable, first countable, completely regular non-normal space; Jones lemma with the axis |
| Tychonoff plank (#86) | `00010111111 \| 11111100` | `rational-sequence-compactification` | compact Hausdorff with a non-normal subspace |
| deleted Tychonoff plank (#87) | `00000100001 \| 11111000` | sum | completely regular non-normal, locally compact |
| ω₁ + 1 | `00010111111 \| 11111110` | lexicographic square, minus FC | compactification of ω₁ |
| one-point compactification of discrete ℝ | `00010111111 \| 11111110` | same | Fort space; CN not PN |
| Michael line | `10000100000 \| 11111110` | sum | normal (in fact CN) with non-normal product with ℚ (needs ℙ, not in the library) |
| ω₁ × (ω₁ + 1) (π-Base S000218) | `00000100111 \| 11111000` | sum | non-separable cc non-normal; the plank argument |

If the owner wants famous pages, the cheapest high-value ones are the **Niemytzki plane** (medium:
a `mkOfNhds` topology and a Jones-lemma non-normality; Mathlib has the Jones lemma) and the
**Tychonoff plank and deleted plank** (medium: products of ordinals and the plank argument, which
FR × FR⁺ needs anyway). Doing the plank first gives FR × FR⁺'s key lemma for free.

### 2.6 The brief's eleven: what CR costs

With completely regular in the set, three more base rows appear: regular, not completely regular,
together with (a) FC ∧ separable, (b) separable ∧ cc, (c) FC ∧ cc. Each needs a Jones machine
(corkscrew) construction.

- (a) on the Niemytzki plane with the rational and irrational axis points.
- (b) on FR × FR⁺.
- (c) on Vaughan's space, or Vaughan's space itself if it is not CR.

Mysior's space covers none of them: it is not FC, not separable, not cc. The book's corkscrews (#90,
#92, #94) are not FC, and π-Base leaves FC, separability and cc of #92 and #94 open.

- A side observation: the book's chart marks the Tychonoff corkscrew (#90) countably compact, but
  π-Base says not (it contains the deleted plank's closed discrete right edge). I did not check the
  page image.
- Each corkscrew is a quotient of ℤ copies with case analysis for regularity and a non-CR argument:
  **hard**, 600–1000 lines each.

## 3. Delicate combinations

### 3.1 Nyikos's Problem 1, refined by normality (4 rows, open)

The rows: FC, separable, cc (hence sc), not compact, regular, with normal or not, each with T2 or
not. The ¬T2 regular rows are equivalent to the T2 ones (the T₀ quotient of a regular space is
Hausdorff, and every property here passes both ways).

- **Normal: open in ZFC.** [ref: Handbook ch. 12, p. 575: "an open problem to find in ZFC a first
  countable, countably compact, separable, T₃-space which is not compact"; existing record
  `nyikos-problem-1`.] Under 𝔱 = ℵ₁, FR realises it: FR is normal, already in Lean. Nyikos (2007,
  §4, cited in the record) has examples whenever 𝔠 ≤ ℵ₂; I did not check whether those are normal.
- **Not normal: unknown to me under any axiom.**
  - Candidates: FR^ℕ under 𝔱 = ℵ₁, if it is not normal (the existing open problem
    `franklin-rajagopalan-power-normality`); FR × FR under 𝔱 = ℵ₁ (unknown: its index part ω₁ × ω₁ is
    normal); van Douwen's 𝔟 = 𝔠 examples (Handbook ch. 3, Ex. 13.1, p. 159: locally compact, so CR;
    normality not stated).
  - I expect a CH construction exists (Ostaszewski-style recursions can kill normality as easily as
    keep it), but I have no reference. **Proposed new open problem, origin `here`**, until the
    literature is searched.
  - Consequence: the study cannot state a conditional completeness theorem under 𝔱 = ℵ₁ or CH, as
    S3 did, unless this is settled.
- Problem bookkeeping:
  - `nyikos-problem-1` gets the study in `studies`, and the combination [first-countable,
    separable, countably-compact, regular, ~compact]. Its current combinations name T2 and WLC, and
    WLC is not a column here. One combination with `regular`, not `t2`, covers all 4 open rows and
    none of the left-ray rows.
  - Whether the page should say why the regular, non-Hausdorff rows count as the same problem (the
    T₀-quotient remark, perhaps a small Lean lemma) is **decision D4**.

### 3.2 Separable, first countable, normal, not Lindelöf: ZFC (§2.3)

The earlier research (separation note §4.4, family SN) is superseded.

- **Hausdorff version:** Y ⊕ ℕ [own].
- **Non-Hausdorff, non-regular version:** left ray ⊕ ℕ.
- **Regular, non-normal versions:** the rational sequence topology [repo].
- A literature cross-check: π-Base's "Rudin's nonmetrizable manifold" (S000197; M. E. Rudin, Topology
  Appl. 35 (1990)) is separable, FC, normal, non-Lindelöf. I did not check whether it is ZFC, and a
  manifold is far harder in Lean.

### 3.3 Non-Hausdorff variants

The unbundled definitions allow them, and checking them found the left ray.

- Within this study, every non-T2 row is an AND of a T2 row with the indiscrete pair, Sierpiński,
  the cofinite ℕ or the left ray. The only non-T2 *base* row not already in the library was the
  left ray's.
- The ¬T2, ¬regular, ¬normal Nyikos variant is `omega-one-open-extension`'s row (existing).
- With T₁ added (variant `plus-T1`), one row needs a T₁ non-Hausdorff, FC, separable, cc,
  non-compact, non-normal space. It probably has an easy ZFC example (e.g. FR with each index
  doubled, with cofinite-type separation), but I did not construct it.

### 3.4 First countable, countably compact, regular, not normal (non-separable): ZFC, literature

See §2.4 for Vaughan's space. It is known in ZFC, so the owner's rule applies: attempt it seriously.

- I have no own construction. Natural attempts all give normal spaces: ω₁ × K for compact first
  countable K, closed subspaces of ω₁², and subspaces of ordinals, which are GO-spaces and hence CN.
- Under 𝔱 = ℵ₁, FR × ω₁ is first countable and countably compact, but I could not see a failure of
  normality.
- **Risk:** this single base row may hold the study back. It would sit as an `expected` row until
  Vaughan's space is in Lean.
- Fallback if the construction proves too hard: record the row as a problem with origin
  `literature`. A combination known in ZFC is not "open", though, and the site's rule (`--strict`)
  would reject an unformalised row. **Decision D3.**

### 3.5 New unknown grid cells

All three are tied to FR's complete normality, and all are false when 𝔠 < 2^ℵ₁ (for Y) or
𝔠 < 2^𝔱 (for FR and FR⁺).

- Y and CN.
- FR⁺ and CN.
- Y ⊕ ℕ and CN, the same question as Y (the sum transfer).

Extend the existing problem `franklin-rajagopalan-complete-normality` to list them, or open a sibling
for Y (2^ℵ₁ vs 𝔠 rather than 2^𝔱 vs 𝔠). Independent cells: Y's cc and sc (cases under
`tower-number-aleph-one`, both Lean-feasible).

### 3.6 Axioms

Nothing new. `tower-number-aleph-one` (existing) is used by Y's independent values and as the
problem's conditional axiom; CH is used through the existing CH ⇒ 𝔱 = ℵ₁. No ◇, MA, PFA or SH is
needed, because perfect normality is excluded (§4).

## 4. Variants

From `variants.csv`.

- "unwitn." = base rows with no space I can name.
- "new spaces" = the new base-library spaces needed, with tier: E easy, M medium, H hard,
  R literature.
- Every variant without perfect normality agrees with π-Base exactly, once ★ is added.

| variant | n | consistent | clauses | open (Nyikos) | base rows | unwitn. | ZFC-witnessed by existing / with new | new spaces | other delicate |
|---|---|---|---|---|---|---|---|---|---|
| **no-CR + sc (recommended)** | 11 | **122** | 19 | 4 | 19 | 0 | 100 / 118 | E, M, M, H, R | Vaughan row (§3.4) |
| no-CR | 10 | 100 | 17 | 4 | 18 | 0 | 84 / 96 | same | same |
| main (brief's eleven) | 11 | 116 | 19 | 6 | 21 | 1 | 86 / 108 | E, M, M, H, R + 3 Jones (H) | CR status of Vaughan's space; 3 corkscrews |
| main + sc | 12 | 142 | 21 | 6 | 22 | 1 | 102 / 134 | as main | as main |
| main + T₁ | 12 | 134 | 21 | 6 | 22 | 2 | 103 / 125 | as main | + a T₁ non-T2 Nyikos-like row (§3.3) |
| main + WLC | 12 | 185 | 21 | 10 | 25 | 3 | 138 / 165 | as main | + non-WLC normal separable cc rows (probably easy, not done) |
| no-CR + WLC | 11 | 169 | 18 | 8 | 22 | 3 | 136 / 155 | E, M, M, H, R | as above |
| no-CR + PN | 11 | 124 (π-Base 126) | 21 | 6 | 20 | 4 | 90 / 102 | | Ostaszewski/Weiss (◇ vs 𝔭 > ℵ₁), compact L-spaces (¬SH vs MA_ℵ₁), compact separable FC normal ¬PN (unknown to me), separable FC PN non-Lindelöf |
| main + PN | 12 | 140 (π-Base 142) | 23 | 8 | 23 | 5 | 92 / 114 | | as above |

Notes:

- **Perfect normality is the expensive one**, as the separation note found. The two rows π-Base
  allows and content forbids are content's existing `countably-compact-perfectly-normal-implies-first-countable`
  (no T₁; a pinned difference, already known).
  - Ostaszewski's space is ◇-only [ref: Enc d-6, p. 175; Handbook ch. 7, p. 312].
  - The compact L-space needs a Suslin line [ref: Handbook ch. 7, p. 309].
  - That would bring in ◇, SH and MA_ℵ₁ as new axioms, and the Ostaszewski and Suslin constructions.
    Not a highlights-study cost.
- **WLC** brings rows needing a normal, separable, cc, non-WLC Hausdorff space and its non-T2
  analogues. Probably cheap (e.g. FR × ℚ-like products fail cc, so something else is needed). I did
  not settle them, so they count as unwitnessed here.
- **Weighing CR against sc.** Swapping CR for sc keeps the size (11 properties) and adds two
  classical theorems: FC ∧ cc ⇒ sc, and metrizable ∧ sc ⇒ compact. It also gains βℕ as a showcase
  (compact, not sc), and it removes three hard corkscrews and one ambiguity.

## 5. Recommendation

**Properties (11):** Hausdorff, regular, normal, first countable, second countable, separable,
Lindelöf, compact, countably compact, sequentially compact, metrizable. All are existing main
properties with every existing grid cell settled. The slice's `properties` order is the row order
above.

**Name:** "Metrizability, normality and compactness" (id `metrizability-normality-compactness`, Lean
name `S5`, `in_progress: true` until done, after the separation study in `order`). The study page's
story: the classical theorems of §1.2, and which hypotheses each really needs. Pages that fit that
story:

- Urysohn metrization: drop regular (K-topology); drop Hausdorff (the indiscrete pair).
- "Normal separable does not give Lindelöf": Y.
- "Countably compact plus first countable gives regular": the FR point space shows why first
  countability is needed.
- Nyikos's problem.

**Basis:** the 19 clauses of §1.2. Chains to list in the slice record: #2, #7, #10, #13 (or add the
one-line theorems "metrizable ⇒ normal" and "compact ⇒ Lindelöf" to shorten #2 and #7; content
already has `compact-implies-sigma-compact` and `sigma-compact-implies-lindelof`). New theorem: ★.

**Base library (19):** the 14 existing spaces of §2.1, plus left ray, Y ⊕ ℕ, FR point,
FR × FR⁺, Vaughan's space. New supporting spaces: Y, FR⁺.

**Open combinations:**

- One problem, `nyikos-problem-1`, extended (combination [first-countable, separable,
  countably-compact, regular, ~compact]): 4 rows.
- One new problem, origin `here`: "Is there, consistently, a separable, first countable, countably
  compact regular space that is neither compact nor normal?" It refines the first. If it is answered
  positively under 𝔱 = ℵ₁ or CH, the study gets a conditional completeness theorem as S3 has.
- The new unknown CN cells (§3.5) join the FR complete-normality problem.

**Parcels** (Lean for new spaces and theorems can be written in parallel under
`lean/TopologyByExample/Wip/`):

| parcel | content | difficulty |
|---|---|---|
| A | slice record, chains, problem updates, new problem record, ★ as a theorem record | low |
| B | ★ in Lean | easy (60–100 lines) |
| C | left ray on ω₁ (`WithLowerSet`), all 19 values, π-Base cross-id | easy (150–250) |
| D | Y: open subspace, FC, normality (adapt FR's proof; **verify the [own] normality claim first**), ¬Lindelöf, ¬PN, cc/sc independent cases, CN unknown; then Y ⊕ ℕ by the sum operator | medium (300–500) |
| E | FR⁺ = OnePoint FR: sc and separability transfers or direct proofs, ¬FC, CN unknown | easy-medium (150–300) |
| F | FR with a point at infinity: T2½, ¬regular, sc, ¬FC, ¬WLC | medium (300–500) |
| G | product transfers for cc (cc × compact) and sc (sc × sc); the plank lemma (κ × (κ + 1) is not normal for a well order whose countable subsets are bounded); FR × FR⁺ non-normal | medium-hard (400–700); the plank lemma also gives the Tychonoff planks if wanted |
| H | Vaughan's space: obtain and read the paper, then formalise | unknown; probably hard |
| I | Lean slice S5 on `Slices/Open.lean` (open rows), library, `decide +kernel` over 2048 rows as S3 | low-medium |
| J | optional famous pages: Niemytzki plane, Tychonoff plank and deleted plank, ω₁ + 1 | medium each |

**Risks** (confidence in brackets):

- Y's normality [80%]. If it fails, the SN row reverts to delicate. The fallback is 𝔱 = ℵ₁ ∨
  (𝔭 > ℵ₁ ⇒ Q-sets) through 𝔭 = 𝔱, which is not formalisable now.
- FR + point's T2½ and FR × FR⁺'s non-normality and countable compactness [85%; standard patterns,
  own write-ups].
- Vaughan's space: ZFC [90%, two independent Handbook/Encyclopedia mentions]; Lean cost unknown. It
  can stall publication of one row.
- The Nyikos non-normal refinement might be known (positively, under CH) in the literature I did not
  search, e.g. Nyikos's 2007 survey. If so, the new problem becomes a conditional result.
- The book/π-Base disagreement on the Tychonoff corkscrew's countable compactness (§2.6) is only an
  observation; it is not checked against the page image.

**Decisions for the owner:**

- **D1. Property set.** Recommended: the eleven above (CR swapped for sequentially compact).
  Alternative: the brief's eleven, at the cost of three corkscrew constructions (hard) and an
  ambiguity about Vaughan's space. Adding perfect normality is not recommended (◇/SH/MA families).
- **D2. Base spaces vs famous pages.** The base library is mostly FR-derived ad hoc spaces, because
  no famous space has those rows. Optionally add the Niemytzki plane and the Tychonoff planks as
  non-base pages (parcel J). Recommended: the planks, since parcel G proves their key lemma anyway.
- **D3. Vaughan's row.** Obtain the paper (AMS blocks automated access) and attempt it (recommended),
  or ship the study with that one row `expected` until it lands.
- **D4. Nyikos problem bookkeeping.** Widen `nyikos-problem-1` to a regular (not Hausdorff)
  combination for this study, and record the new non-normal refinement as an origin-`here` problem.
- **D5. ★ and π-Base.** Adding ★ makes content agree with π-Base. No upstream action is needed.
- **D6. Y's complete normality.** An `unknown` cell tied to the FR problem (recommended), or a
  sibling problem.

## Sources

- Repository: `content/` (theorems, spaces, problems, slices), `lean/TopologyByExample/Spaces/FranklinRajagopalan.lean`
  (docstring: normality proof, independence of first countability), `notes/separation-study/research.md`,
  `notes/merged-study/plan.md`, the π-Base snapshot (S000040, S000088, S000090, S000092, S000109,
  S000180, S000197, S000217, S000218; T000028, T000146), the book layer (#47, #82, #86, #87, #90–#94).
- Mathlib at the pin: `Topology/Order/UpperLowerSetTopology.lean` (`WithLowerSet`),
  `Topology/Compactness/CountablyCompact.lean` (no regularity result).
- Handbook of Set-Theoretic Topology: ch. 1 (Hodel) p. 36; ch. 3 (van Douwen) Ex. 13.1 p. 159;
  ch. 12 (Vaughan) pp. 571, 575; ch. 17 (Rudin) pp. 777, 779 (bibliography). Printed pages; ch. 12's
  p. 571 was checked against the page image.
- Encyclopedia of General Topology, d-6 (Vaughan), p. 175.
- Not read: Vaughan, PAMS 75 (1979) 339–342; van Douwen, Topology Proc. 1 (1976) 239–242; Rudin,
  Topology Appl. 35 (1990); Nyikos 2007.
