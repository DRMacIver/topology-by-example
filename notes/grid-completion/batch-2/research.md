# Grid completion, batch 2: rows, theory, families, own theory, risks

Research note by an AI agent (Claude), 2026-11-30, for the coordinator and the owner. Planning only:
nothing outside `notes/grid-completion/batch-2/` was changed, nothing was committed. It follows
`notes/grid-completion/plan.md` (§5.2, the batch outline) and the model of `../batch-1/research.md`.

**Names.** While this was written another agent was renaming two constructions to match the book and
π-Base. This note uses the **new, literature names** throughout:

- the **closed extension** of X (book Example 12): X with a new point p lying in every nonempty open
  set (the open sets are ∅ and the U ∪ {p}, U open in X); X is closed in it. Operator `closed-extension`
  (until now `open-extension`), Lean `TopologyByExample.ClosedExtension`; the particular point topologies
  are the closed extensions of discrete spaces;
- the **open extension** of X (book Example 16): X with a new point p whose only neighbourhood is the
  whole space (the open sets are those of X and the whole space); X is open in it. Lean
  `TopologyByExample.OpenExtension` (until now `ClosedExtension`), no operator record yet; the excluded
  point topologies are the open extensions of discrete spaces.

When reading the repository mid-rename, check which is which by the definition, never by the name.

Tags: **[tool]** computed with the package's own derivation engine (`remaining`, and the scripts in
`data/`); **[ML]** checked in Mathlib at the pin (grep of `lean/.lake/packages/mathlib`); **[πB]** the
pinned π-Base snapshot; **[SS]** the book (text cache, chart layer); **[HB]** the Handbook text cache;
**[own]** my argument, unverified until formalised; **[est]** estimate.

Files beside this note:

- `parcels/*.md`: the parcel briefs (§6).
- `data/rows.py`: the analysis (one-off, untested; run from the repository root). It loads the content,
  adds synthetically the open extension operator with the transfer theorems of §3.1, the transfer theorems
  of §2 (T2) and the candidate implications of §2 (T3), the missing `nonempty` conditions of §5, then the
  batch's rows with the asserted values chosen in §1.3 (base rows first, then the constructed rows over
  them), derives every row with the content's own engine and compares each cell with the sources'
  prediction. Options: `--no-cand`, `--no-tx`, `--no-opext`, `drop=<theorem id prefix>`. Writes
  `table.md` (the 44-column table of §1.2) and `rows.json`.
- `data/cand.py`: the marginal value of each candidate implication on the base rows (greedy minimal
  assertions and necessarily direct cells with all candidates, and without each).

## Summary

