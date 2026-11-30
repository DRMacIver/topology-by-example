# Separation-axiom study: research note

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the separation study is published (`content/slices/separation.md`); every parcel is integrated, and `Wip/` files named here have moved to their final modules. Where it differs from the repository, the repository is right.

Research note prepared by an AI agent (Claude) for planning the next study, dated 2026-11-29. It is
a working document, not reader-facing content. It was written while other agents were editing
`content/`, `src/` and `lean/`; nothing there was changed and `lake build` was not run.

Source tags: **[ML]** Mathlib at the pin (`lean/.lake/packages/mathlib`, commit d747d52), checked by
reading the source; **[πB]** the π-Base snapshot in `data/sources/pi-base/`; **[SS]** the book layer
(`data/sources/steen-seebach-2e/`); **[ref]** a cited work (Handbook pages are printed pages; the PDF
page is printed − chapter offset); **[own]** the agent's own argument, unverified until formalised;
**[mem]** from memory only, not checked against any source here.

Data files beside this note (regenerate with `uv run python notes/separation-study/analyse.py`):

- `standalone-rows.csv`: the 19 consistent combinations of the study, base rows marked.
- `grid.csv`: the 23 spaces × the 8 new properties: value, how it would be established, difficulty.
- `merged-base-rows.csv`: the 24 base rows of the merged (19-property) theory and whether our ZFC
  library covers them.
- `merged-unwitnessed.csv`: the 166 merged combinations with no witness in the library, each with the
  set-theoretic family it belongs to.
- `analyse.py`: the script (it calls the package's enumerator and applies one correction, §4.1).

Row orders:

- **Study order** (9): T₀ T₁ T₂ T₂½ reg CR nor CN PN, i.e. T0, T1, Hausdorff, Urysohn, regular,
  completely regular, normal, completely normal, perfectly normal
  (`--properties P1,P2,P3,P4,P11,P12,P13,P14,P15`).
- **Merged order** (19): the merged study's eleven (FC SC sep Lin met T2 cpt σc cc sc WLC) followed by
  T0 T1 T2½ reg CR nor CN PN (T2 is shared).

## Summary

1. **All nine properties exist in Mathlib, unbundled, exactly as wanted.** They are vacuously true of
   the empty space. Mathlib proves every implication of the study as an instance. Only Hausdorff has a
   sum instance; the other eight need short sum lemmas.
2. **Standalone: 19 consistent combinations, 10 minimal implications, 10 base rows.** All ZFC, no
   set theory. Six base spaces already exist (one-point, Sierpiński, K-topology, rational sequence
   topology, its one-point compactification, ω₁). Four are new and small: the cofinite topology on
   ℕ, the two-point indiscrete space, a countable Hausdorff non-Urysohn space, and Mysior's regular
   non-completely-regular space. Only Mysior's is real work (medium).
3. **The basis is Mathlib's.** With R₀ (`R0Space`) as a secondary property, every implication is a
   single Mathlib instance or a chain of instances. The only theorem that is not plain
   bookkeeping is Urysohn's lemma (normal ∧ R₀ ⇒ completely regular), and Mathlib has it.
4. **Grid cost: 23 spaces × 8 properties = 184 cells.** About 130 follow from theorems. About 40
   are direct but easy. A handful are medium: perfect normality of the Sorgenfrey line and of the
   double arrow, βℕ not completely normal, normality of the Franklin–Rajagopalan space (FR), and FR
   not perfectly normal. Three cells are hard or unknown:
   - ω₁^ℕ normal: true by the literature, hard in Lean;
   - FR completely normal: **unknown** (false when 2^𝔱 > 𝔠);
   - FR^ℕ normal (and so FR^ℕ + compactification normal): **unknown**.
5. **Merged with the eleven properties: not tractable now.**
   - π-Base's projection gives 600 combinations. π-Base lacks one easy ZFC theorem, "countably
     compact ∧ perfectly normal ⇒ first countable" (it needs T₁). With it there are **596**, with 35
     minimal implications and 24 base rows.
   - Our library of ZFC spaces (33 spaces) covers 430 of them. The other 166 contain at least five
     independent or open families: Nyikos's problem refined by separation axioms; Ostaszewski/Weiss
     (perfectly normal countably compact non-compact spaces); compact and first countable L-spaces;
     hereditarily normal countably compact spaces that are not sequentially compact (Fedorchuk vs
     PFA); separable first countable normal non-Lindelöf spaces (𝔱 = ω₁ vs Q-sets). A further 72 are
     plain library gaps, where we have no witness but know no obstruction.
   - **Recommendation: publish the standalone study first. Merge later, if at all, with the
     separation properties only up to completely regular (or normal).** Up to completely regular,
     the only delicate family is Nyikos's, already in the merged study.

## 1. Definitions and conventions

### 1.1 Mathlib at the pin [ML]

| property | class (module) | statement | empty space | without T₀/T₁ |
|---|---|---|---|---|
| T₀ | `T0Space` (`Separation/Basic.lean:74`) | inseparable points are equal | true | – |
| T₁ | `T1Space` (`Basic.lean:363`) | singletons are closed | true | – |
| Hausdorff | `T2Space` (`Separation/Hausdorff.lean:83`) | distinct points have disjoint open nbhds | true | – |
| Urysohn (T₂½) | `T25Space` (`Separation/Regular.lean:407`) | for x ≠ y, the filters of closed nbhds `(𝓝 x).lift' closure`, `(𝓝 y).lift' closure` are disjoint | true | implies T₂ (instance `T25Space.t2Space`) |
| regular | `RegularSpace` (`Regular.lean:79`) | closed s, a ∉ s ⇒ `Disjoint (𝓝ˢ s) (𝓝 a)` | true | no T₀; indiscrete spaces are regular |
| completely regular | `CompletelyRegularSpace` (`Separation/CompletelyRegular.lean:69`) | x ∉ closed K ⇒ ∃ continuous f : X → [0,1], f x = 0, f = 1 on K | true | no T₀ |
| normal | `NormalSpace` (`Regular.lean:512`) | disjoint closed sets have `SeparatedNhds` | true | no T₁; Sierpiński space is normal |
| completely normal | `CompletelyNormalSpace` (`Regular.lean:666`) | `Disjoint (closure s) t → Disjoint s (closure t) → Disjoint (𝓝ˢ s) (𝓝ˢ t)` | true | no T₁. Equivalent to "every subspace is normal" (`completelyNormalSpace_iff_forall_normalSpace`, `Regular.lean:732`) and to "every open subspace is normal" (`:702`) |
| perfectly normal | `PerfectlyNormalSpace` (`Separation/GDelta.lean:65`) | `extends NormalSpace`, and every closed set is a G_δ | true (`∅` is G_δ) | no T₁; but it implies R₀ (instance, `GDelta.lean:110`) |

The bundled classes: `T3Space` = T₀ + regular, `T35Space` = T₀ + completely regular, `T4Space` = T₁ +
normal, `T5Space` = T₁ + completely normal, `T6Space` = **T₀** + perfectly normal. Note the asymmetry:
T₄ and T₅ add T₁, but T₃, T₃½ and T₆ add T₀. This is harmless because regular + T₀ ⇒ T₁ and perfectly
normal + T₀ ⇒ T₁, whereas normal + T₀ does not give T₁ (Sierpiński). Every bundled class is used only in
Mathlib's instance chains. We use the unbundled ones throughout, as the owner prefers.

Further Mathlib facts the study uses (all instances unless named):

- T₁ ⇒ T₀; T₂ ⇒ T₁; T₂½ ⇒ T₂; T₀ ∧ regular ⇒ T₃ ⇒ T₂½ (`instT3Space`, `T3Space.t25Space`).
- Completely regular ⇒ regular. Completely normal ⇒ normal. Perfectly normal ⇒ completely normal.
- Normal ∧ R₀ ⇒ completely regular (`NormalSpace.instCompletelyRegularSpace`,
  `CompletelyRegular.lean:94`): Urysohn's lemma.
- T₁ ⇒ R₀; regular ⇒ R₁ ⇒ R₀; perfectly normal ⇒ R₀; T₂ ⇒ R₁; R₁ ∧ WLC ⇒ regular.
- Regular ∧ Lindelöf ⇒ normal; regular ∧ second countable ⇒ normal and completely normal; compact ∧
  R₁ ⇒ normal (`Regular.lean:606–620, 742`).
- Pseudometrizable ⇒ perfectly normal (`Topology/GDelta/MetrizableSpace.lean:36`); metrizable ⇒ T₆.
- Order topology ⇒ completely normal (`OrderTopology.completelyNormalSpace`, `Topology/Order/T5.lean:96`).
  This immediately covers ω₁, the lexicographic square and the double arrow.
- `CompletelyNormalSpace Prop` (Sierpiński, `Separation/LinearUpperLowerSetTopology.lean:40`).
- Zero-dimensional ⇒ completely regular; completely regular ∧ countable ⇒ zero-dimensional.
- Products: regular, completely regular, R₀ (and T₀–T₂, T₃, T₃½) pass to arbitrary products; T₂½
  passes to subspaces. Normality has `IsClosedEmbedding.normalSpace`; completely normal and perfectly
  normal have `IsInducing.completelyNormalSpace` / `.perfectlyNormalSpace` (hereditary).
- The Jones lemma: `IsClosed.not_normal_of_continuum_le_mk` (`Separation/NotNormal.lean:76`): a
  separable space with a closed discrete set of size ≥ 𝔠 is not normal. The project already uses it
  for the rational sequence topology.
- `OnePoint X` is normal when X is WLC and R₁ (`OnePoint/Basic.lean:526`).
- Not in Mathlib: sum instances for anything but T₂ (`Hausdorff.lean:385`, `Sigma.t2Space`); a
  functionally-Hausdorff class; semiregularity.

### 1.2 The book and π-Base

The repository's crosswalks already record all of this (`data/crosswalks/steen-seebach--pi-base/properties.yaml`
and `steen-seebach--mathlib/properties.yaml`). I checked them against the sources and agree.