1. **Sources covered: 57 π-Base spaces and 31 book examples** (26 chart examples, plus five book aliases of
   rows we already have: #31, #102 on the Baire space, #58, #59 on ℚ, #135 on the countable discrete space).
   They give **54 new grid rows on 52 new pages**, plus cross-ids on four existing rows:
   - **22 constructed rows** over rows we have or add (9 products, 5 sums, 4 one-point compactifications,
     2 closed extensions, 2 open extensions; one new operator, the open extension);
   - **4 family members** on 2 new family pages (fortissimo spaces, 1 member covering 3 π-Base spaces; lines
     with several origins, 3 members);
   - **28 base rows with a new definition**, of which 9 are subtypes of a Mathlib type (seven plane
     continua and the metric fan in ℝ², the deleted plank in the Tychonoff plank) and the rest new types
     (several are Mathlib's `Topology.WithUpperSet` of a new order);
   - **cross-ids only**: the deleted integer topology (S6, #7) on `odd-even` (decision D1), and the five
     book aliases above.
   None needs an axiom beyond ZFC.
2. **Cells.** 54 × 44 = **2,376 cells** [tool]: **729 by transfer theorems, 1,444 by implications (23 of
   them through the candidate implications of §2), 203 asserted** on rows (185 on base rows, 18 on
   constructed rows), plus **≈45 secondary facts**. All 2,376 are
   settled with the theory of §2; every value agrees with the sources wherever they agree with each other.
   Distinct direct proofs ≈ 230 (members share family values): about **35 Mathlib one-liners or instances,
   150 easy, 40 medium, 8 hard** (§1.4).
3. **One cell is unknown to both sources**: countable paracompactness of the Michael line × the irrationals
   (S77, #85). I sketch a proof that it holds (§5, D3), to be checked; otherwise it becomes an open cell
   asked by a recorded problem.
4. **Missing theory, ranked** (§2): the **open extension operator** with its transfer theorems (80 cells
   here, more later); **products with a discrete factor** (7 properties, 10 cells); one-point compactification
   transfers (connected noncompact argument, total path disconnectedness, countability; 6 cells); products with
   an indiscrete factor: complete normality (1); implications linearly orderable ∧ path connected ⇒ locally path
   connected (π-Base T523; 3), compact ∧ countable ⇒ sequentially compact (T439; 2), linearly orderable ∧
   connected ⇒ locally connected (T522; 1), T₁ ∧ first countable ∧ almost discrete ⇒ completely metrizable
   (T643; 1), T₀ ∧ Alexandrov ∧ second countable ⇒ countable (T557; 1–2), hyperconnected ∧ completely normal ⇒
   hereditarily connected (T548; optional). Plus `nonempty` conditions on three existing spaces.
5. **Sources.** Expected pins: book #62 second category (the book says no; the double pointed reals are of
   second category), book #119 weakly locally compact / locally relatively compact / σ-locally compact (the
   book says yes; the infinite broom is not locally compact at its vertex), both already pinned book–π-Base
   disagreements. The book's semiregular and extremally disconnected marks on non-Hausdorff rows are bundling.
6. **Parcels** (§6): 1 tooling, 3 theory, 15 space parcels, 1 alias parcel, 1 integration parcel (21);
   19 can start at once (S3's Lean too; its records after T1's).

## 0. Method

For each candidate page I read π-Base's description and the book's (for homeomorphisms and constructions),
ran `remaining --all` and `remaining --pibase` (the predicted rows, greedy suggestions, necessarily direct
cells and gaps) and `remaining --gaps`, then built `data/rows.py`: the content plus the proposed theory
plus the batch's rows, derived by the content's own engine. Every one of the 54 rows (and the deleted
integer topology as `odd-even`'s row) is fully determined and agrees with every source prediction [tool].
The asserted sets are the greedy suggestions of `remaining`, edited by hand to the natural facts (for
example ~compact rather than ~paracompact where both work; the parcel brief says which); a parcel may
substitute an equivalent set, and `remaining <id>` on its staged row is the arbiter.

What is verified versus expected:
- Rows, derivations, agreement with the sources: [tool], conditional on the theory of §2 landing as stated.
- Homeomorphisms and constructions: π-Base's own descriptions [πB] and my reading [own].
- Lean types: Mathlib names checked by grep [ML] (`Topology.WithUpperSet`/`WithLowerSet` and their
  `AlexandrovDiscrete` instance, `OnePoint`, `hyperfilter`, `IsGδ.isCompletelyMetrizableSpace`,
  `Order.embedding_from_countable_to_dense`); **no** long line, sine curve, earring, Niemytzki plane,
  lexicographic-product order topology or conditionally complete lex product in Mathlib. Not compiled.
- Difficulty: [est], informed by batch 1 (most "easy" was easy).

## 1. The rows

### 1.1 Pages, rows, Lean types and sources

Page = one row unless a family. "Kind": B base (new definition), Bs base as a subtype of an existing type,
M member, C constructed. Source ids: π-Base / book.

**Constructed rows (existing operators, plus the new open extension).**

| row id | construction | sources | notes |
|---|---|---|---|
| `either-or` | sum(excluded-point-uncountable, finite-discrete) | S14 / #17 | homeomorphic [πB]: {−1}, {1}, (−1, 1) are clopen and (−1, 1) is an excluded point topology of size 𝔠 |
| `point-plus-indiscrete-pair` | sum(one-point-space, indiscrete-pair) | S164 | |
| `two-indiscrete-pairs` | sum(indiscrete-pair, indiscrete-pair) | S184 | |
| `point-plus-sierpinski` | sum(one-point-space, sierpinski-space) | S188 | |
| `real-line-plus-point` | sum(real-line, one-point-space) | S198 | |
| `real-line-times-naturals` | product(real-line, discrete-naturals) | S227 | π-Base silent on LC, LPC, TPD |
| `rationals-times-discrete-reals` | product(rationals, discrete-reals) | S182 | the sum of 𝔠 copies of ℚ |
| `right-order-reals-times-discrete-reals` | product(right-order-reals, discrete-reals) | S82 | the sum of 𝔠 right-ray lines |
| `countable-sum-sierpinski` | product(discrete-naturals, sierpinski-space) | S47 / #55 | Hjalmar Ekdal topology |
| `sierpinski-square` | product(sierpinski-space, sierpinski-space) | S144 | the diamond poset 2 × 2 (upper sets of a product of finite posets) |
| `double-pointed-reals` | product(real-line, indiscrete-pair) | S54 / #62 | |
| `nested-interval` | product(right-order-reverse-naturals, indiscrete-pair) | S44 / #52 | π-Base: S199 × S194 (an indiscrete factor of size 𝔠): decision D1 |
| `opc-rationals-square` | product(opc-rationals, opc-rationals) | S31 | |
| `prime-ideal-topology` | closed-extension(cofinite-naturals) | S48 / #56 | the generic point of Spec ℤ over the cofinite ℕ |
| `indiscrete-pair-closed-extension` | closed-extension(indiscrete-pair) | S203 | three points, opens ∅, {0}, X |
| `rationals-open-extension` | open-extension(rationals) | S50 | "ℚ extended by a focal point" |
| `indiscrete-pair-open-extension` | open-extension(indiscrete-pair) | S204 | three points, opens ∅, {0, 1}, X |
| `opc-arens-fort` | one-point-compactification(arens-fort-space) | S165 | |
| `opc-metric-fan` | one-point-compactification(metric-fan) | S185 | |
| `opc-sequential-fan` | one-point-compactification(sequential-fan) | S97 / #99 | the book's maximal compact topology |
| `closed-long-ray` | one-point-compactification(long-ray) | S39 / #46 | the extended long line |
| `michael-line-times-irrationals` | product(michael-line, baire-space) | S77 / #85 | `baire-space` is ℕ^ℕ ≅ the irrationals (π-Base S28) |

**Families (new).**

| page | member | hypothesis | witness | sources |
|---|---|---|---|---|
| Fortissimo spaces (`fortissimo-spaces`) | `fortissimo-uncountable` | uncountable | `ℝ` | S22, S155, S157 / #25 (the three π-Base sizes 𝔠, ℵ₁, ℵ₂ have one row) |
| Lines with several origins (`lines-with-origins`) | `line-two-origins` | finite, nontrivial | `Bool` | S83 |
| | `line-countably-many-origins` | countable, infinite | `ℕ` | S84 |
| | `line-uncountably-many-origins` | uncountable | `ℝ` | S85 |

**Base rows.**

| row id | kind | Lean type (proposed) | sources |
|---|---|---|---|
| `compact-complement` | B | synonym of ℝ: open sets ∅ and complements of Euclidean compact sets | S19 / #22 |
| `modified-fort` | B | `Option (Option ℝ)`-like: ℝ isolated, two points with cofinite neighbourhoods | S24 / #27 |
| `overlapping-interval` | B | synonym of `Set.Icc (-1 : ℝ) 1`, generated by [−1, b), b > 0, and (a, 1], a < 0 | S45 / #53 |
| `interlocking-interval` | B | synonym of a subtype of (0, ∞) ∖ ℤ, generated by (0, 1/n) ∪ (n, n + 1) | S46 / #54 |
| `divisor-topology` | B | `Topology.WithLowerSet` of {n ≥ 2} ordered by divisibility | S49 / #57 |
| `khalimsky-line` | B | `Topology.WithUpperSet` of ℤ with the zigzag order (2i < 2i ± 1) | S51 |
| `pseudocircle` | B | `Topology.WithUpperSet` of the poset K₂,₂ on `Fin 4` | S213 |
| `poset-two-zeros` | B | `Topology.WithUpperSet` of {−1, 0ₐ, 0_b} ∪ {1/n} | S152 |
| `appert-space` | B | synonym of ℕ+: open iff 1 ∉ U or U has density 1 | S96 / #98 |
| `single-ultrafilter` | B | `Option ℕ`: ℕ isolated, neighbourhoods of the new point U ∪ {F}, U ∈ F; at `hyperfilter ℕ` | S111 / #114 |
| `free-ultrafilter-topology` | B | synonym of ℕ with open sets F ∪ {∅}; at `hyperfilter ℕ` | S145 |
| `circle-two-origins` | B | `OnePoint` of the two-origin line (homeomorphic to π-Base's definition [πB]), recorded as base | S209 |
| `metric-fan` | Bs | subtype {(0, 0)} ∪ {(1/m, 1/mn)} of ℝ² | S202 |
| `sequential-fan` | B | `Option (ℕ × ℕ)`: neighbourhoods of the new point cofinite in each column | S131 |
| `arens-space` | B | ω × ω ∪ ω ∪ {∞′} with Arens's topology (generated) | S156 |
| `long-ray` | B | `OmegaOne ×ₗ Set.Ico (0 : ℝ) 1` with the order topology | S38 / #45 |
| `open-long-ray` | Bs | the long ray minus its least point (order-connected subtype) | S153 |
| `long-line` | B | the long ray reversed, glued to the long ray (`⊕ₗ` of the reversed ray and the ray) | S149 |
| `niemytzki-plane` | B | synonym of {(x, y) : y ≥ 0} with tangent-disc neighbourhoods (`TopologicalSpace.mkOfNhds`) | S74 / #82 |
| `michael-line` | B | synonym of ℝ: Euclidean open sets and all sets of irrationals generate (in Mathlib's order the join is `⊓`) | S63 / #71 |
| `deleted-tychonoff-plank` | Bs | {p : OnePoint OmegaOne × OnePoint ℕ // p ≠ (∞, ∞)} | S79 / #87 |
| `topologists-sine-curve` | Bs | graph of sin(1/x) on (0, 1] with (0, 0), in ℝ² | S113 / #116 |
| `closed-topologists-sine-curve` | Bs | graph with {0} × [−1, 1] | S114 / #117 |
| `extended-topologists-sine-curve` | Bs | the closed curve with the top segment [0, 1] × {1} | S115 / #118 |
| `infinite-broom` | Bs | ⋃ Lₙ ∪ (½, 1] × {0}, Lₙ from (0,0) to (1, 1/(n+1)) | S116 / #119 |
| `closed-infinite-broom` | Bs | its closure in ℝ² | S117 / #120 |
| `warsaw-circle` | Bs | the closed sine curve closed up by an arc, in π-Base's coordinates | S205 |
| `hawaiian-earring` | Bs | ⋃ circles of radius 1/n centred at (1/n, 0) | S201 |

**Cross-ids on existing rows.**

| row | add | reason |
|---|---|---|
| `odd-even` | S6, #7 (deleted integer topology) | ℤ × (indiscrete (0, 1)); same transfer theorems give the same row; decision D1 |
| `rationals` | #58 (evenly spaced integer topology), #59 (p-adic topology on ℤ) | countable metrizable without isolated points, so homeomorphic to ℚ (Sierpiński's theorem) |
| `baire-space` | #31 (irrationals), #102 (ℤ^ℤ) | homeomorphic to ℕ^ℕ (Alexandrov–Urysohn; ℤ^ℤ ≅ ℕ^ℕ directly) |
| `discrete-naturals` | #135 (Sierpiński's metric space) | the metric induces the discrete topology on a countable set |

The crosswalk already maps these book numbers to the π-Base spaces of those rows, which is why `remaining`
treats them as imported; adding them makes the book's charts compared with our rows. I checked the
comparison: no disagreement [tool]. Each page gets a sentence (and, where cheap, a result) stating the
homeomorphism; by the owner's rule they share the row whether or not the homeomorphism is proved.

**Homeomorphisms and collapses not taken.** The circle with two origins is the one-point compactification of
the line with two origins [πB], but as a constructed row it needs ten direct cells (the one-point
compactification of a non-Hausdorff space transfers little) against eight as a base row: base, with the
homeomorphism as a result. The Dieudonné plank (S191) is the fortissimo space of size ℵ₁ × ω + 1 [πB], a
product over this batch's fortissimo member, but it needs three direct cells and a decision D1-style; with
the deleted Dieudonné plank and the Thomas plank it goes to batch 3. The long circle (S196) is the
one-point compactification of the open long ray, but its complete normality and local path connectedness
are each a real argument: batch 3. The open long ray and the long ray (and the long line) have the same row
but are not homeomorphic: three pages (owner may prefer one page for the long ray and its variants; the
site's space groups can put them together).

### 1.2 The rows (44 values each)

Columns in `property-order`. `+` has, `−` lacks; suffix `a` asserted on the row, `x` from a transfer theorem,
`c` derived through one of the candidate implications of §2 (shown when the derivation chosen goes through
it), none: derived by implications. From `data/table.md` (`deleted-integer` is the row `odd-even` gets
compared with, not a new row).

| row | T₀ | T₁ | T₂ | T₂½ | Reg | CR | Nor | CN | PN | 1C | 2C | Sep | Lin | Met | K | σK | CC | SK | WLC | Con | PC | LC | LPC₁ | TD | TS | ZD | FH | SR | ccc | Pa | CPa | CM | 2Ca | LPC | PsK | LRC | σLC | HC | UC | SC | TPD | Sc | ED | Dis |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| compact-complement | + | +a | − | − | − | − | −a | − | − | + | +a | + | + | − | +a | + | + | +c | + | + | + | + | +a | − | − | − | − | − | + | + | + | − | −a | + | + | + | + | +a | − | + | − | − | + | − |
| fortissimo-uncountable | + | + | + | + | + | + | + | + | − | −c | − | − | +a | − | − | − | − | − | − | − | − | − | − | + | + | +a | + | +c | −a | + | + | − | + | − | − | − | − | − | − | − | + | + | −a | − |
| modified-fort | + | + | − | − | − | − | − | − | − | −a | − | − | + | − | +a | + | + | + | + | − | − | − | − | +a | − | − | − | −a | −a | + | + | − | + | + | + | + | + | − | − | − | + | +a | −a | − |
| overlapping-interval | +a | − | − | − | − | − | −a | − | − | + | +a | + | + | − | +a | + | + | +c | + | + | + | + | +a | − | − | − | − | − | + | + | + | − | + | + | + | + | + | +a | − | + | − | − | + | − |
| interlocking-interval | −a | − | − | − | − | − | −a | − | − | + | +a | + | + | − | − | + | −a | − | + | + | + | + | + | − | − | − | − | − | + | − | − | − | −a | +a | + | − | + | +a | − | + | − | − | + | − |
| divisor-topology | + | − | − | − | − | − | + | −a | − | + | +a | + | + | − | − | + | − | − | + | + | + | + | + | − | − | − | − | −a | + | −a | − | − | + | + | + | −a | + | −a | +a | + | − | +a | − | − |
| khalimsky-line | + | − | − | − | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | + | + | + | + | + | − | − | − | − | +a | + | +a | + | − | + | −a | + | +a | + | − | − | +a | − | +a | − | − |
| appert-space | + | + | + | + | + | + | + | + | + | − | − | + | + | − | − | + | − | − | − | − | − | − | − | + | +a | + | + | +c | + | + | + | − | + | − | − | − | − | − | − | − | + | + | −a | − |
| single-ultrafilter | + | + | + | + | + | + | + | + | + | − | − | + | + | − | − | + | − | − | −a | − | − | − | − | + | +a | + | + | + | + | + | + | − | + | − | − | − | − | − | − | − | + | + | +a | − |
| free-ultrafilter-topology | + | + | − | − | − | − | − | −c | − | − | − | + | + | − | − | + | − | − | −a | + | − | + | − | − | − | − | − | − | + | − | − | − | − | − | + | − | − | +a | − | + | + | − | + | − |
| pseudocircle | +a | − | − | − | − | − | −a | − | − | + | + | + | + | − | + | + | + | +c | + | + | +a | + | + | − | − | − | − | −a | + | + | + | − | + | + | + | + | + | −a | − | + | − | + | − | − |
| poset-two-zeros | + | − | − | − | − | − | +a | −a | − | + | +a | + | + | − | +a | + | + | +c | + | + | + | + | + | − | − | − | − | − | + | + | + | − | + | + | + | + | + | +a | + | + | − | +a | + | − |
| line-two-origins | + | +a | − | − | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | + | + | +a | + | +a | − | − | − | − | −a | + | +a | + | − | + | − | −a | +a | + | − | − | − | − | − | − | − |
| line-countably-many-origins | + | +a | − | − | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | + | + | +a | + | +a | − | − | − | − | −a | + | − | −a | − | + | − | −a | −a | +a | − | − | − | − | − | − | − |
| line-uncountably-many-origins | + | +a | − | − | − | − | − | − | − | +a | − | +a | − | − | − | − | − | − | + | + | +a | + | +a | − | − | − | − | −a | + | − | −a | − | + | − | −a | −a | − | − | − | − | − | − | − | − |
| circle-two-origins | + | +a | − | − | − | − | − | − | − | + | +a | + | + | − | +a | + | + | +c | + | + | +a | + | +a | − | − | − | − | −a | + | + | + | − | + | + | + | + | + | − | − | −a | − | − | − | − |
| metric-fan | + | + | + | + | + | + | + | + | + | + | + | + | + | +a | − | + | − | − | −a | − | − | − | − | + | + | + | + | + | + | + | + | +c | + | − | − | − | − | − | − | − | + | + | − | − |
| sequential-fan | + | + | + | + | + | + | + | + | + | −a | − | + | + | − | − | + | − | − | − | − | − | − | − | + | +a | + | + | +c | + | + | + | − | + | − | − | − | − | − | − | − | + | + | − | − |
| arens-space | + | + | + | + | + | + | + | + | + | − | − | + | + | − | − | + | − | − | − | − | − | − | − | + | +a | + | + | + | + | +a | + | − | + | − | − | − | − | − | − | − | + | +a | − | − |
| long-ray | + | + | + | + | + | + | + | + | −a | +a | − | − | − | − | − | − | + | +a | +a | + | +a | + | +c | − | − | − | + | + | −a | −a | + | − | + | + | + | + | − | − | − | − | − | − | − | − |
| open-long-ray | + | + | + | + | + | + | + | + | −a | +a | − | − | − | − | − | − | −a | − | +a | + | +a | + | +c | − | − | − | + | + | −a | −a | +a | − | + | − | − | + | − | − | − | − | − | − | − | − |
| long-line | + | + | + | + | + | + | + | + | −a | +a | − | − | − | − | − | − | + | +a | +a | + | +a | + | +c | − | − | − | + | + | −a | −a | + | − | + | + | + | + | − | − | − | − | − | − | − | − |
| niemytzki-plane | + | + | + | + | + | +a | −a | − | − | +a | − | +a | − | − | − | − | − | − | −a | + | +a | + | +a | − | − | − | +a | + | + | − | −a | − | + | − | −a | − | − | − | − | − | − | − | − | − |
| michael-line | + | + | + | + | + | + | + | +a | −a | +a | − | − | − | − | − | − | − | − | −a | − | − | − | − | + | +a | +a | + | + | − | +a | + | − | + | − | − | − | − | − | − | − | + | −a | − | − |
| deleted-tychonoff-plank | + | + | + | + | + | + | − | − | − | − | − | − | − | − | − | − | − | − | +a | − | − | − | − | + | +a | + | + | + | −a | − | −a | − | + | − | +a | + | − | − | − | − | + | +a | − | − |
| topologists-sine-curve | + | + | + | + | + | + | + | + | + | + | + | + | + | + | − | +a | − | − | −a | +a | −a | −a | − | − | − | − | + | + | + | + | + | +a | + | − | − | − | − | − | − | − | −a | − | − | − |
| closed-topologists-sine-curve | + | + | + | + | + | + | + | + | + | + | + | + | + | + | +a | + | + | +c | + | +a | −a | −a | − | − | − | − | + | + | + | + | + | +a | + | + | + | + | + | − | − | − | −a | − | − | − |
| extended-topologists-sine-curve | + | + | + | + | + | + | + | + | + | + | + | + | + | + | +a | + | + | +c | + | + | +a | −a | − | − | − | − | + | + | + | + | + | +a | + | + | + | + | + | − | − | − | − | − | − | − |
| infinite-broom | + | + | + | + | + | + | + | + | + | + | + | + | + | + | − | +a | − | − | − | +a | −a | −a | − | − | − | − | + | + | + | + | + | +a | + | − | − | − | − | − | − | − | −a | − | − | − |
| closed-infinite-broom | + | + | + | + | + | + | + | + | + | + | + | + | + | + | +a | + | + | +c | + | + | +a | −a | − | − | − | − | + | + | + | + | + | +a | + | + | + | + | + | − | − | − | − | − | − | − |
| warsaw-circle | + | + | + | + | + | + | + | + | + | + | + | + | + | + | +a | + | + | +c | + | + | +a | −a | − | − | − | − | + | + | + | + | + | +a | + | + | + | + | + | − | − | − | − | − | − | − |
| hawaiian-earring | + | + | + | + | + | + | + | + | + | + | + | + | + | + | +a | + | + | +c | + | + | +a | + | +a | − | − | − | + | + | + | + | + | +a | + | + | + | + | + | − | − | − | − | − | − | − |
| either-or | +x | −x | −x | −x | −x | −x | +x | +x | −x | +x | −x | −x | +x | −x | +x | +x | +x | +x | +x | −x | −x | +x | +x | −x | −x | −x | −x | +x | −x | +x | +x | −x | +x | +x | +x | +x | + | −x | −x | −x | −x | +x | −x | −x |
| nested-interval | −x | −x | −x | −x | −x | −x | + | +x | −x | +x | +x | +x | +x | −x | −x | +x | − | − | +x | +x | +x | +x | +x | −x | −x | −x | −x | − | + | − | −x | −x | +x | +x | + | −x | + | +x | +x | +x | −x | −x | +x | −x |
| deleted-integer | −x | −x | −x | −x | +x | +x | +x | +x | +x | +x | +x | +x | +x | −x | −x | +x | − | − | +x | −x | −x | +x | +x | −x | −x | +x | −x | +x | + | +x | +x | −x | +x | +x | −x | +x | + | −x | −x | −x | −x | −x | +x | −x |
| countable-sum-sierpinski | +x | −x | −x | −x | −x | −x | +x | +x | −x | +x | +x | +x | + | −x | −x | +x | − | − | +x | −x | −x | +x | +x | −x | −x | −x | −x | −x | + | +x | +x | −x | + | −a | −x | +x | + | −x | −x | −x | −x | +x | +x | −x |
| double-pointed-reals | −x | −x | −x | −x | +x | +x | + | +x | + | +x | +x | +x | +x | −x | −x | +x | − | − | +x | +x | +x | +x | +x | −x | −x | −x | −x | +x | + | +x | +x | −x | +x | +x | −x | +x | + | −x | −x | −x | −x | −x | −x | −x |
| opc-rationals-square | +x | +x | −x | −x | −x | −x | −x | −x | −x | −x | −x | +x | + | −x | +x | +x | + | +x | +x | +x | −x | −x | −x | −x | −x | −x | −x | −a | + | +x | + | −x | −x | + | + | +x | + | −x | −x | +x | +x | −x | − | −x |
| point-plus-indiscrete-pair | −x | −x | −x | −x | +x | +x | +x | +x | +x | +x | +x | +x | +x | −x | +x | +x | +x | +x | +x | −x | −x | +x | +x | −x | −x | +x | −x | +x | +x | +x | +x | −x | +x | +x | +x | +x | + | −x | −x | −x | −x | −x | +x | −x |
| two-indiscrete-pairs | −x | −x | −x | −x | +x | +x | +x | +x | +x | +x | +x | +x | +x | −x | +x | +x | +x | +x | +x | −x | −x | +x | +x | −x | −x | +x | −x | +x | +x | +x | +x | −x | +x | +x | +x | +x | + | −x | −x | −x | −x | −x | +x | −x |
| point-plus-sierpinski | +x | −x | −x | −x | −x | −x | +x | +x | −x | +x | +x | +x | +x | −x | +x | +x | +x | +x | +x | −x | −x | +x | +x | −x | −x | −x | −x | −x | +x | +x | +x | −x | +x | +x | +x | +x | + | −x | −x | −x | −x | +x | +x | −x |
| real-line-plus-point | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | −x | +x | −x | −x | +x | −x | −x | +x | +x | −x | −x | −x | +x | +x | +x | +x | +x | +x | +x | −x | −x | +x | + | −x | −x | −x | −x | −x | −x | −x |
| real-line-times-naturals | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | + | +x | −x | +x | − | − | +x | −x | −x | +x | +x | −x | −x | −x | +x | +x | + | +x | +x | +x | + | − | −x | +x | + | −x | −x | −x | −x | −x | −x | −x |
| rationals-times-discrete-reals | +x | +x | +x | +x | +x | +x | +x | +x | +x | +x | −x | −x | − | +x | −x | −x | − | − | −x | −x | −x | −x | −x | +x | +x | +x | +x | +x | −x | +x | +x | −x | −x | − | −x | −x | − | −x | −x | −x | +x | −x | −x | −x |
| right-order-reals-times-discrete-reals | +x | −x | −x | −x | −x | −x | +x | +x | −x | +x | −x | −x | − | −x | −x | −x | − | − | +x | −x | −x | +x | +x | −x | −x | −x | −x | −x | −x | −x | −x | −x | −x | +a | −x | −x | − | −x | −x | −x | −x | −x | +x | −x |
| opc-arens-fort | +x | +x | −x | −x | −x | −x | −x | − | − | −x | −x | +x | + | − | +x | + | + | +c | + | − | − | −x | −x | + | − | − | − | −a | +x | + | + | − | + | + | + | + | + | − | − | − | + | +x | −a | − |
| sierpinski-square | +x | −x | −x | −x | −x | −x | + | −a | −x | +x | +x | +x | + | −x | +x | +x | + | +x | +x | +x | +x | +x | +x | −x | −x | −x | −x | − | + | +x | + | −x | + | + | + | +x | + | +x | +x | +x | −x | +x | + | −x |
| prime-ideal-topology | +x | − | −x | − | −x | − | − | −c | −x | +x | +x | +x | +x | − | +x | +x | +x | +x | +x | + | +x | + | +x | −x | −x | −x | − | − | + | + | + | − | + | + | + | + | + | +x | −x | + | − | −x | + | − |
| indiscrete-pair-closed-extension | −x | − | −x | − | −x | − | + | + | −x | +x | +x | +x | +x | − | +x | +x | +x | +x | +x | + | +x | + | +x | −x | −x | −x | − | − | + | + | + | − | + | + | + | + | + | +x | +x | + | − | −x | + | − |
| rationals-open-extension | +x | −x | −x | −x | −x | −x | +x | +x | −x | +x | +x | +x | +x | −x | +x | +x | +x | +x | +x | +x | +x | −x | −x | −x | −x | −x | −x | +a | +x | +x | +x | −x | −x | +x | +x | +x | +x | −x | +x | +x | −x | −x | −x | −x |
| indiscrete-pair-open-extension | −x | −x | −x | −x | −x | −x | +x | +x | −x | +x | +x | +x | +x | −x | +x | +x | +x | +x | +x | +x | +x | +x | +x | −x | −x | −x | −x | −a | +x | +x | +x | −x | +x | +x | +x | +x | +x | +x | +x | +x | −x | −x | +x | −x |
| michael-line-times-irrationals | +x | +x | +x | +x | +x | +x | −a | − | −x | +x | −x | −x | − | −x | −x | −x | − | − | −x | −x | −x | −x | −x | +x | +x | +x | +x | +x | −x | − | +a | −x | +a | − | −x | −x | − | −x | − | −x | +x | −x | − | −x |
| closed-long-ray | +x | +x | +x | +x | +x | +x | +x | + | −x | −a | − | −x | + | − | +x | + | + | +x | + | +x | −a | +c | − | −x | −x | −x | + | + | −x | + | + | − | + | + | + | + | + | − | − | − | −x | −x | − | − |
| opc-metric-fan | +x | +x | −x | −x | −x | −x | −x | − | − | + | +a | + | + | − | +x | + | + | +x | + | − | − | −x | −x | + | − | − | − | +a | +x | + | + | − | + | + | + | + | + | − | − | − | + | +x | −a | − |
| opc-sequential-fan | +x | +x | −x | −x | −x | −x | −x | − | − | −x | −x | +x | + | − | +x | + | + | +c | + | − | − | −x | −x | + | − | − | − | +a | +x | + | + | − | + | + | + | + | + | − | − | − | + | +x | −a | − |

By kind [tool]: base rows 1,408 cells (1,204 by implications, 19 through the candidate implications, 185
asserted); constructed rows 968 (729 by transfers, 217 by implications, 4 through candidates, 18 asserted).

### 1.3 What each row asserts, and how

**M** Mathlib instance or one lemma · **F** family value · **e/m/h** direct proof easy / medium / hard ·
*italic*: secondary fact. Everything else is derived. A parcel checks its staged row with `remaining` and
may replace a value by an equivalent one (always the strongest natural negative fact).

Constructed rows (transfers do the rest):

- `either-or`, the four small sums, `real-line-times-naturals`, `rationals-times-discrete-reals`,
  `double-pointed-reals`, `nested-interval` (with T2's indiscrete-factor complete normality),
  `prime-ideal-topology`, `deleted-integer` (as `odd-even`): **nothing asserted**.
- `countable-sum-sierpinski`: ¬limit point compact **e** (the closed points (n, 0) form an infinite set with
  no accumulation point). Normal, completely normal, semiregular, extremally disconnected need T2's
  discrete-factor transfers.
- `right-order-reals-times-discrete-reals`: limit point compact **e** (for an infinite A pick (d, x) ∈ A and
  y < x: every neighbourhood {d} × (a, ∞) of (d, y) contains (d, x), so (d, y) is an accumulation point).
  Six cells need T2's discrete-factor transfers.
- `sierpinski-square`: ¬completely normal **e** (in the subspace without the bottom, the two middle points
  are disjoint closed sets that no disjoint open sets separate: every open set containing either contains
  the top).
- `opc-rationals-square`: ¬semiregular **e** (every open set containing (∞, ∞) is dense; the general theorem
  `dense-neighbourhoods-not-semiregular` gives it).
- `indiscrete-pair-closed-extension`: *hereditarily connected* **e** (the open sets ∅ ⊂ {0} ⊂ X form a chain).
- `rationals-open-extension`: semiregular **m** (regular open sets of ℚ that are not dense stay regular open;
  they and the whole space form a base: check the point ∞, whose only neighbourhood is the whole space).
  `indiscrete-pair-open-extension`: ¬semiregular **e** ({0, 1} is open but not regular open, and the only
  neighbourhoods of 0 are {0, 1} and X). The open extension transfers nothing for semiregularity (§3.1).
- `opc-arens-fort`: ¬semiregular **m**, ¬extremally disconnected **m** (both at the two non-isolated points);
  sequentially compact from T439 with countable (T2's OPC transfer).
- `opc-sequential-fan`: semiregular **m**, ¬extremally disconnected **e–m**; sequentially compact from T439.
- `opc-metric-fan`: second countable **m** (neighbourhoods of the new point are complements of compact
  subsets of the fan; describe them by finitely many columns and finitely many rows), semiregular **m**,
  ¬extremally disconnected **e–m**.
- `closed-long-ray`: *linearly orderable* **m** (`OnePoint L ≃ₜ WithTop L` for L the long ray, generalising
  batch 1's lemma for well orders: L is a conditionally complete linear order with a least element, no
  greatest element and compact closed intervals); ¬first countable **e** (as for [0, ω₁]); ¬path connected
  **m** (a path from 0 to ∞: the first time it reaches ∞ is preceded by a separable, hence bounded, image in
  L, whose closure misses ∞). Connected and ¬totally path disconnected from T2's OPC transfers, locally
  connected from T522, ¬locally path connected from connected ∧ ¬path connected.
- `michael-line-times-irrationals`: ¬normal **m–h** (Michael's category argument: A = ℚ × P, B = the diagonal
  of P; an open U ⊇ B has, by Baire category in P, a rational point in its closure [HB, ch. 9, 6.4]); second
  category **e** ({x} × P is a nonempty open completely metrizable subspace for x irrational); countably
  paracompact **h / open** (D3).

Family members:

- `fortissimo-uncountable` (all values [uncountable]): *almost discrete* **e**, *anticompact* **e** (an infinite
  set contains a countably infinite set of isolated points, closed since its complement is a cocountable
  neighbourhood of p), Lindelöf **e** (the member of a cover containing p is cocountable), zero-dimensional
  **e** (cocountable neighbourhoods of p are clopen), ¬countable chain condition **e**, ¬extremally
  disconnected **e** (split X into two uncountable sets A, B: the closure of A is A ∪ {p}, not open),
  ¬countable restating the condition. ¬first countable then from T643 by contraposition, or directly **e**.
- `lines-with-origins` (members by hypothesis): T₁, path connected, locally path connected, *Baire*,
  ¬pseudocompact (the coordinate is an unbounded continuous function), ¬semiregular (every regular open set
  containing one origin contains all), first countable, separable (all) **e–m**; second countable [countable]
  **e**; paracompact and locally relatively compact [finite] **m**; ¬locally relatively compact and
  ¬countably paracompact [infinite] **m** (the origins are a closed discrete set inside the closure of every
  neighbourhood of an origin; for ¬countably paracompact use the decreasing closed sets {0ᵢ : i ≥ n} and the
  existing criterion `countably-paracompact-decreasing-closed-sets`); σ-locally compact [countable] **e**;
  *locally compact* and *¬countable extent* [uncountable] **e**.

Base rows (the asserted set, then the one-line arguments):

- `compact-complement`: T₁ **e**; compact **e** (a nonempty open set misses a Euclidean compact set, which the
  rest of the cover covers finitely; the members are Euclidean open); hyperconnected **e** (nonempty open sets
  contain all large numbers); second countable **e–m** (complements of finite unions of closed rational
  intervals); locally path connected **m** (an open set is path connected through "infinity": t ↦ x − 1/(½ − t)
  type paths are continuous, since a Euclidean compact set is bounded); ¬normal **e**; ¬second category **e**
  (the [−n, n] are closed with empty interior).
- `modified-fort`: compact **e**; totally disconnected **e** (points of ℝ are clopen, the two special points
  are separated in the subspace they form); scattered **e**; *Fréchet–Urysohn* **e–m** (an injective sequence
  converges to both special points); ¬first countable **e** (ℝ uncountable); ¬countable chain condition
  **e**; ¬semiregular **e** (every regular open set containing one special point contains the other);
  ¬extremally disconnected **e**.
- `overlapping-interval`: T₀ **e**; *¬R₀* **e**; compact **e**; hyperconnected **e** (every nonempty open set
  contains 0); second countable **e**; locally path connected **e** (open sets are intervals containing 0, so
  Euclidean paths work in the coarser topology); ¬normal **e**; *¬countable* **e**; *Baire* **e**.
- `interlocking-interval`: hyperconnected **e**; *Alexandrov* **e** (minimal neighbourhoods: Sₙ or (0, 1/m));
  second countable **e**; ¬T₀ **e**; ¬countably compact **e** (the Sₙ); limit point compact **e**; ¬normal
  **e**; ¬second category **e–m**. (T557 makes ¬T₀ derivable from ¬countable: optional.)
- `divisor-topology`: *Alexandrov* **e** (lower sets for divisibility); ultraconnected **e** (closed sets are
  sets of multiples: two meet at a product); second countable **e**; scattered **e** (a divisibility-minimal
  element of a set is isolated in it); ¬hyperconnected **e** ({2}, {3}); ¬completely normal **e–m**;
  ¬semiregular **e–m**; ¬paracompact **m**; ¬locally relatively compact **e** (the closure of {2} is all
  multiples of 2, covered by no finitely many minimal neighbourhoods).
- `khalimsky-line`: *Alexandrov* **e**; second countable **e**; strongly connected (or path connected, then
  derived via `connected-countable-implies-strongly-connected`) **e–m**; scattered **e**; semiregular **m**;
  paracompact **e** (minimal neighbourhoods are finite and form a locally finite cover); locally relatively
  compact **e**; ¬limit point compact **e** (the even numbers).
- `pseudocircle`: *finite*, *Alexandrov*, T₀ **e**; path connected **e** (specialisations give paths);
  ¬hyperconnected, ¬normal, ¬semiregular **e** (finite checks; `decide` may do them).
- `poset-two-zeros`: *Alexandrov*, compact (the only open set containing the least element −1 is the whole
  space), hyperconnected (every nonempty open set contains 1), scattered, second countable, normal (nonempty
  closed sets contain −1) **e**; ¬completely normal **e** (the two zeros in the subspace without −1).
- `appert-space`: *almost discrete*, *anticompact* (an infinite set contains an infinite set of density 0,
  closed and discrete), *countable*, totally separated (density-one sets containing 1 are clopen) **e**;
  ¬extremally disconnected **e–m** (split ℕ ∖ {1} into two sets of density ½). Semiregular via T671 or
  derived.
- `single-ultrafilter`: *almost discrete*, *countable*, totally separated **e**; extremally disconnected **m**
  (the closure of an open set A ∌ F is A or A ∪ {F} according to A ∉ F or A ∈ F, open either way);
  ¬weakly locally compact **m** (every compact set is finite: if K is compact and K ∩ ω is infinite, split
  K ∩ ω into two infinite sets, one of them B ∉ F; then B is closed and discrete in K, a contradiction).
- `free-ultrafilter-topology`: hyperconnected **e**; *sequentially discrete* **m** (a sequence with infinitely
  many terms other than its limit x: of two infinite halves of those terms one is outside F, and its
  complement is a neighbourhood of x missing infinitely many terms); *countable* **e**; ¬weakly locally
  compact **m**.
- `circle-two-origins`: T₁, compact (**m**: two compact arcs), second countable, path connected, locally path
  connected, *Baire* **e–m**; ¬semiregular **e** (as for the line); ¬strongly connected **e** (a coordinate).
- `metric-fan`: metrizable **M** (subtype of ℝ²); *countable*, *almost discrete* **e**; ¬weakly locally
  compact **e–m** (no neighbourhood of the vertex has compact closure: it contains a sequence converging in
  ℝ² to a point off the fan). Completely metrizable from T643.
- `sequential-fan`: *countable*, *almost discrete*, totally separated **e**; *Fréchet–Urysohn* **m**;
  ¬first countable **e–m** (diagonal argument).
- `arens-space` (not almost discrete: the points (∞, n) and ∞′ are not isolated): *countable*, scattered,
  totally separated, paracompact (**m**, or through regular Lindelöf ⇒ paracompact once regularity is shown)
  **e–m**; *¬Fréchet–Urysohn* **m** (∞′ is in the closure of ω × ω but no
  sequence from ω × ω converges to it); *¬sequentially discrete* **e**.
- `long-ray`, `open-long-ray`, `long-line`: *linearly orderable* (by definition, once the order topology
  instance is set up) **e–m**; first countable **e–m**; path connected **h** (the key lemma: for countable α
  the initial segment [0, α] × [0, 1) is order-isomorphic to [0, 1), by transfinite recursion with weights
  2⁻ⁿ along an enumeration of α; an order isomorphism of order topologies is a homeomorphism; shared by the
  three rows); weakly locally compact **m** (closed bounded intervals are compact: needs a conditionally
  complete linear order instance on the lexicographic product, or the lemma above); sequentially compact
  (`long-ray`, `long-line`) **m** (a sequence is bounded, so it lies in a compact metrizable [0, x]);
  countably paracompact and ¬countably compact (`open-long-ray`) **m** and **e**; ¬paracompact **e** (from
  ¬compact with countable compactness, or with the existing implication); ¬countable chain condition **e**;
  ¬perfectly normal **m** (ω₁ embeds as the closed set {(α, 0)}, and is not perfectly normal). Locally path
  connected from T523.
- `niemytzki-plane`: completely regular **m–h** (the classical Urysohn function of a tangent disc);
  functionally Hausdorff (redundant once T₀ ∧ completely regular is used; the greedy kept it); separable
  **e–m** (rational points of the open half plane); first countable **e**; path connected and locally path
  connected **m** (a tangent disc with its point is path connected: the vertical segment enters the disc);
  *Baire* **m** (the open half-plane is dense, open and completely metrizable); ¬normal **e** (the existing
  `jones-lemma`: separable with a closed discrete subset of size 𝔠, the x-axis); ¬countably paracompact **e**
  (`jones-lemma-countably-paracompact`); ¬weakly locally compact **m** (the closure of a tangent disc contains
  boundary points near its point of tangency with no accumulation point); ¬pseudocompact **e** (the first
  coordinate is unbounded).
- `michael-line`: first countable **e**; paracompact **m** (hereditarily: a countable subfamily covers ℚ, then
  singletons [HB, ch. 9, 6.4]); completely normal **m** (every subspace paracompact Hausdorff, hence normal);
  zero-dimensional **e** (intervals with irrational endpoints are clopen); totally separated (derived once
  T₀ is there; asserted by the greedy) **e**; *Baire* **m**; ¬perfectly normal **m** (ℚ is closed and not a
  Gδ, by Baire category in ℝ; the existing `closed-not-g-delta-not-perfectly-normal`); ¬weakly locally
  compact **e–m**; ¬scattered **e** (ℚ has no isolated point); *¬countable extent* **m** (an uncountable
  Euclidean-closed set of irrationals, e.g. a Cantor set avoiding ℚ, is closed and discrete), or ¬Lindelöf
  directly **e** (cover ℚ by a Euclidean open set U of small measure; U and the singletons of the rest).
- `deleted-tychonoff-plank`: totally separated **e** (a subspace of a zero-dimensional Hausdorff space);
  weakly locally compact **e** (an open subspace of a compact Hausdorff space); scattered **e** (subspace);
  pseudocompact **m–h** (a continuous real function is eventually constant along each row, so extends to the
  corner); ¬countably paracompact **m** (the decreasing closed sets {(ω₁, m) : m ≥ n} and the existing
  criterion); ¬countable chain condition **e**; *¬sequential* or ¬first countable **e–m**;
  *¬sequentially discrete* **e**. ¬normal is derived (the existing lemma `not_normalSpace_deleted` can be
  cited by the page's results).
- `topologists-sine-curve`: completely metrizable **M** (`IsGδ.isCompletelyMetrizableSpace`); σ-compact **e**;
  connected **e–m** (between the graph and its closure); ¬path connected **m–h** (the classical argument: a
  path to (0, 0) would make sin(1/x) continuous at 0 along it); ¬locally connected **m**; ¬weakly locally
  compact **m** (at (0, 0)); ¬totally path disconnected **e**.
- `closed-topologists-sine-curve`: completely metrizable, compact **e–M**; connected; ¬path connected (shared
  lemma); ¬locally connected **m**; ¬totally path disconnected **e**.
- `extended-topologists-sine-curve`: completely metrizable, compact **e**; path connected **m** (through the
  top segment); ¬locally connected **m** (shared).
- `infinite-broom`: completely metrizable **e–M** (Gδ); σ-compact **e**; connected **m**; ¬path connected **m**
  (no path from the vertex to (1, 0)); ¬locally connected **m**; ¬totally path disconnected **e**; *¬locally
  compact* **m** (at the vertex: segments accumulate at (t, 0), t < ½, which are missing).
- `closed-infinite-broom`: compact, completely metrizable **e**; path connected **e** (segments through the
  vertex); ¬locally connected **m** (at (t, 0), t > 0).
- `warsaw-circle`: compact, completely metrizable **e**; path connected **m** (the arc); ¬locally connected
  **m** (shared with the sine curves).
- `hawaiian-earring`: compact, completely metrizable **e**; path connected **e–m**; locally path connected **m**
  (small balls about the origin meet the earring in a union of small circles and arcs through the origin);
  *¬finite* **e**.

### 1.4 Direct proofs by difficulty

| difficulty | count [est] | where |
|---|---|---|
| Mathlib (instance or one lemma) | ≈35 | metrizability and complete metrizability of the plane subtypes; Alexandrov instances of `WithUpperSet`/`WithLowerSet`; finite and countable instances |
| easy | ≈150 | most values above; the finite spaces by `decide` where possible |
| medium | ≈40 | the open extension's semiregular cell, OPC fan cells, the order-topology set-up of the long rays, Niemytzki's path connectedness and local compactness, the Michael line's paracompactness, the line-with-origins family's countable paracompactness, the sine-curve family's local connectedness, the earring's local path connectedness, ultrafilter cells |
| hard | ≈8 | the long-ray path lemma (one lemma for three rows), not path connected for the sine curve (one lemma for three rows and the Warsaw circle), Niemytzki complete regularity, the deleted plank's pseudocompactness, Michael's non-normality of M × P, the countable paracompactness of M × P (D3) |

## 2. Missing general theory

Ranked by cells it settles in this batch (with the asserted sets of §1.3; without it each becomes a direct
value) and over the remaining source spaces (`remaining --gaps`; π-Base's count of necessarily direct cells
over all 172 source spaces). Mathlib status at the pin [ML].

| # | theorem(s) | batch 2 | later | Mathlib | cost | parcel |
|---|---|---|---|---|---|---|
| 1 | **open extension operator**: record + 44 transfer properties (§3.1) | 80 (2 rows) | every open extension later (S226-type gluings no; book #16 instances) | `OpenExtension` API exists (ours): compact, ultraconnected, T₀ iff, Alexandrov iff, embedding | medium–large, all easy lemmas | T1 |
| 2 | **products with a discrete factor** (X × D is the sum of \|D\| copies of X): normal, completely normal, perfectly normal, semiregular, extremally disconnected, paracompact, countably paracompact, each iff for D discrete nonempty, both orientations | 10 (2 rows) | sums of 𝔠 copies later (S182-type); every X × ℕ | `Homeomorph.prodSigma`-style equivalences; sum instances partly | small–medium | T2 |
| 3 | **one-point compactification**: X* connected if X is connected and not compact (upgrade of the general `one-point-compactification-connected-criterion` to a transfer clause); X* totally path disconnected ⇒ X is; countable iff (secondary) | 6 (closed long ray 4, OPC fans 2 via T439) | long circle, OPC rows of batch 3 | `OnePoint` connectedness lemmas exist | small | T2 |
| 4 | products with an indiscrete factor: completely normal iff (and, for completeness of the family started in batch 1, normal and perfectly normal iff) | 1 | the deleted-integer-type products | none | small | T2 |
| 5 | linearly orderable ∧ path connected ⇒ locally path connected (π-Base T523) | 3 (the long rays) | 1 (+ the long circle) | not as stated | **medium**: π-Base cites a Math.SE discussion (question 4965472); the idea is that convex subsets of a path connected LOTS are path connected and form a base. Fallback: S10 proves the three cells from its path lemma | T3 |
| 6 | compact ∧ countable ⇒ sequentially compact (T439) | 2 (OPC of the Arens–Fort space and of the sequential fan) | 3 overall | none as stated (Mathlib: first countable compact ⇒ sequentially compact) | **medium–hard**: no Hausdorff assumption; π-Base cites a Math.SE answer (question 4851117), to read first. Fallback: S8 proves the two cells directly | T3 |
| 7 | linearly orderable ∧ connected ⇒ locally connected (T522) | 1 (closed long ray) | 2 | Mathlib has `OrderTopology` + `DenselyOrdered` connectedness of intervals | small–medium | T3 |
| 8 | T₁ ∧ first countable ∧ almost discrete ⇒ completely metrizable (T643) | 1 (metric fan) | 2 | none | medium: an explicit complete ultrametric from a decreasing clopen base at the point (π-Base cites Math.SE answer 4987443) | T3 |
| 9 | T₀ ∧ Alexandrov ∧ second countable ⇒ countable (T557) | 0–1 (interlocking interval, as an alternative to a direct ¬T₀) | 2 | none | easy: minimal neighbourhoods are basic and distinct | T3 |
| 10 | hyperconnected ∧ completely normal ⇒ hereditarily connected (T548) | 0–2 (with ¬hereditarily connected facts in place of ¬completely normal cells: same cost) | 3 | none | easy | T3 (optional) |
| — | compact ∧ hereditarily Lindelöf ⇒ sequentially compact (T806) | 0 (the batch routes around it) | 2 (S165 here via T439; S211 in batch 3) | none; the non-Hausdorff case needs care | medium | batch 3 |
| — | almost discrete ∧ ¬semiregular ⇒ extremally disconnected (T671) | 0 (either-or became a sum) | 2 | none | easy | optional, T3 if cheap |
| — | perfectly normal ⇒ countably paracompact (Dowker) | 0 | the only single-property implication π-Base proves that we lack | none | medium | batch 3 |

Non-theory fixes the rows need [tool]: the side condition `nonempty` is not established for `finite-discrete`,
`arens-fort-space` and `baire-space`, which are arguments of this batch's constructions (product and sum
transfers carry `nonempty` conditions); without it `either-or` loses its connectedness cells and
`michael-line-times-irrationals` 29 cells. The integrator adds the conditions (`lean: instance` for each).

## 3. New families and constructions

### 3.1 The open extension (book Example 16): an operator record and its transfer theorems

`operators/open-extension.md` (arity 1, `lean: "TopologyByExample.OpenExtension {arg1}"`, notation e.g.
`{arg1}^{\triangledown}` or in words, phrase "the open extension of {arg1}"). Instances in this batch:
`rationals-open-extension` (S50), `indiscrete-pair-open-extension` (S204); the excluded point family is
defined by the same Lean type over discrete spaces but its members stay base rows. The transfer theorems
[own], for X* = X ∪ {p} (conditions `arg1.nonempty` where marked †):

- always: compact, σ-compact, Lindelöf, countably compact, sequentially compact (every sequence converges to
  p), limit point compact, pseudocompact, weakly locally compact, locally relatively compact, σ-locally
  compact, paracompact and countably paracompact (every open cover contains X*), connected, path connected,
  ultraconnected, strongly connected (every point specialises to p, so continuous real functions are
  constant), normal (two nonempty closed sets meet at p);
- iff X: T₀, first countable, second countable, separable, countable chain condition, locally connected,
  locally path connected, hyperconnected, scattered, completely normal (separated sets avoid p, and X is
  open in X*); second category †; extremally disconnected iff X is hyperconnected (the closure of a
  nonempty open U is cl U ∪ {p}, open only if it is everything);
- never †: T₁, T₂, Urysohn, functionally Hausdorff, regular, completely regular, perfectly normal ({p} is
  closed and not a Gδ), metrizable, completely metrizable, discrete, totally disconnected, totally
  separated, zero-dimensional, totally path disconnected;
- **not semiregular-transferable**: X semiregular does not give X* semiregular (X = the indiscrete pair: X
  is regular open in X but not in X*) and I have no clean converse; the two rows assert it directly.

The record names count 43 properties in ≈35 records (as the closed extension's 25 records do). Secondary
properties worth adding where the Lean is free: R₀ never †, Alexandrov iff (exists), countable iff (exists),
indiscrete iff, hereditarily connected iff.

### 3.2 Fortissimo spaces (`fortissimo-spaces`)

- Parameters: a set X; the space is X with a new point p, the points of X isolated and the open
  neighbourhoods of p the cocountable sets containing it (the one-point Lindelöfication of a discrete
  space). Lean: binders `(X : Type u)`, space `TopologyByExample.Fortissimo X` (new: `Option X` with the
  topology; a structure mirroring `OnePoint` and our extensions).
- Condition `uncountable` (`Uncountable X`, property `~countable`). For countable X the space is discrete
  (nothing new); the description says so.
- Member `fortissimo-uncountable` [uncountable], witness `ℝ`, example "the real line with one point added",
  π-Base S22, S155, S157 (each satisfies the hypothesis; the rows agree [tool]), book #25.
- Values [uncountable]: as §1.3. Results: every countable set not containing p is closed and discrete;
  convergent sequences are eventually constant (p is not the limit of an injective sequence); compact sets are
  finite; the product with ω + 1 is the Dieudonné plank (batch 3, not a result now).

### 3.3 Lines with several origins (`lines-with-origins`)

- Parameters: a set I of origins with at least two elements; the space is ℝ with 0 replaced by one origin
  0ᵢ for each i ∈ I, a neighbourhood of 0ᵢ being (U ∖ {0}) ∪ {0ᵢ} for U a Euclidean neighbourhood of 0.
  Lean: binders `(I : Type u)`, space `TopologyByExample.LineWithOrigins I`: the quotient of ℝ × I (I
  discrete) identifying (x, i) and (x, j) for x ≠ 0, with the quotient topology (Mathlib `Quotient`
  topology); or a direct definition on `{x : ℝ // x ≠ 0} ⊕ I` if the quotient API proves awkward.
- Conditions: `nontrivial` (`Nontrivial I`, the defining requirement: every member needs it), `finite`,
  `countable`, `infinite` (`~finite`), `uncountable` (`~countable`, implies `infinite`), with `implies`.
- Members: `line-two-origins` [finite, nontrivial] witness `Bool` (S83); `line-countably-many-origins`
  [countable, infinite] witness `ℕ` (S84); `line-uncountably-many-origins` [uncountable] witness `ℝ` (S85).
  (Three distinct rows [tool]: locally relatively compact and paracompact only for finitely many origins;
  second countable only for countably many.)
- Values: §1.3. Results: every two origins have no disjoint neighbourhoods but each is closed (a T₁ space
  that is not Hausdorff, locally homeomorphic to ℝ); the line with two origins is a non-Hausdorff manifold;
  removing all origins but one gives ℝ.

### 3.4 Subspaces: no mechanism yet

Batch 2 has ten rows that are subspaces (nine plane subsets and the deleted plank), and all their
hereditary values come free from Mathlib's subtype instances (metrizable, T₀–T₃½, first and second
countable) or from one-line embedding lemmas the content already has as general theorems (`subspace-t2`,
`subspace-metrizable`, ...). The real work in each is non-hereditary (compactness, connectedness, local
connectedness). A `subspace` operator would need a named subset as an argument, which the construction
schema cannot express; transfer theorems for hereditary properties would save at most two or three cells
per row, each a one-line instance. **Recommendation: no subspace mechanism in batch 2**; ad hoc Lean
subtypes with the hereditary values as `lean: instance` or one-line lemmas, citing the existing general
embedding theorems in the proofs. Revisit in batch 3, where about fifteen subspaces arrive (deleted planks,
the Thomas plank, the rational tangent disc, more brooms and fans): if the hereditary cells then dominate,
the least mechanism is a `subspace` operator of arity 1 whose argument is the ambient space and whose rows
name the subset in Lean only (`lean: "{arg1}"`-style templates cannot carry the subset, so the record would
need a per-space Lean type), with `all-implies` transfers for the hereditary properties; I expect it not to
pay, since the hereditary cells are instances.

### 3.5 Not now

- **Alexandroff duplicate**: no source space of this batch is one (the Alexandroff double circle is in
  neither source); batch 3 with the double arrow family if wanted.
- **Quotients** (the cone, the wedge, the bouquet of circles, ℝP², the long circle, glued fortissimo): base
  spaces when they come; not an operator.
- **Arbitrary powers** ([0, 1]^𝔠, ω^𝔠): batch 4, as planned.

## 4. Own theory per page

Two to four results per page; **e/m/h** easy/medium/hard, **skip** not now.

| page | results | status |
|---|---|---|
| compact complement | the closed sets are the Euclidean compact sets and ℝ e; every continuous map to a Hausdorff space is constant e (hyperconnected); a sequence that leaves every bounded set converges to every point m | |
| fortissimo | §3.2 results e | |
| modified Fort | the two special points have no disjoint neighbourhoods, so T₁ but not Hausdorff e; each special point with ℝ is the uncountable Fort space e | |
| overlapping interval | every nonempty open set contains 0 e; coarser than the Euclidean topology on [−1, 1] e | |
| interlocking interval | the points of each (n, n + 1) are topologically indistinguishable e; each Sₙ is the minimal neighbourhood of its points in (n, n + 1) e | |
| divisor topology | the closure of {n} is the set of multiples of n e; the isolated points are exactly the primes e | |
| Khalimsky line | homeomorphic to ℝ with each (i, i + 1) collapsed to a point m; every finite interval is path connected (a digital line) e; connected but removing any point disconnects it e–m | |
| pseudocircle | the quotient of the circle collapsing the two open half circles m; its fundamental group is ℤ skip (McCord's theorem) | |
| poset with two zeros | the subspace without −1 is not normal e | |
| Appert | every compact set is finite e; no injective sequence converges to 1 (a sequence's range has a subset of density 0 that a neighbourhood of 1 avoids) m | |
| single ultrafilter | a subspace of βℕ (the existing `stone-cech-naturals` page) m; no nontrivial convergent sequence e | |
| free ultrafilter topology | T₁ and hyperconnected e; convergent sequences are eventually constant e | |
| lines with origins | §3.3 results | |
| circle with two origins | the one-point compactification of the line with two origins m | |
| metric fan | homeomorphic to the filter fan description (π-Base's two definitions) m; not locally compact at its vertex e | |
| sequential fan | Fréchet–Urysohn but not first countable (the row with a fact) e; the quotient of countably many convergent sequences with their limits identified m | |
| Arens space | sequential but not Fréchet–Urysohn m | |
| long ray / open long ray / long line | every countable subset is bounded e; every continuous real function is eventually constant m–h; locally homeomorphic to ℝ (a 1-manifold that is not metrizable) m (from the path lemma); not homeomorphic to each other skip | |
| closed long ray | the one-point compactification of the long ray, and the order topology on the long ray with a top point (owned lemma) m | |
| Niemytzki plane | the x-axis is closed and discrete of size 𝔠 e; the subspace topology on the x-axis is discrete and on the open half plane Euclidean e; Tychonoff but not normal (the row) | |
| Michael line | ℚ is closed but not a Gδ m; its product with the irrationals is not normal (the constructed row's cell) | |
| M × P | the product of a paracompact Hausdorff space and a metrizable space need not be normal e (statement of the row) | |
| deleted Tychonoff plank | not normal (the existing lemma) e; every continuous real function extends to the plank h (if pseudocompactness is proved this way) | |
| sine curves | the closure of the graph is the closed curve e; the closed curve is connected but not path connected (row) | |
| Warsaw circle | path connected but not locally connected (the row); its complement in the plane has two components skip | |
| Hawaiian earring | the circles of radius 1/n converge to the origin e; not homeomorphic to the countable bouquet of circles skip (batch 3) | |
| brooms | the closed broom is the closure of the open one e | |
| prime ideal topology | homeomorphic to Spec ℤ with the Zariski topology m (optional; Mathlib has `PrimeSpectrum`) | |
| either-or | the book's definition is homeomorphic to the sum (the π-Base remark) e | |
| sums of indiscrete spaces, Sierpiński square | the Kolmogorov quotients e; the Sierpiński square is the Alexandrov topology of the diamond poset e | |
| deleted integer (on odd–even) | homeomorphic to ℤ × an indiscrete (0, 1) e | |

(The page-writing parcels may drop any "e" result that only restates a cell.)

## 5. Risks and decisions

- **D1 (owner): rows over the indiscrete member.** `odd-even` is ℕ × the two-point indiscrete space; π-Base's
  deleted integer topology (S6, #7) is ℤ × an indiscrete space of size 𝔠 and the nested interval topology
  (S44, #52) is ℕᵒᵈ-right-order × an indiscrete space of size 𝔠. They are not homeomorphic to ℕ × 2 or ℕᵒᵈ × 2,
  but every transfer theorem uses only the row of the indiscrete factor, which the member `indiscrete-pair`
  states for every nontrivial indiscrete space. Recommended: by "a row needs only a sufficient condition",
  a constructed row over a family member stands for the construction over every space the member stands
  for; S6 and #7 become cross-ids of `odd-even`, S44 and #52 of `nested-interval`, each page with a sentence
  (and an easy result) naming the source space as a product. The validator accepts several π-Base ids on any
  space; only the README's wording ("a member's row") needs a line. Alternative: own base rows with their own
  Lean types (8 direct cells each for the nested interval, a duplicate row for the deleted integer).
- **D2 (owner, small): page boundaries.** The three long-ray rows on three pages (recommended, with a space
  group), the circle with two origins as a base row (with its homeomorphism as a result), the fortissimo
  family with one member, the ultrafilter spaces at `hyperfilter ℕ` with the value lemmas proved for every
  free ultrafilter (a family later is free).
- **D3: the Michael line × irrationals, countable paracompactness.** Unknown to π-Base and the book. Sketch
  [own, unchecked]: by Ishikawa's criterion it suffices, for decreasing closed Fₙ with empty intersection, to
  find open Gₙ ⊇ Fₙ with ⋂ cl Gₙ = ∅. Let Hₙ be the Euclidean closure of Fₙ; points of ℚ × P outside Fₙ have
  Euclidean neighbourhoods missing it, so ⋂ Hₙ misses ℚ × P and O = (ℝ × P) ∖ ⋂ Hₙ is Euclidean-open
  (metrizable) and contains ℚ × P; inside O use the countable paracompactness of a metrizable space; outside
  O, use that each column {x} × P (x irrational) is clopen and metrizable; keep every Gₙ within Euclidean
  distance 1/n of Fₙ so that the column pieces cannot accumulate at rational points. The step that needs care
  is the closure of the O-part at points of the irrational columns outside O. If the sketch fails and the
  literature (Handbook ch. 9 §6 and ch. 18; Przymusiński) does not settle it, the cell is `value: unknown`
  with an open problem `michael-line-product-countable-paracompactness` (origin here, an honest
  `literature_search` sentence), and the row still publishes (an explained open cell).
- **Hard cells that may stall a page** (the grid rule makes a page all-or-nothing): the long-ray path lemma
  (three rows plus the closed long ray), the sine curve's non-path-connectedness (four rows), Niemytzki's
  complete regularity, the deleted plank's pseudocompactness, the non-normality of M × P. Each is classical
  and short on paper; the risk is Lean effort, not mathematics. Order of fallbacks: prove the lemma for the
  one row that needs least, hand back the rest.
- **The long ray's order topology** in Lean: no lexicographic-product order topology or conditionally
  complete instance in Mathlib [ML]; the parcel defines the type with `Preorder.topology` and proves
  `OrderTopology`, then either a `ConditionallyCompleteLinearOrderBot` instance (giving compact intervals and
  connectedness from Mathlib) or the path lemma directly. Our `lexicographic-product-complete` theorem (for
  the lexicographic square) may help.
- **Source errors.** Book #62 (double pointed reals, second category: the book's 0 contradicts
  `product-indiscrete-second-category` with ℝ of second category) and book #119 (the infinite broom is not
  locally compact at its vertex) are already pinned book–π-Base disagreements; expect them as content pins
  with notes. Book #119's three cells and #62's one: 4 pins. π-Base is silent on S227's local connectedness
  (ours obvious) and on S77's countable paracompactness (D3). The book bundles Hausdorff into semiregular and
  extremally disconnected: absorbed by `book_bundles`.
- **Generated-check shapes**, the lesson of batch 1: families with `Type u` parameters and `Uncountable` /
  `Finite` conditions (fortissimo, lines with origins) are like batch 1's and should be fine; new risks are
  the `hyperfilter ℕ` witness spaces (a noncomputable term inside a type), `OnePoint` of a quotient type
  (circle with two origins), subtypes of `OnePoint OmegaOne × OnePoint ℕ` and of `ℝ × ℝ` given by set-builder
  expressions (the generator pastes the type into `example` statements: keep each as a named `def` with its
  topology, never a long set-builder in the YAML). Every parcel runs the real generator on a scratch copy.
- **Universe**: `OmegaOne` is in `Type`; the long ray `OmegaOne ×ₗ Set.Ico (0 : ℝ) 1` is in `Type`. Fine.
- **Staging gap**: `staging/theory/` carries properties and theorems only, not operators
  (`staging.THEORY_KINDS`); the two open-extension rows cannot be checked against a staged operator. Parcel R
  adds `operators/` to the staged theory.
- **Estimates** of difficulty are mine.

## 6. Parcels

Files in `parcels/`. Size as in batch 1 (small ≈ a few easy proofs; medium ≈ a page of new mathematics or
many easy proofs; large ≈ a family or a hard lemma).

| parcel | content | rows | size | needs | starts |
|---|---|---|---|---|---|
| R `staged-operators` | `operators/` in staged theory | – | small | – | at once |
| T1 `open-extension` | operator record, ≈35 transfer theorems, Lean lemmas | – | medium–large | R (to stage the operator) | at once |
| T2 `transfers` | discrete-factor and indiscrete-factor products; three OPC transfers | – | medium | – | at once |
| T3 `implications` | T523, T439, T522, T643, T557 (T548, T671 optional) | – | medium | – | at once |
| S1 `sums` | either-or, point + indiscrete pair, two indiscrete pairs, point + Sierpiński, ℝ + point | 5 | small | – | at once |
| S2 `products` | ℝ × ℕ, ℚ × D(𝔠), right-order ℝ × D(𝔠), ℕ × Sierpiński, Sierpiński², double pointed reals, nested interval; deleted integer cross-id | 7 (+1 xid) | small–medium | T2 (records), D1 | at once |
| S3 `extensions` | prime ideal topology, closed extension of the indiscrete pair, the two open extensions, OPC(ℚ)² | 5 | small–medium | T1, R | after T1's records exist (Lean at once) |
| S4 `fort-like` | fortissimo family, modified Fort space | 2 | medium | T3 (T643 optional) | at once |
| S5 `coarse-topologies-on-r` | compact complement, overlapping interval, interlocking interval | 3 | medium | – | at once |
| S6 `alexandrov-spaces` | divisor topology, Khalimsky line, pseudocircle, poset with two zeros | 4 | medium | – | at once |
| S7 `ultrafilters-appert` | single ultrafilter, free ultrafilter topology, Appert space | 3 | medium | – | at once |
| S8 `fans` | metric fan, sequential fan, Arens space, and the OPCs of the fan and the sequential fan and of the Arens–Fort space | 6 | medium–large | T2 (OPC countable), T3 (T439, T643) | at once |
| S9 `lines-with-origins` | the family (3 members), circle with two origins | 4 | medium–large | – | at once |
| S10 `long-ray` | long ray, open long ray, long line, closed long ray | 4 | large (hard lemma) | T2 (OPC transfers), T3 (T522, T523) | at once |
| S11 `niemytzki` | Niemytzki plane | 1 | medium–large | – | at once |
| S12 `michael-line` | Michael line, M × P (with D3) | 2 | large | – | at once |
| S13 `deleted-plank` | deleted Tychonoff plank | 1 | medium | – | at once |
| S14 `sine-curves` | three sine curves, Warsaw circle | 4 | large (hard lemma) | – | at once |
| S15 `brooms-earring` | infinite broom, closed infinite broom, Hawaiian earring | 3 | medium | – | at once |
| X `book-aliases` | #31, #102, #58, #59, #135 cross-ids and sentences | – | small | – | at once |
| I `integration` | promotion, Lean moves, generated files, pins, conditions, docs, prose, checks | – | large | all | last, serial |

Each lemma has one owner: the open extension's API and transfers: T1; product and OPC transfers: T2; the
implications: T3; `Fortissimo`: S4; `LineWithOrigins`: S9; the long-ray type and path lemma and `OnePoint L
≃ₜ WithTop L` for it: S10; the sine-curve not-path-connected and not-locally-connected lemmas: S14 (S14's
Warsaw circle reuses them; S15 may cite them by name and state them as hypotheses until they exist).

## 7. Left for batch 3, and why

- **Planks and their relatives** (Dieudonné S191, deleted Dieudonné S87 #89, Alexandroff plank S81 #88,
  Thomas plank S91 #93): each needs a non-normality or countable paracompactness argument and D1's answer;
  together they make a coherent parcel group.
- **Refinements of ℝ and the plane** (#66–#70 rational/irrational extensions, telophase S65 #73, modified
  telophase S192, double origin plane S66 #74, rational extension of the plane S64 #72, deleted diameter and
  radius, half-disc, irregular lattice S71 #79, Arens and simplified Arens squares S72 #80, S73 #81, B.
  Scott's square S80, rational tangent disc S75 #83 (a subspace of this batch's Niemytzki plane), strong
  parallel line, concentric circles, radial metric/interval/plane, post office metric, butterfly space,
  countable complement extension S55 #63, deleted sequence of intervals S206, ℝ with a cocountable point S140,
  everywhere doubled line S86): the plan's batch 3, many with Urysohn/semiregular cells the book gets wrong.
- **The rest of the continua** (integer broom, nested angles and rectangles, infinite cage, wheels, Knaster–
  Kuratowski fans, the countable bouquet of circles, ℝP², the long circle S196, the altered long ray S40
  #47): after the sine-curve and long-ray lemmas of this batch exist.
- **Ordinal oddities** (ω₁ + 1 with its endpoint doubled S37, ω₁ + 1 + ω* S141, the joins S195, S211, the
  closed-ray topologies S150, S220 as a small family of upper set topologies of linear orders): cheap but
  need T806 or new order facts; a natural small batch-3 parcel.
- **Countable connected Hausdorff spaces** (Golomb S52 #60, prime integer S53 #61, irrational slope S67
  #75, Roy's and Gustin's spaces): number-theoretic or combinatorial connectedness proofs, all of the same
  flavour; the countable-T₁ path theorem exists, so the rows are a few hard cells each. One parcel group in
  batch 3 or 4.
- **The strong ultrafilter topology** (S110 #113), Katětov's subspace (S216): need more of βℕ.
- **Everything of plan batches 4–5** (powers, Helly, box products, corkscrews, CH spaces) as planned.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