| our property | Mathlib | book id (name as printed) | π-Base |
|---|---|---|---|
| T₀ | `T0Space` | `t0` (T₀) | P1 |
| T₁ | `T1Space` | `t1` (T₁) | P2 |
| Hausdorff | `T2Space` | `t2` (T₂) | P3 |
| Urysohn | `T25Space` | `t2-half` (T₂½, "completely Hausdorff") | P4 "T₂½" |
| regular | `RegularSpace` | `t3` (T₃); the book's "regular" is T₀ + T₃ | P11 "Regular"; P5 "T₃" = P11 + T₀ |
| completely regular | `CompletelyRegularSpace` | `t3-half` (T₃½); book "completely regular"/"Tychonoff" = T₀ + T₃½ | P12; P6 "T₃½" |
| normal | `NormalSpace` | `t4` (T₄); book "normal" = T₁ + T₄ | P13; P7 "T₄" |
| completely normal | `CompletelyNormalSpace` | `t5` (T₅, separated sets); book "completely normal" = T₁ + T₅ | P14 (defined as hereditarily normal; equivalent); P8 "T₅" |
| perfectly normal | `PerfectlyNormalSpace` | `perfectly-t4` (perfectly T₄; **not a chart column**); book "perfectly normal" = T₁ + perfectly T₄ | P15 (defined by functions; equivalent by Vedenisov, Mathlib `perfectlyNormalSpace_iff_forall_isClosed_preimage_zero`); P67 "T₆" |

**Name traps.** These go in `Conventions` and the crosswalk, never in the definitions.

- **"Urysohn".** Mathlib's docstring and π-Base P4's alias use "Urysohn" for T₂½. The book's "Urysohn"
  (p. 16) is *functionally* Hausdorff, which is strictly stronger (π-Base P9). The book calls T₂½
  "completely Hausdorff", but modern usage, and π-Base P9's alias, give that name to functional
  separation. π-Base lists both "Urysohn" and "Completely Hausdorff" as aliases of both P4 and P9.
  **Proposal:** display name "Urysohn" with the symbol T₂½ (Willard 14F, Mathlib), and a conventions
  note that the book calls this "completely Hausdorff" and uses "Urysohn" for functional separation.
- **T₃/regular, T₄/normal.** The book's subscripted axioms are the bare properties and its words add
  T₀/T₁. π-Base and Mathlib use the bare words, and their subscripted names add T₀/T₁. These are
  exact inversions; the crosswalk warns of each.
- **Perfectly normal.** The book's perfectly normal column is T₁ + perfectly T₄. Our property is the
  bare one, which corresponds to the uncharted book id `perfectly-t4`. So the book gives no direct
  values for our perfectly-normal cells. If the content tooling compares cross-ids only by plain ids,
  the book's `perfectly-normal` column is not compared (the tests would show no difference, which is
  fine).
- **Completely normal.** Use the name "completely normal" with alias "hereditarily normal". The
  book's Part III introduces the alias, and Mathlib proves the equivalence. Mathlib's own definition
  (separated sets) is the one to show; the equivalence goes in `definition_note` with the Mathlib
  theorem names.

**Known source issue in this territory.** The book's chart marks the Arens square (#80) T₂½. π-Base
says it is not, and the pinned book/π-Base disagreement lists this (`disagreements.yaml`, also
reported by the enumerator). The book's own Example 80 discussion is the source of the error.
**Avoid the Arens square** as the T₂-not-T₂½ witness (§2.4).

### 1.3 Candidates for changing the property set

- **R₀, R₁** (`R0Space`, `R1Space`): make R₀ a **secondary** property; it is what the basis chains
  pass through (§2.2). R₁ is useful for "T₂ ∧ WLC ⇒ regular" (already a content theorem) but need not
  be a record. Neither should be main. As main properties they would add rows that are only
  Kolmogorov-quotient bookkeeping (each is "the T₀ quotient is T₁/T₂").
- **Functionally Hausdorff** (book "Urysohn", π-Base P9): reject for a first pass. Mathlib has no class
  (`absent-expressible`). It would add one base row and need a witness that is T₂½ but not
  functionally Hausdorff (the book's #80 discussion is unreliable here; π-Base S000080 is a corrected
  example). Candidate for a later extension.
- **Semiregular**: reject. Mathlib has no definition, and it is not linearly ordered with the others.
- **Dropping something.** Within the standalone study nothing is costly. The grid cost is concentrated
  in **completely normal** (FR and its power, βℕ, ω₁^ℕ) and in **normal** (ω₁^ℕ, FR^ℕ). The merge
  cost is concentrated in completely normal and perfectly normal (§4). If the owner wants the grid
  fully settled before publishing, the cheapest cut is to keep all nine and accept explicit
  `unknown` cells for FR (completely normal) and FR^ℕ (normal).

## 2. The study on its own

### 2.1 Counts

The enumerator (`--properties P1,P2,P3,P4,P11,P12,P13,P14,P15`) gives **19 of 512** combinations,
10 irredundant clauses (7 of size 2, 3 of size 3), a Horn theory, and **10 base rows**. Every
consistent row is the AND of the base rows above it (checked by the tool and by `analyse.py`).
π-Base witnesses 14 rows. The 5 it lists as "open" are non-T₀ rows: for example
`000010000` = regular, nothing else. Each is a sum of base spaces, e.g. Mysior's space + the
indiscrete pair. So there is **no set theory and nothing open**.

### 2.2 The basis

All of these are Mathlib instances, so the Lean cost of the theory is close to zero.

| # | impossible combination | basic fact | Mathlib |
|---|---|---|---|
| 1 | T₁, ¬T₀ | T₁ ⇒ T₀ | `T1Space.t0Space` |
| 2 | T₂, ¬T₁ | T₂ ⇒ T₁ | `T2Space.t1Space` |
| 3 | T₂½, ¬T₂ | T₂½ ⇒ T₂ | `T25Space.t2Space` |
| 4 | CR, ¬reg | CR ⇒ regular | `CompletelyRegularSpace.instRegularSpace` |
| 5 | CN, ¬nor | CN ⇒ normal | `CompletelyNormalSpace.toNormalSpace` |
| 6 | PN, ¬CN | PN ⇒ CN | `PerfectlyNormalSpace.toCompletelyNormalSpace` |
| 7 | T₀, reg, ¬T₂½ | T₀ ∧ regular ⇒ T₂½ | `instT3Space` then `T3Space.t25Space` |
| 8 | reg, nor, ¬CR | **chain** regular ⇒ R₀; normal ∧ R₀ ⇒ CR | regular ⇒ R₁ ⇒ R₀; `NormalSpace.instCompletelyRegularSpace` |
| 9 | T₁, nor, ¬reg | **chain** T₁ ⇒ R₀; normal ∧ R₀ ⇒ CR; CR ⇒ regular | instances |
| 10 | PN, ¬CR | **chain** PN ⇒ R₀; PN ⇒ CN ⇒ normal; normal ∧ R₀ ⇒ CR | instances (`GDelta.lean:110`) |

The theorems to record are then: 1–7 as plain implications, and the four facts behind 8–10 (T₁ ⇒ R₀,
regular ⇒ R₀, PN ⇒ R₀, normal ∧ R₀ ⇒ CR), with R₀ a secondary property. π-Base's projection has the
same 19 rows, and its clauses are equivalent (its P15 ⇒ P12 runs through T000036/37/156/256/289, the
same route), so `pibase_crosscheck` should report no difference.

Alternative, if the owner prefers no new secondary property: state 8–10 directly as three theorems
over main properties. Each is a two-line Lean term through the same instances.

### 2.3 Sum-conjunctivity

Every one of the nine is conjunctive under binary disjoint sums: P(X ⊕ Y) ⇔ P(X) ∧ P(Y) **[own,
standard]**. The enumerator's heuristic agrees.

- **⇒ (P passes to summands).** Each summand is a clopen, closed-embedded subspace. T₀, T₁, T₂, T₂½,
  regular, CR, CN and PN are hereditary in Mathlib; normal passes to closed subspaces
  (`IsClosedEmbedding.normalSpace`).
- **⇐.** Use `nhds_inl`/`nhds_inr` and `isClosed_sum_iff`. A closed set is a pair of closed sets, a
  separated pair splits into separated pairs, and a G_δ splits into G_δs.
- The empty summand is harmless: every property holds of ∅.
- **Lean: low.** About 150–250 lines in `Operators/Sum.lean`, following the existing
  `t2Space_sum_iff`. Mathlib has only the T₂ instance.

### 2.4 Base rows and witnesses (study order T₀ T₁ T₂ T₂½ reg CR nor CN PN)

| base row | meaning | witness | status | how its values are established |
|---|---|---|---|---|
| `111111111` | top | `one-point-space` | existing | metrizable |
| `111111110` | CN, not PN | `omega-one` (alt. `lexicographic-square`) | existing | CN: order topology instance. ¬PN: the limit ordinals are closed, and any open set containing them contains a tail (a closed unbounded set of successors would contain a limit), so they are not G_δ. **Easy-medium [own].** For the square: ¬PN from the new theorem "Lindelöf ∧ PN ⇒ ccc" plus its existing ¬ccc. **Easy** |
| `111111100` | normal, not CN | `rational-sequence-compactification` (alt. βℕ) | existing | normal: compact T₂. ¬CN: CN is hereditary and the rational sequence topology (existing `not_normalSpace`) embeds. **Easy.** βℕ needs a Jones-type argument (medium; §3) |
| `111111000` | CR, not normal | `rational-sequence-topology` (alt. `sorgenfrey-plane`) | existing | CR from T₂ ∧ WLC (new chain theorem regular ∧ WLC ⇒ CR, via Mathlib's `exists_continuous_zero_one_of_isCompact`; **easy**). ¬normal is existing Lean. Sorgenfrey plane: CR by the product instance, ¬normal existing |
| `111110000` | regular, not CR | **`mysior-space`** (new) | new | below |
| `111100000` | T₂½, not regular | `k-topology` | existing | ¬regular existing. T₂½: a topology finer than a T₂½ one is T₂½ (closures shrink). **Easy** |
| `111000000` | T₂, not T₂½ | **`non-urysohn-countable-space`** (new; alt. Arens square #80) | new | below |
| `110000000` | T₁, not T₂ | **`cofinite-naturals`** (new; Mathlib `CofiniteTopology ℕ`; book #18, π-Base S000015) | new | T₁ and ¬T₂ in Mathlib or one-liners. **Trivial** |
| `100000110` | T₀ only, normal, CN | `sierpinski-space` | existing | T₀ and CN: instances on `Prop`. ¬T₁ trivial. ¬PN follows (T₀ ∧ PN ⇒ T₁ through R₀) |
| `000011111` | not T₀; regular to PN | **`indiscrete-pair`** (new; `Bool` with ⊤ topology; book #4, π-Base S000004) | new | everything vacuous or trivial. **Trivial** |

Every other row is the AND of the base rows above it, so its witness is the sum of those base
spaces. For example, `000010000` (regular only) is Mysior's space ⊕ the indiscrete pair, and
`000000000` is the sum of all nine non-top base spaces. `standalone-rows.csv` lists the rows.

**Mysior's space** **[mem: A. Mysior, "A regular space which is not completely regular", Proc. AMS
81 (1981) 652–653; the construction below is from memory and was checked here only by the
argument]**.

- Points: Y = ℝ × [0, ∞) plus one extra point a.
- Points with positive second coordinate are isolated.
- For x ∈ ℝ, let U_x = {(x, t) : 0 ≤ t < 2} ∪ {(x + t, t) : 0 ≤ t < 2} (a vertical and a diagonal
  segment). The basic neighbourhoods of (x, 0) are U_x minus finite sets not containing (x, 0).
- The basic neighbourhoods of a are {a} ∪ {(x, t) : x > n}.
- **Regular.** The U_x are clopen and compact. At a, the closure of the n + 2 neighbourhood lies in
  the n neighbourhood, because each U_x reaches at most 2 to the right.
- **Not CR.** Let f be continuous with f = 0 on the closed set {(x, 0) : x ≤ 1}. Suppose f(x, 0) = 0
  for infinitely many x ∈ (n, n + 1]. Then f(y, 0) = 0 for all but countably many y ∈ (n + 1, n + 2].
  The reason: for a countably infinite set K of such x, the points (y, y − k), k ∈ K, lie on U_y and on
  the diagonals U_k. They avoid the countably many exceptional points of the U_k for all but
  countably many y. Inducting on n gives f(a) = 0 **[own reconstruction]**.
- *2026-11-30: checked against the paper* (`references/S0002-9939-1981-0601748-4.pdf`, p. 652).
  The construction above is exactly the paper's: same closed half-plane plus one point, same two
  segments (vertical, and slope 1 to the right, height 2, closed at the base, open at the top),
  "all but finitely many", and neighbourhoods of a given by x > n for n = 1, 2, .... The regularity
  and non-CR arguments are the paper's in substance (the paper uses closed unit intervals
  [n − 1, n] and the zero set of f; the formalisation uses open intervals and any closed set C).
  Bibliographic details confirmed.
- Its row on the eleven: ¬FC (cofinite filters on an uncountable segment), ¬sep, ¬Lin (the axis is
  closed discrete), T₂, ¬cpt, ¬σc, ¬cc, ¬sc, and ¬WLC at a. That is `00000100000`.
- Lean: a type `ℝ × ℝ≥0 ⊕ Unit` (or `Option`) with `TopologicalSpace.mkOfNhds`. Regularity is case
  work; non-CR is a countability induction over intervals. **Medium**, perhaps 400–600 lines. Simpler
  than every corkscrew. The book's #90 Tychonoff corkscrew (π-Base S000088, built by the "Jones
  machine" from the deleted Tychonoff plank) is the cited alternative; it is **hard** in Lean
  (quotient of ℤ × the plank plus two points, and the plank's non-normality).

**A countable Hausdorff non-Urysohn space** **[own; folklore pattern]**.

- Points: a, b, c_n (n ∈ ℕ), and isolated points x_{n,m}, y_{n,m}.
- Basic neighbourhoods: a: {a} ∪ {x_{n,m} : n ≥ N}; b: {b} ∪ {y_{n,m} : n ≥ N}; c_n:
  {c_n} ∪ {x_{n,m}, y_{n,m} : m ≥ M}.
- **Hausdorff:** by the choice of N and M.
- **Not T₂½:** every closed neighbourhood of a contains c_n for large n, and so does every closed
  neighbourhood of b.
- Countable with a countable base, so FC, SC, separable, Lindelöf and σ-compact. {c_n} is closed
  discrete and infinite, so ¬cc and ¬cpt. ¬WLC at a. Row on the eleven: `11110101000`, the same as
  the Arens square and the K-topology.
- **Easy-medium**: a countable type, a neighbourhood basis, and case analysis.
- The Arens square (book #80, π-Base S000072) has the same row. It is harder (rational points of the
  plane with special neighbourhoods), and its book chart value is wrong. A cross-id would also
  import a pinned book disagreement onto our page. Decision D4.

### 2.5 Witness rows on all twenty properties (merged order)

The four new spaces must also be settled on the eleven existing main properties, by the grid rule.

| space | FC SC sep Lin met T2 cpt σc cc sc WLC | T0 T1 T2½ reg CR nor CN PN | eleven-property cost |
|---|---|---|---|
| cofinite ℕ | `11110011111` | `11000000` | trivial (countable, compact) |
| indiscrete pair | `11110011111` | `00011111` | trivial (finite) |
| non-Urysohn countable | `11110101000` | `11000000` | easy (¬cc via the closed discrete {c_n}; ¬WLC at a) |
| Mysior | `00000100000` | `11110000` | easy-medium (¬FC at axis points; axis closed discrete) |

## 3. The grid cost (23 spaces × 8 new properties)

The full table is in `grid.csv`. Legend: `d` = derived from existing values by theorems of the study
(or of the merged theory, e.g. metrizable ⇒ PN, compact ∧ T₂ ⇒ normal, T₂ ∧ WLC ⇒ CR, the new
cc ∧ PN ⇒ FC); `existing` = already a Lean theorem in `lean/TopologyByExample/Spaces/`; `A` = needs
its own proof; `T` = from an operator transfer.

The rows, in study order T₀ T₁ T₂ T₂½ reg CR nor CN PN:

| space | row | non-derived cells |
|---|---|---|
| one-point, discrete ℝ, discrete ℕ, ℚ, ℕ^ℕ | `111111111` | none (metrizable) |
| Sierpiński | `100000110` | T₀, ¬T₁, CN (instances, trivial) |
| K-topology | `111100000` | T₂½ (easy); ¬regular existing |
| Sorgenfrey line | `111111111` | CN existing; **PN medium**: open sets are F_σ. Reuse the existing `countable-cover-by-half-open-intervals`, or prove the general "regular ∧ hereditarily Lindelöf ⇒ PN" |
| Sorgenfrey plane | `111111000` | CR (product instance); ¬normal existing |
| lexicographic square | `111111110` | CN (instance); ¬PN easy (Lindelöf ∧ PN ⇒ ccc; ¬ccc existing) |
| Arens–Fort | `111111111` | regular, normal existing; PN easy (countable T₁ ⇒ closed sets G_δ) |
| βℕ | `111111100` | **¬CN medium.** Prove "in a separable completely normal space every discrete subspace D has 2^|D| ≤ 𝔠". The proof: the open set X ∖ (cl D ∖ D) is separable, D is closed discrete in it, and Mathlib's Jones lemma applies. Then give a discrete subset of ℕ* of size 𝔠, from an almost disjoint family of size 𝔠 (branches of the binary tree) **[own]**. ¬PN follows from cc ∧ PN ⇒ FC and ¬FC |
| ω₁ | `111111110` | CN (instance); ¬PN easy-medium (club argument above) |
| ω₁^ℕ | `1111111` **1** `00` | regular, CR: product transfers. ¬CN medium: ω₁ × (ω+1) is a subspace, and its subspace (ω₁ × ω) ∪ (successors × {ω}) is not normal **[own]**. **Normal: HARD.** True by the literature: finite products of ordinals are normal **[mem: Kemoto–Ohta–Tamano, Topology Appl. 45 (1992)]**, and Zenor–Nagami says a countable product whose finite subproducts are normal is normal iff it is countably paracompact; countably compact spaces are **[ref: Przymusiński, Handbook ch. 18, Thm 6.1, p. 814]**. Formalising this is hard. Carry an explicit `unknown` until then |
| double arrow | `111111111` | CN (instance); **PN medium**. An open U differs from the preimage of the Euclidean interior of its projection by a countable set of one-sided points, so U is F_σ **[own; standard]** |
| rational sequence | `111111000` | none new (CR derived; ¬normal existing) |
| its compactification | `111111100` | ¬CN easy (hereditary + embedding) |
| open extensions (ω₁, ω₁^ℕ) | `100000000` | T₀ transfer (easy); ¬normal transfer (easy: every nonempty open set contains the new point, and the argument has two disjoint nonempty closed sets) |
| FR | `111111` **1 ? 0** | **Normal: medium [own]**: at most one of two disjoint closed sets meets the tower part unboundedly; the other lies in a compact clopen set B(−1, β) ∪ finite, which is normal. **CN: UNKNOWN.** The open subspace ω ∪ {successor tower points} is a Ψ-like space with a closed discrete set of size 𝔱, so by Jones FR is not CN whenever 2^𝔱 > 𝔠 (e.g. under CH or 𝔱 = 𝔠). It is consistent that 2^𝔱 = 𝔠 (Cohen model: 𝔱 = ω₁, 2^ω₁ = 2^ω) **[mem]**, and there I found no argument. **¬PN medium**: closed copy of the ordinal 𝔱 (regular uncountable), same club argument as ω₁ |
| FR^ℕ | `11111` **1 ? 0 0** | regular, CR: products. ¬CN medium: it contains 𝔱 × (ω + 1). **Normal: UNKNOWN.** By Zenor–Nagami it is equivalent to the normality of every finite power FR^n; not found in the literature |
| FR + compactification | `111111100` | sum transfers (normal needs FR normal) |
| FR^ℕ + compactification | `11111` **1 ? 0 0** | normal ⇔ FR^ℕ normal: **UNKNOWN** |

Hard or unsettled cells, explicitly:

1. ω₁^ℕ normal: true (literature), Lean hard.
2. FR completely normal: unknown in ZFC; false under 2^𝔱 > 𝔠. It may be independent.
3. FR^ℕ normal, and with it FR^ℕ + compactification normal: unknown.
4. Medium but certain: Sorgenfrey line PN, double arrow PN, βℕ ¬CN, FR normal, FR ¬PN, ω₁^ℕ ¬CN.

Cells 2 and 3 matter for the merged study too: under 𝔱 = ω₁, FR and FR^ℕ are its witnesses for
Nyikos's rows, so their normality refines those rows.

**Book and π-Base cross-check of the grid.** The rows above agree with π-Base on every space that
has a π-Base id: K-topology, lexicographic square, βℕ, ω₁, Sorgenfrey line and plane, Arens–Fort,
Sierpiński, irrationals (ℕ^ℕ), the double arrow and the rational sequence topology. They also agree
with the book's charts on #2, #3, #11, #26, #30, #31, #42, #48, #51, #64, #65, #84, #95 and #111,
reading the book's T₃/T₄/T₅ columns as our bare properties. ω₁^ℕ and the FR family have no source
values.

## 4. Merged with the eleven properties (19 properties)

### 4.1 Counts

| set | consistent rows | irredundant clauses | base rows |
|---|---|---|---|
| π-Base projection | 600 | 35 | 26 |
| with the missing theorem (below) | **596** | 35 | **24** |
| for comparison: eleven only (merged study) | 88 | 17 | 18 |
| merge without CN, PN (17 properties) | 392 | 29 | 20 |
| merge without normal, CN, PN (16) | 268 | 27 | 19 |

**A theorem π-Base lacks.** Countably compact ∧ perfectly normal ⇒ first countable, with **no T₁**.
π-Base has it only with T₃ and "points G_δ" (T000791 with T000502, which needs T₁). **[own] proof:**

- Let x be a point and F = cl{x}. F is closed, hence G_δ: F = ⋂ U_n.
- PN ⇒ regular, so there are open V_n ∋ x, decreasing, with cl V_n ⊆ U_n.
- PN ⇒ R₀, so every open W ∋ x contains F.
- The closed sets cl V_n ∖ W decrease and have empty intersection. By countable compactness one of
  them is empty, so V_n ⊆ W. Hence (V_n) is a countable base at x.

It removes 4 spurious rows: non-T₀, perfectly normal, separable, countably compact, not first
countable. Their Kolmogorov quotients would be T₆ countably compact non-FC spaces. In content,
adding it would make the study's projection differ from π-Base's. That needs a pinned entry in
`data/crosswalks/content--sources/differences.yaml`, a candidate upstream issue for the owner.

### 4.2 Implications

The 35 clauses are:

- **the 17 of the merged study.** "SC ∧ T₂ ∧ WLC ⇒ metrizable" is replaced by the finer
  "SC ∧ T₀ ∧ regular ⇒ metrizable".
- **the 10 of the standalone study.**
- **cross implications**, natural form and source:
  - metrizable ⇒ PN (Mathlib instance);
  - regular ∧ SC ⇒ PN (chain regular ∧ SC ⇒ pseudometrizable ⇒ PN; suggest *pseudometrizable* as a
    secondary property; Mathlib has the class and pseudometrizable ⇒ PN, the unbundled Urysohn
    metrization is a short SeparationQuotient argument);
  - regular ∧ Lindelöf ⇒ normal (Mathlib instance);
  - regular ∧ WLC ⇒ CR (Urysohn for compacta, Mathlib lemma; easy), and so T₂ ∧ WLC ⇒ CR as a chain;
  - WLC ∧ PN ⇒ FC (as above with a compact neighbourhood; π-Base T000517 has it with R₁; **medium**);
  - cc ∧ PN ⇒ FC (above; **easy-medium**);
  - FC ∧ T₂ ∧ cc ⇒ regular (proof in `notes/slice-2-compactness-research.md` §3; **easy-medium**).

All are ZFC and all are Lean-feasible.

### 4.3 Base rows and coverage

The 24 base rows are in `merged-base-rows.csv`. Our library covers 16 of them. The library is the 23
spaces, the 4 new spaces, the finite diamond poset, D² (double arrow squared), ω₁ + 1, the Tychonoff
plank, the deleted plank, ω₁ × (ω₁ + 1), and two [own] variants of FR described below.

The library covers **430 of the 596 rows** by sums. The 8 uncovered base rows are:

| base row (merged order) | meaning | status |
|---|---|---|
| `1001011111111111111` | compact, PN, not separable (so FC) | **independent** (L) |
| `1010010011111111111` | Nyikos row B, PN | **independent** (O) |
| `1010010011011111111` | Nyikos row A, PN | consistently empty (O: 𝔭 > ω₁). Existence under ◇ **not checked**: Ostaszewski's space is locally compact, so it gives row B, not A |
| `1010010011111111000` | Nyikos row B, CR, not normal | **open** (N); no example known to me under any axiom |
| `1010010011011110000` | Nyikos row A, regular, not CR | **open** (N); no example known to me |
| `1011011111111111110` | compact, separable, FC, CN, not PN | **unknown to me** (C5) |
| `0011011111111111110` | compact, separable, sc, CN, not PN, not FC | **unknown to me** (C5); candidate: one-point compactification of FR, if FR is CN |
| `0011011110111111110` | compact, separable, CN, not PN, not sc | **independent** (S) |
| (after removing these, new base rows appear; `merged-unwitnessed.csv` lists all 166 uncovered rows) | | |

Two new [own] ZFC witnesses close π-Base's other unwitnessed base rows. They are the separable,
sequentially compact Hausdorff spaces that are not regular (cc ∧ T₂ ∧ ¬regular forces ¬FC, ¬WLC, ¬Lin):

- **FR with one point at infinity on the integers** (`0010010011011100000`: T₂½, not regular).
  Add ∞ to FR with neighbourhoods {∞} ∪ (ω ∖ K), K compact. The tower part is closed and cannot be
  separated from ∞, so the space is not regular. It is T₂½ (use the compact clopen B(−1, α)),
  separable, sequentially compact, not FC (𝔱 has uncountable cofinality) and not WLC.
- **The same over two copies of ω glued along the tower** (`0010010011011000000`: T₂, not T₂½).
  The glued space is itself an FR space for the tower T_α × 2. Each of two points ∞₀, ∞₁ is attached
  to its own copy of ω, and both have closed neighbourhoods containing a tail of the tower.

These are the separable analogue of the book's altered long ray (#47, the only countably compact
non-regular space in the book's charts). They need FR (already built), so **medium** on top of it.

### 4.4 The delicate families

The 166 uncovered rows fall into these families (counts from `analyse.py`; a row can be in two):

- **N, Nyikos's problem** (first countable, separable, countably compact, not compact; 28 rows).
  Open in ZFC **[ref: Vaughan, Handbook ch. 12, after Ex. 2.11, p. 575]**; see the compactness
  research note §3 for the full history.
  - Separation refinements: under 𝔱 = ω₁, FR is normal **[own]**, so it realises B ∧ normal. Under
    CH it is also not CN (Jones), realising B ∧ normal ∧ ¬CN.
  - PFA: normal examples are compact **[as reported in the compactness note; not re-checked]**.
  - The regular-not-CR and CR-not-normal refinements have no example I know under any axiom. They
    would be new open problems for `content/problems/`.
- **O, Ostaszewski/Weiss**: perfectly normal, countably compact, not compact (8 rows).
  **Independent.**
  - ◇ gives Ostaszewski's space: countably compact, perfectly normal, locally compact, hereditarily
    separable, first countable, non-compact **[ref: Roitman, Handbook ch. 7 §5.3, p. 312;
    Vaughan, Encyclopedia d-6, p. 175]**.
  - 𝔭 > ω₁ (so MA + ¬CH) gives none (Weiss) **[ref: Encyclopedia d-6, p. 175; Roitman p. 312]**.
  - Consistent with CH that there are none (Eisworth) **[ref: Encyclopedia d-6, p. 176]**.
  - Axioms: ◇ (statable in Lean: a sequence A_α ⊆ α guessing every subset of ω₁ on a stationary
    set; needs clubs/stationary sets, not in Mathlib at the pin as far as I saw [unverified]); 𝔭 > ℵ₁
    (statable like the project's tower number in `Axioms/TowerNumber.lean`).
  - Lean: Ostaszewski's construction is a hard transfinite recursion. Weiss's theorem is medium-hard
    (MA for σ-centered posets).
- **L, L-spaces**: Lindelöf, PN, non-separable (12 rows; PN ∧ Lindelöf ⇒ hereditarily Lindelöf
  **[own]**). Three cases:
  - **Compact or locally compact: independent.** ¬SH gives the Dedekind completion of a Suslin line
    (compact, ccc, hereditarily Lindelöf, non-separable) **[ref: Roitman, Handbook ch. 7, p. 309]**.
    MA_ω₁ (the Handbook states MA + ¬CH) gives none: compact PN spaces are FC, and Szentmiklóssy
    rules out FC L-spaces **[ref: Roitman, Handbook ch. 7 §6.4, p. 316, remarks (2)–(3)]**. Axioms SH
    and MA_ω₁ are statable in Lean. The Suslin continuum is medium-hard. Szentmiklóssy's theorem is
    hard.
  - **First countable, not locally compact: independent.** CH gives van Douwen–Tall–Weiss's FC
    L-space **[ref: Roitman p. 309]**. MA + ¬CH gives none **[ref: Roitman p. 316 (2);
    Abraham–Todorcevic, Handbook ch. 8]**.
  - **Neither FC nor locally compact: ZFC** (Moore's L-space) **[mem: J. T. Moore, JAMS 19 (2006)]**.
    Infeasible in Lean for now. Sums of a ZFC-only witness with the conditional Suslin witness do not
    help.
- **S and C5, compact separable hereditarily normal, not PN** (and more generally CN ∧ cc ∧ ¬sc;
  30 rows).
  - **¬sc: independent.**
    - Existence: ◇ gives Fedorchuk's compact hereditarily separable, hereditarily normal space with
      no nontrivial convergent sequences **[mem; to check]**.
    - Non-existence: PFA implies every hereditarily normal countably compact Hausdorff space is
      sequentially compact **[ref: Encyclopedia d-6, p. 175, item (1)]**.
    - PFA's statement is formalisable but heavy, and its consistency needs a supercompact cardinal.
  - **sc but not PN, with or without FC: status unknown to me.** The Larson–Todorcevic work on
    Katětov's problem is the place to look **[ref: Encyclopedia d-2, p. 161 (PDF 154) for the
    pointer; not read]**.
- **SN, separable, first countable, normal, not Lindelöf** (20 rows).
  - Under 𝔱 = ω₁, FR (+ discrete ℕ for the ¬cc rows).
  - If a Q-set exists, the rational sequence topology on the Q-set: normal, locally compact,
    separable, FC, not metrizable **[ref: Tall, Handbook ch. 15, Example G, p. 710]**. Q-sets exist
    under MA_ω₁; none exist under 2^ω < 2^ω₁ **[ref: Tall, Thm 2.1, p. 692]**.
  - A ZFC example by cases looks possible: 𝔱 = ω₁, or 𝔭 = 𝔱 > ω₁ gives Q-sets of size ω₁. But it
    would rest on 𝔭 = 𝔱 (Malliaris–Shelah) **[mem]**. Treat as delicate.
- **72 rows with no family identified.** Library gaps: regular non-CR spaces that are FC, separable
  or countably compact; non-T₁ variants of the above.
  - Jones-machine constructions over ω₁ × (ω₁ + 1) plausibly give the countably compact ones in
    ZFC **[own, unchecked]**. Each is hard in Lean.
  - Some may turn out to be delicate.

### 4.5 Verdict on the merge

- The merged theory is fine: 35 ZFC clauses, all feasible in Lean.
- The library is not. Settling all 596 rows would need:
  - Suslin's hypothesis and MA_ω₁ (compact L-spaces), ◇ and 𝔭 > ω₁ (Ostaszewski), ◇ and PFA
    (Fedorchuk);
  - the Ostaszewski and Suslin constructions in Lean;
  - several open Nyikos refinements;
  - at least one family I could not settle (compact separable T₅ non-PN with sc).
- Restricting the separation half of the merge to **T₀, T₁, T₂½, regular, CR** (268 rows) leaves
  Nyikos's family (8 rows) as the only delicate one. 16 regular-non-CR library gaps remain, which need
  first countable or countably compact regular non-CR spaces (hard but ZFC-plausible).
- With **normal** added (392 rows), the SN family and B ∧ normal enter.

**Recommendation:** publish the standalone study now. Defer the merge, and if it is done, take the
separation properties only up to completely regular first.

## 5. Recommendation

**Property set.** T₀, T₁, Hausdorff, Urysohn (T₂½), regular (promoted from secondary), completely
regular, normal, completely normal, perfectly normal, all with Mathlib's unbundled classes as
`lean` expressions. Add R₀ as a secondary property. Proposed slice id `separation`, Lean name `S4`
(or the next free number), `in_progress` until done.

**Base spaces (10).**

- Existing: `one-point-space`, `omega-one` (or `lexicographic-square`),
  `rational-sequence-compactification`, `rational-sequence-topology`, `k-topology`, `sierpinski-space`.
- New: `cofinite-naturals` (trivial), `indiscrete-pair` (trivial), `non-urysohn-countable-space`
  (easy-medium), `mysior-space` (medium).

**Parcels** (rough order and difficulty):

| parcel | content | difficulty |
|---|---|---|
| A | property records (8 new main + R₀ secondary; regular becomes main), forms, cross-ids, conventions notes and `definition_note`s (CN via `completelyNormalSpace_iff_forall_normalSpace`, PN via the function form) | low |
| B | the 10 basis theorems + R₀ links: all Mathlib instances | low |
| C | sum lemmas for the 8 properties; transfers for products/powers (reg, CR, T₀–T₂½), subspaces (CN, PN hereditary), open extension (T₀; ¬normal), one-point compactification (T₁, normal) | low |
| D | new trivial spaces: cofinite ℕ, indiscrete pair (with their eleven-property rows) | trivial |
| E | countable non-Urysohn space | easy-medium |
| F | Mysior's space | medium |
| G | grid, easy cells: Sierpiński, K-topology T₂½, lexicographic square (CN, ¬PN; adds "Lindelöf ∧ PN ⇒ ccc"), ω₁ (CN, ¬PN), Arens–Fort PN, compactification ¬CN, open extensions, regular ∧ WLC ⇒ CR | low–easy |
| H | grid, medium cells: Sorgenfrey line PN, double arrow PN, βℕ ¬CN (Jones-type theorem for T₅ separable spaces), FR normal, FR ¬PN, ω₁^ℕ ¬CN | medium |
| I | grid, hard or unknown: ω₁^ℕ normal (literature; hard), FR CN (unknown), FR^ℕ normal (unknown) | hard / research. Ship with explicit `unknown` values |
| J | slice record, Lean slice instance (as S2), site check | low-medium |

**Decisions for the owner** (with recommendations):

- **D1. Property set.** Keep all nine, unbundled, with R₀ secondary (recommended). Alternative: drop
  completely normal and perfectly normal to keep the grid fully settled and the later merge simpler.
  That costs the two most interesting base rows (normal not CN, CN not PN).
- **D2. Names.** "Urysohn" with T₂½ as symbol, and a note on the book's "completely Hausdorff"
  (recommended). "Completely normal" with alias "hereditarily normal".
- **D3. Unknown grid cells.** Accept `value: unknown` files for FR (CN) and FR^ℕ (normal), plus FR^ℕ +
  compactification (normal) (recommended). Also accept one for ω₁^ℕ (normal) until its hard proof
  lands. Record FR's CN as an open problem in `content/problems/`.
- **D4. T₂-not-T₂½ witness.** The simple countable space (recommended) or the Arens square (book #80,
  wrong in the book's chart, harder).
- **D5. Regular-not-CR witness.** Mysior's space (recommended) or the Tychonoff corkscrew (book #90,
  hard).
- **D6. The missing π-Base theorem** (cc ∧ PN ⇒ FC without T₁). Add it now as a theorem (it is needed
  in the grid: it gives ¬PN for βℕ and the compactifications). Pin the resulting projection
  difference if the merge is built. An upstream report is the owner's call.
- **D7. The merge.** Defer (recommended). If pursued, restrict the separation half to T₀–CR first. Do
  not include CN and PN in a merge without accepting independence pairs for Suslin's hypothesis,
  Ostaszewski/Weiss and Fedorchuk/PFA, and some open rows.

## Sources

- Mathlib at d747d52: `Topology/Separation/{Basic,Hausdorff,Regular,CompletelyRegular,GDelta,
  PerfectlyNormal,NotNormal,LinearUpperLowerSetTopology}.lean`, `Topology/Order/T5.lean`,
  `Topology/GDelta/MetrizableSpace.lean`, `Topology/Compactification/OnePoint/Basic.lean`,
  `Counterexamples/SorgenfreyLine.lean`.
- π-Base snapshot: P1–P15, P67, P134, P135; T000502, T000517, T000791; S000015, S000072, S000088,
  S000092, S000093, S000215 (π-Base's "Mysior plane" is a *different*, completely regular space).
- Steen & Seebach, 2nd ed., via `data/sources/steen-seebach-2e/` (properties p. 11–16; Examples 4,
  18, 47, 80, 90, 94).
- Handbook of Set-Theoretic Topology (1984): Roitman ch. 7 (pp. 309, 312, 316); Vaughan ch. 12
  (pp. 574–575); Tall ch. 15 (pp. 692, 709–710); Przymusiński ch. 18 (p. 814).
- Encyclopedia of General Topology (2004): Vaughan d-6 (pp. 175–176); Kemoto d-2 (pp. 158–161).
- From memory, unchecked here: Mysior (PAMS 81, 1981); Kemoto–Ohta–Tamano (Topology Appl. 45, 1992);
  Moore's L-space (JAMS 19, 2006); Fedorchuk's compact S-space; Malliaris–Shelah 𝔭 = 𝔱.
