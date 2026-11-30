# Grid completion, batch 3: rows, theory, families, own theory, risks

Research note by an AI agent (Claude), 2026-11-30, for the coordinator and the owner. Planning only:
nothing outside `notes/grid-completion/batch-3/` was changed, nothing was committed. It follows
`notes/grid-completion/plan.md` (§5.2) and the model of `../batch-2/research.md`, whose "left for batch 3"
list (§7 there) it works through.

Tags: **[tool]** computed with the package's own derivation engine (`remaining`, and `data/rows.py`);
**[ML]** checked in Mathlib at the pin (grep of `lean/.lake/packages/mathlib`); **[πB]** the pinned
π-Base snapshot; **[SS]** the book (chart layer, crosswalk); **[own]** my argument, unverified until
formalised; **[est]** estimate. Structural claims (X is a product / extension / compactification / subspace
of Y; X is homeomorphic to Z) are marked **verified** (with how) or **expected** (to be checked first by
the parcel). Batch 2's lesson stands: its planning errors were as common as the sources' errors, so every
expected value below is a claim, and so are the sources' values.

Files beside this note:

- `parcels/*.md`: the parcel briefs (§6).
- `data/rows.py`: the analysis (one-off, untested; run from the repository root). It loads the content, adds
  in memory two secondary properties and the candidate theorems of §2, then the batch's 59 rows with the
  values asserted in §1.3 (base rows, then the two constructed rows), derives every row with the content's own
  engine and compares each cell with the sources' prediction. Options `--no-cand`, `--no-tx`,
  `drop=<theorem id prefix>`, `--broom-construction` (the integer broom as an open extension, §1.1),
  `--write`. `data/table.md` and `data/rows.json` were written with `--write drop=c-dowker` (Dowker's
  theorem settles nothing here that another derivation does not, §2, so leaving it out keeps the table's
  marks honest).

## Summary

1. **Sources covered: 59 π-Base spaces and 38 book examples** (#47, 60, 61, 63, 66–70, 72–81, 83, 88, 89, 93,
   96, 97, 100, 101, 113, 115, 121–123, 128, 129, 132, 139–141; every book example among them maps to one of
   the 59). They give **59 new grid rows on 58 new pages**:
   - **2 constructed rows** over rows we have: the Dieudonné plank (product of the uncountable fortissimo
     member and ω + 1) and the long circle (one-point compactification of the open long ray);
   - **2 members of one new family** (closed-ray topologies, the Alexandrov topologies of linear orders, on
     ℚ ∩ [0, 1] and on ω₁);
   - **55 base rows**, of which 10 are subtypes of a type we or Mathlib have (the deleted Dieudonné and Thomas
     planks, the rational tangent disc in the Niemytzki plane, Katětov's space in βℕ, four plane and space
     continua, the two Knaster–Kuratowski fans), two are quotients Mathlib already topologises (ℝP² as
     `Projectivization`, ℝ/ℤ as a `Quotient`), and 43 are new definitions.
   No source space collapses into an existing row: nine have the **same predicted row** as a row we have
   (§1.1, "same row") but none is homeomorphic to it, and none needs an axiom beyond ZFC.
2. **Cells.** 59 × 44 = **2,596 cells** [tool]: **400 asserted** (394 on base rows, 6 on the two constructed
   rows), **56 by transfer theorems**, **28 through the candidate implications of §2**, 2,112 by the existing
   implications; plus **75 secondary facts**. All 2,596 are settled with the theory of §2, and every value
   agrees with the sources wherever they agree with each other, except the four book chart errors of §5.
   Distinct direct proofs ≈ 470 (main and secondary): **≈45 Mathlib instances or one-liners, ≈280 easy,
   ≈125 medium, ≈20 hard** (§1.4).
3. **23 cells are unknown to both sources**, all settled here by an expected value with an argument (§1.5);
   one of them (the radial plane's second category) may resist and end as an open cell.
4. **Missing theory, ranked** (§2). Little is missing: this batch is dominated by direct values, not by theory
   gaps. Two new secondary properties with their implications (**submetrizable** ⇒ functionally Hausdorff, 11
   rows; **a closed discrete subset of size 𝔠**, with Jones's lemma restated as two implications, 8 rows); three
   product transfers (Lindelöf × compact, and Lindelöf and extremal disconnectedness of a product pass to the
   factors: the Dieudonné plank); linearly orderable ∧ countably compact ⇒ sequentially compact (π-Base
   T488); **Dowker's theorem** perfectly normal ⇒ countably paracompact (settles nothing here but is the only
   implication between single properties that π-Base proves and we lack); the forward direction of the open
   extension's second-category transfer without nonemptiness (the small item batch 2 left); and a general theorem,
   a metrizable union of two completely metrizable subspaces is completely metrizable. Several general
   theorems cited by proofs, each owned by the space parcel that needs it (deleted products are not normal; a
   collapsed closed set of a metrizable space; refinements that keep closures of open sets keep connectedness).
5. **Sources.** Expected pins: book #80 Urysohn (the Arens square is not Urysohn; known, pinned book–π-Base
   disagreement), book #115 locally compact ×3 (the nested rectangles are a closed subset of the plane, so the
   book's "no" is wrong), book #122 and #123 locally compact ×3 each (the nested angles and the infinite cage are
   not locally compact at their apex points; the book's "yes" is wrong): **10 pins**, all already pinned as
   book–π-Base disagreements. No π-Base value is expected to be wrong.
6. **Parcels** (§6): 2 theory parcels, 16 space parcels, 1 integration parcel (19). All 18 non-integration parcels
   start at once; S1's one constructed row waits for T2's staged records, and the rows that record T1's new facts
   assert the main values directly until T1 stages its two property records (its first task).
7. **Left for batch 4** (§7): 46 source spaces (the uncountable powers and products with them, the
   corkscrews, the CH spaces, the remaining countable connected spaces, and the research-level tail); with them
   the import ends at about **230 rows**.

## 0. Method

For each of the 116 source spaces not yet imported I read π-Base's description (and the book's crosswalk
entry), ran `remaining --all --format json` (predicted rows, greedy suggestions, necessarily direct cells, theory
gaps) and compared every predicted row with the 126 rows we have. I chose the batch (§1.1, §7), then built
`data/rows.py`: the content plus the proposed theory (§2) plus the batch's rows with an asserted set for each,
derived by the content's own engine. Every row is fully determined and agrees with every source prediction
[tool], except the book's four locally-compact errors (§5). The asserted sets start from `remaining`'s greedy
suggestion and are edited to the natural facts; where the sources are silent I reasoned the value out (§1.5),
and twice that reasoning overturned the greedy suggestion (the Alexandroff plank is pseudocompact; the integer
broom is not semiregular). A parcel may substitute an equivalent set: `remaining <id>` on its staged row is the
arbiter.

What is verified versus expected:
- Rows, derivations, agreement with the sources: [tool], conditional on §2 landing and on each asserted value
  being true.
- Asserted values: from π-Base's prediction (a claim) or, where the sources are silent, from my argument [own].
- Structural claims: marked one by one in §1.1.
- Lean types: Mathlib names checked by grep [ML] (`Projectivization.instTopologicalSpace` in
  `Mathlib/Topology/Algebra/Projectivization.lean`; `Topology.WithUpperSet`; `Ultrafilter.topologicalSpace`;
  `OnePoint`; `IsGδ.isCompletelyMetrizableSpace`, `IsOpen.isCompletelyMetrizableSpace`; Tychonoff for `Pi`;
  `Mathlib/Topology/CWComplex/`). **No** submetrizable, pseudocompact, countably paracompact, Dowker, Jones,
  Golomb/Kirch, Knaster–Kuratowski, product-Lindelöf-with-compact in Mathlib. Not compiled.
- Difficulty: [est], informed by batches 1 and 2.

## 1. The rows

### 1.1 Pages, rows, Lean types and sources

"Kind": **B** base, new definition; **Bs** base, a subtype of a type we or Mathlib have; **Bq** base, a quotient;
**M** family member; **C** constructed. Ids are proposals.

**Constructed rows.**

| row id | construction | sources | structural claim |
|---|---|---|---|
| `dieudonne-plank` | product(fortissimo-uncountable, countable-successor-ordinal) | S191 / – | **verified**: π-Base defines S191 as the product of S155 (fortissimo of size ℵ₁) and S20 (ω + 1 as the countable Fort space); S155 is on `fortissimo-uncountable`'s cross-ids, S20 on `countable-successor-ordinal`'s. By the batch-2 rule the row stands for the product over every uncountable fortissimo space |
| `long-circle` | one-point-compactification(open-long-ray) | S196 / – | **verified** (standard argument, to be done in Lean): π-Base's long circle is the closed long ray with its two ends identified; that quotient is compact Hausdorff, and a compact Hausdorff space is the one-point compactification of the complement of any non-isolated point, here the open long ray. The parcel proves `OnePoint OpenLongRay ≃ₜ` its own model, or takes `OnePoint OpenLongRay` as the definition and proves π-Base's description as a result |

**The new family: closed-ray topologies (`closed-ray-topologies`).** The Alexandrov ("closed-ray") topology of a
linear order X: the open sets are the upper sets. Lean: binders `(X : Type u) [LinearOrder X]`, space
`Topology.WithUpperSet X` [ML]. Members:

| member | hypothesis (proposal: mirror the matching right-order member's) | witness | sources | same row as |
|---|---|---|---|---|
| `closed-ray-bounded-rationals` | as `right-order-bounded-real`'s (least and greatest element, not conversely well-ordered, embeds in ℝ) | `Set.Icc (0 : ℚ) 1` | S150 | `right-order-bounded-real` |
| `closed-ray-omega-one` | as `right-order-omega-one`'s | `OmegaOne` | S220 | `right-order-omega-one` |

**Verified** that these are new spaces: the specialisation order of either topology is the order itself, so a
homeomorphism between the two topologies on X would be an order automorphism of X, which carries open rays to open
rays; [x, →) is an open set of the closed-ray topology that is not a union of open rays when x has no immediate
predecessor (ℚ ∩ [0, 1] at any x > 0; ω₁ at a limit ordinal). Same rows as the right-order members [tool]: separate
pages, no claim either way in the descriptions beyond what a result proves.

**Base rows.** Sources π-Base / book. Lean type: a proposal; "def" = a new `def` with its topology (a named
`def`, never a long set-builder in the YAML).

| row id | kind | Lean type (proposal) | sources | structural claims; same-row notes |
|---|---|---|---|---|
| **planks** | | | | |
| `deleted-dieudonne-plank` | Bs | subtype of `Fortissimo OmegaOne × OnePoint ℕ` (or the member's witness ℝ; the row does not depend on it) without the corner | S87 / #89 | **verified** (definition): `dieudonne-plank` minus its corner |
| `thomas-plank` | Bs | subtype of `OnePoint (WithDiscreteTopology ℝ) × OnePoint ℕ` (the uncountable Fort space × ω + 1) without the corner | S91 / #93 | **verified** [own, agrees with π-Base]: row i ≥ 1 of the book's plank is a Fort space on [0, 1) with point 0, each column {(x, 0)} ∪ {(x, 1/n)} is a convergent sequence, and the neighbourhoods match those of the product without its corner |
| `alexandroff-plank` | B | def: synonym of `OnePoint OmegaOne × Set.Icc (-1 : ℝ) 1` with the product topology refined at (ω₁, 0) | S81 / #88 | |
| **refinements of the real line** | | | | |
| `countable-complement-extension` | B | def: synonym of ℝ, topology `instTopologicalSpaceReal ⊓ cocountable` (the join, in Mathlib's order the infimum) | S55 / #63 | |
| `indiscrete-rational-extension`, `indiscrete-irrational-extension` | B | one def `IndiscreteExtension (D : Set ℝ)`: Euclidean open sets and the D ∩ U generate; at ℚ and at ℚᶜ | S58 / #66, S59 / #67 | one Lean definition, two pages (decision D2) |
| `pointed-rational-extension`, `pointed-irrational-extension` | B | one def `PointedExtension (D : Set ℝ)`: the sets {x} ∪ (D ∩ U), x ∈ U Euclidean open, generate; at ℚ and at ℚᶜ | S60 / #68, S61 / #69 | |
| `discrete-rational-extension` | B | def: Euclidean open sets and all subsets of ℚ generate | S62 / #70 | same row as `baire-space`; not homeomorphic (it has isolated points; ℕ^ℕ has none). The discrete *irrational* extension (#71) is the Michael line, which we have |
| `rational-extension-plane` | B | def on ℝ²: points of ℚ² open, {x} ∪ (ℚ² ∩ U) | S64 / #72 | |
| `deleted-sequence-of-intervals` | B | def: Euclidean open sets and ℝ ∖ A generate, A = ⋃ [1/(2n+1), 1/(2n)] | S206 / – | |
| `reals-cocountable-point` | B | def: `Option ℝ`, ℝ open with its topology, neighbourhoods of the new point U ∪ {∞}, U Euclidean open and cocountable | S140 / – | |
| **doubled points** | | | | |
| `telophase` | B | def: [0, 1] with 1 doubled | S65 / #73 | same row as `circle-two-origins`; not homeomorphic (removing an interior point disconnects the telophase space and no point disconnects the circle with two origins) |
| `modified-telophase` | B | def per π-Base | S192 / – | |
| `omega-one-plus-one-doubled-endpoint` | B | def: `Option (OnePoint OmegaOne)`, the new point with neighbourhoods (β, ω₁) ∪ {ω₁′} | S37 / – | same row as `modified-fort`; not homeomorphic (the modified Fort space has two non-isolated points, this one uncountably many) |
| `everywhere-doubled-line` | B | def: ℝ × Bool per π-Base's basic sets | S86 / – | same row as `line-uncountably-many-origins`; not homeomorphic (no proof needed: the descriptions must not claim it) |
| `double-origin-plane` | B | def per the book | S66 / #74 | |
| **plane topologies with special neighbourhoods** | | | | |
| `deleted-diameter`, `deleted-radius`, `half-disc`, `radial-plane` | B | defs on ℝ² (half-disc: the closed upper half-plane) by neighbourhood bases | S68 / #76, S69 / #77, S70 / #78, S175 / – | |
| `rational-tangent-disc` | Bs | subtype of the Niemytzki type: open half-plane ∪ rational axis points | S75 / #83 | **verified** (definition): a subspace of `niemytzki-plane` |
| `butterfly-space` | B | def per π-Base (the butterfly neighbourhoods of its Example 12.1 reference; Engelking Exercise 3.1.I has a variant) | S143 / – | |
| **Arens squares and countable non-regular Hausdorff spaces** | | | | |
| `irregular-lattice`, `arens-square`, `simplified-arens-square`, `scott-arens-square`, `minimal-hausdorff` | B | defs per π-Base (countable sets with neighbourhood bases; the simplified square on (0, 1)² ∪ 2 points) | S71 / #79, S72 / #80, S73 / #81, S80 / –, S98 / #100 | Scott's square is π-Base's repair of the Arens square (book error #80) |
| **hedgehogs and wedges** | | | | |
| `post-office-metric` | B | ℝ with the post office metric d(x, y) = ‖x‖ + ‖y‖ | S133 / #139 | π-Base: unique up to homeomorphism by its conditions; book's ℝⁿ versions are all one space (one page) |
| `radial-metric` | B | ℝ² with the radial metric | S134 / #140 | same row as `wheel-without-hub`; no claim either way |
| `radial-interval` | B | def on ℝ² by the book's basis | S135 / #141 | **expected** [πB]: homeomorphic to the wedge of 𝔠 lines (ℝ × D(𝔠) with {0} × D(𝔠) collapsed); a result if S8 uses the quotient lemma of §2 |
| `wheel-without-hub` | B | def on the punctured closed disc | S129 / #132 | |
| `countable-bouquet-of-circles` | Bq | `Quotient` of ℝ by the setoid identifying ℤ | S139 / – | **expected** [πB]: homeomorphic to the wedge of countably many circles; not homeomorphic to the Hawaiian earring (π-Base; don't claim it without a proof) |
| **plane and space continua** | | | | |
| `nested-rectangles`, `nested-angles`, `wheel-detached-spokes` | Bs | subtypes of ℝ × ℝ (as batch 2's continua) | S112 / #115, S119 / #122, S228 / – | |
| `infinite-cage` | Bs | subtype of ℝ³ | S120 / #123 | |
| `integer-broom` | B | def per the book: the origin's only neighbourhood is the whole space | S118 / #121 | **expected** [own]: the open extension of (right-order ℕ) × (ω + 1). As a constructed row it needs that product as an extra row no source lists, and 6 direct cells against 9 as a base row [tool, `--broom-construction`]: base row; the homeomorphism is an optional result |
| `knaster-kuratowski-fan`, `punctured-knaster-kuratowski-fan` | Bs | subtypes of ℝ × ℝ | S125 / #128, S126 / #129 | the punctured fan is the fan minus its apex (definition) |
| **manifolds and long spaces** | | | | |
| `real-projective-plane` | Bq | `ℙ ℝ (EuclideanSpace ℝ (Fin 3))` with `Projectivization.instTopologicalSpace` [ML] | S168 / – | **expected**: homeomorphic to π-Base's S²/± (standard). Same row as `sphere`, `circle`, `torus`, `unit-interval`, `hilbert-cube`, `hawaiian-earring`; no non-homeomorphism claimed |
| `altered-long-ray` | B | def: `Option LongRay` with π-Base's neighbourhoods of the new point | S40 / #47 | |
| **compact squares and two-line spaces** | | | | |
| `alexandroff-square`, `concentric-circles`, `strong-parallel-line` | B | defs per the book | S99 / #101, S95 / #97, S94 / #96 | |
| **orders** | | | | |
| `omega-one-plus-one-plus-reverse-omega` | B | the order topology on `WithTop OmegaOne ⊕ₗ ℕᵒᵈ` | S141 / – | same row as `omega-one-plus-one` and `fort-uncountable`; not homeomorphic to either (easy: its point after ω₁ is a sequence limit with no countable base, which no point of [0, ω₁] is; the Fort space has one non-isolated point, this space uncountably many) |
| `cofinite-left-ray-omega-one` | B | def: synonym of `OmegaOne`, the join of the cofinite and left-ray topologies | S195 / – | |
| **countable connected Hausdorff spaces** | | | | |
| `golomb-space`, `kirch-space`, `irrational-slope` | B | defs: `ℕ+` with the arithmetic-progression bases; ℚ × ℚ≥0 with θ = √3 (Bing's original) | S52 / #60, S53 / #61, S67 / #75 | |
| **ultrafilters** | | | | |
| `strong-ultrafilter` | B | def: `ℕ ⊕ {F : Ultrafilter ℕ // free}` with generated topology | S110 / #113 | |
| `katetov-subspace` | Bs | subtype of `Ultrafilter ℕ` (the `stone-cech-naturals` type) | S216 / – | **verified** (definition) |
| **small non-Hausdorff spaces** | | | | |
| `two-limit-lattice` | B | def: `Option (Option (ℕ × ℕ))`-like, π-Base S185's actual space (ω² with two points, one with neighbourhoods containing all but finitely many columns, the other all but finitely many rows) | S185 / – | π-Base calls it the OPC of the metric fan, which it is not (our pinned upstream correction); same predicted row as no row of ours (nearest `two-limit-sequence`, 1 cell) |
| `fortissimo-sierpinski` | B | def per π-Base (size ℵ₁: `Option OmegaOne`-like with two distinguished points) | S226 / – | **expected** [πB]: the fortissimo space and Sierpiński space glued at their limit points |
| `converging-sequence-non-hausdorff` | B | def: `Option (OnePoint SequentialFan × ℕ)` with π-Base's neighbourhoods | S186 / – | **expected** [own]: the one-point compactification of (opc-sequential-fan) × ℕ (a base row: the construction needs an extra row). Same row as `opc-sequential-fan`; not homeomorphic (that space has two non-isolated points, this one infinitely many) |

**Collapses not taken, and why.** None of the 59 source spaces is homeomorphic to a row we have, as far as I
can see; the nine "same row" pairs above are different spaces with equal rows, as the owner's rule allows (two
pages). Within the batch, `radial-metric` and `wheel-without-hub` have equal rows; I do not know whether they are
homeomorphic, and the parcel (S8) should look: if they are, one page. The rational and irrational extensions
could be families (decision D2, §5): I recommend separate pages over one parametrised Lean definition each.

### 1.2 The rows (44 values each)

Columns in `property-order`. `+` has, `−` lacks; suffix `a` asserted on the row, `x` from a transfer theorem,
`c` derived through a candidate implication of §2 (shown when the derivation chosen goes through it), none:
derived by the existing implications. From `data/table.md`.

| row | T₀ | T₁ | T₂ | T₂½ | Reg | CR | Nor | CN | PN | 1C | 2C | Sep | Lin | Met | K | σK | CC | SK | WLC | Con | PC | LC | LPC₁ | TD | TS | ZD | FH | SR | ccc | Pa | CPa | CM | 2Ca | LPC | PsK | LRC | σLC | HC | UC | SC | TPD | Sc | ED | Dis |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| deleted-dieudonne-plank | + | + | + | + | + | + | −a | − | − | − | − | − | − | − | − | − | − | − | −a | − | − | − | − | + | + | +a | + | + | −a | − | −a | − | + | − | −a | − | − | − | − | − | + | +a | − | − |
| thomas-plank | + | + | + | + | + | + | −a | − | − | −a | − | − | − | − | − | − | − | − | +a | − | − | − | − | + | +a | + | + | + | −a | − | −a | − | + | − | −a | + | − | − | − | − | + | +a | − | − |
| alexandroff-plank | + | + | + | + | −a | − | − | − | − | −a | − | − | −a | − | − | − | −a | − | − | −a | − | −a | − | − | − | − | +a | +a | −a | − | −a | − | +a | − | +a | − | − | − | − | − | −a | − | − | − |
| countable-complement-extension | + | + | + | + | − | − | − | − | − | − | − | −a | +a | − | − | − | − | − | − | +a | − | +a | − | − | − | − | +c | −a | +a | − | − | − | + | − | −a | − | − | − | − | − | + | − | − | − |
| indiscrete-rational-extension | + | + | + | + | − | − | − | − | − | + | +a | + | + | − | − | −a | − | − | − | +a | − | −a | − | − | − | − | +c | −a | + | − | − | − | −a | − | −a | − | − | − | − | − | +a | − | − | − |
| indiscrete-irrational-extension | + | + | + | + | − | − | − | − | − | + | +a | + | + | − | − | −a | − | − | − | +a | − | −a | − | − | − | − | +c | −a | + | − | − | − | + | − | −a | − | − | − | − | − | +a | − | − | − |
| pointed-rational-extension | + | + | + | + | − | − | −c | − | − | +a | − | +a | − | − | − | − | − | − | − | +a | − | −a | − | − | − | − | +c | −a | + | − | −c | − | −a | − | −a | − | − | − | − | − | +a | − | − | − |
| pointed-irrational-extension | + | + | + | + | − | − | − | − | − | + | +a | + | + | − | − | −a | − | − | − | +a | − | −a | − | − | − | − | +c | −a | + | − | − | − | + | − | −a | − | − | − | − | − | +a | − | − | − |
| discrete-rational-extension | + | + | + | + | + | + | + | + | + | + | +a | + | + | + | − | −a | − | − | − | − | − | − | − | + | + | +a | + | + | + | + | + | +a | + | − | − | − | − | − | − | − | + | − | − | − |
| deleted-sequence-of-intervals | + | + | + | + | − | − | − | − | − | + | +a | + | + | − | − | +a | − | − | − | +a | −a | −a | − | − | − | − | +c | +a | + | − | −a | − | + | − | −a | − | − | − | − | − | −a | − | − | − |
| reals-cocountable-point | + | +a | −a | − | − | − | − | − | − | − | − | +a | + | − | − | +a | − | − | −a | + | −a | +a | − | − | − | − | − | −a | + | − | −a | − | + | − | + | − | − | −a | − | +a | −a | − | − | − |
| telophase | + | +a | − | − | − | − | − | − | − | + | +a | + | + | − | +a | + | + | + | + | + | +a | + | +a | − | − | − | − | −a | + | + | + | − | + | + | + | + | + | − | − | −a | − | − | − | − |
| modified-telophase | + | +a | − | − | − | − | − | − | − | + | +a | + | + | − | +a | + | + | + | + | +a | −a | −a | − | − | − | − | − | −a | + | + | + | − | + | + | + | + | + | − | − | −a | −a | − | − | − |
| omega-one-plus-one-doubled-endpoint | + | + | − | − | − | − | − | − | − | − | − | − | + | − | +a | + | + | +a | + | − | − | − | − | +a | − | − | − | −a | −a | + | + | − | + | + | + | + | + | − | − | − | + | +a | −a | − |
| everywhere-doubled-line | + | +a | − | − | − | − | −c | − | − | +a | − | +a | − | − | − | − | − | − | + | + | +a | + | +a | − | − | − | − | −a | + | − | −c | − | + | − | −a | −a | − | − | − | − | − | − | − | − |
| double-origin-plane | + | + | +a | −a | − | − | − | − | − | + | +a | + | + | − | − | +a | − | − | − | + | +a | + | +a | − | − | − | − | +a | + | − | − | − | + | − | −a | − | − | − | − | − | − | − | − | − |
| deleted-diameter | + | + | + | + | − | − | −c | − | − | +a | − | +a | − | − | − | − | − | − | − | + | +a | + | +a | − | − | − | +c | −a | + | − | −c | − | + | − | −a | − | − | − | − | − | − | − | − | − |
| deleted-radius | + | + | + | + | − | − | − | − | − | +a | −a | +a | + | − | − | −a | − | − | − | + | +a | + | +a | − | − | − | +c | −a | + | − | − | − | + | − | −a | − | − | − | − | − | − | − | − | − |
| half-disc | + | + | + | + | − | − | −c | − | − | +a | − | +a | − | − | − | − | − | − | − | + | +a | + | +a | − | − | − | +c | −a | + | − | −c | − | + | − | −a | − | − | − | − | − | − | − | − | − |
| rational-tangent-disc | + | + | + | + | + | + | + | + | + | + | + | + | + | + | − | +a | − | − | −a | + | +a | + | +a | − | − | − | + | + | + | + | + | +a | + | − | − | − | − | − | − | − | − | − | − | − |
| butterfly-space | + | + | + | + | + | + | + | + | +a | +a | − | +a | + | −a | − | +a | − | − | −a | + | +a | + | +a | − | − | − | +a | + | + | + | + | − | + | − | − | − | − | − | − | − | − | − | − | − |
| radial-plane | + | + | + | + | − | − | −c | − | − | − | − | +a | − | − | − | − | − | − | − | + | +a | + | +a | − | − | − | +c | −a | + | − | −c | − | + | − | −a | − | − | − | − | − | − | − | − | − |
| rational-extension-plane | + | + | + | + | − | − | −c | − | − | +a | − | +a | − | − | − | − | − | − | − | − | − | − | − | + | −a | − | +c | −a | + | − | −c | − | + | − | −a | − | − | − | − | − | + | +a | − | − |
| irregular-lattice | + | + | + | + | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | − | − | − | − | − | + | +a | − | + | −a | + | − | − | − | + | − | −a | − | − | − | − | − | + | +a | − | − |
| arens-square | + | + | +a | −a | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | − | − | − | − | − | +a | − | − | − | +a | + | − | − | − | −a | − | −a | − | − | − | − | − | + | − | − | − |
| simplified-arens-square | + | + | +a | −a | − | − | − | − | − | + | +a | + | + | − | − | +a | − | − | − | + | +a | + | +a | − | − | − | − | +a | + | − | − | − | +a | − | −a | − | − | − | − | − | − | − | − | − |
| scott-arens-square | + | + | + | +a | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | − | − | − | − | − | +a | − | − | −a | +a | + | − | − | − | −a | − | −a | − | − | − | − | − | + | − | − | − |
| minimal-hausdorff | + | + | +a | −a | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | − | −a | − | − | − | + | − | − | − | +a | + | − | − | − | +a | − | +a | − | − | − | − | − | + | +a | − | − |
| post-office-metric | + | + | + | + | + | + | + | + | + | + | − | − | − | + | − | − | − | − | −a | − | − | − | − | + | + | +a | + | + | − | + | + | +a | + | − | − | − | − | − | − | − | + | + | − | − |
| radial-metric | + | + | + | + | + | + | + | + | + | + | − | − | − | + | − | − | − | − | −a | + | +a | + | +a | − | − | − | + | + | − | + | + | +a | + | − | − | − | − | − | − | − | − | − | − | − |
| radial-interval | + | + | + | + | + | + | + | + | +a | −a | − | − | − | − | − | − | − | − | − | + | +a | + | +a | − | − | − | +a | + | − | +a | + | − | + | − | − | − | − | − | − | − | − | − | − | − |
| wheel-without-hub | + | + | + | + | + | + | + | + | + | + | − | − | − | + | − | − | − | − | −a | + | +a | + | +a | − | − | − | + | + | − | + | + | +a | + | − | − | − | − | − | − | − | − | − | − | − |
| countable-bouquet-of-circles | + | + | + | + | + | + | + | + | +a | −a | − | +a | + | − | − | +a | − | − | − | + | +a | + | +a | − | − | − | +a | + | + | +a | + | − | + | − | −a | − | − | − | − | − | − | − | − | − |
| nested-rectangles | + | + | + | + | + | + | + | + | + | + | + | + | + | + | −a | +a | − | − | +a | −a | − | −a | − | − | − | − | + | + | + | + | + | +a | + | − | − | + | + | − | − | − | −a | − | − | − |
| nested-angles | + | + | + | + | + | + | + | + | + | + | + | + | + | + | − | +a | − | − | − | +a | −a | −a | − | − | − | − | + | + | + | + | + | +a | + | − | − | − | − | − | − | − | −a | − | − | − |
| infinite-cage | + | + | + | + | + | + | + | + | + | + | + | + | + | + | − | +a | − | − | − | +a | −a | −a | − | − | − | − | + | + | + | + | + | +a | + | − | − | − | − | − | − | − | −a | − | − | − |
| wheel-detached-spokes | + | + | + | + | + | + | + | + | + | + | + | + | + | +a | − | +a | − | − | − | +a | −a | −a | − | − | − | − | + | + | + | + | + | − | −a | − | − | − | − | − | − | − | −a | − | − | − |
| knaster-kuratowski-fan | + | + | + | + | + | + | + | + | + | + | +a | + | + | +a | − | −a | − | − | − | +a | − | −a | − | − | − | − | + | + | + | + | + | −a | + | − | − | − | − | − | − | − | +a | − | − | − |
| punctured-knaster-kuratowski-fan | + | + | + | + | + | + | + | + | + | + | +a | + | + | +a | − | −a | − | − | − | − | − | − | − | +a | −a | − | + | + | + | + | + | −a | + | − | − | − | − | − | − | − | + | − | − | − |
| real-projective-plane | + | + | + | + | + | + | + | + | + | + | + | + | + | + | +a | + | + | + | + | + | +a | + | +a | − | − | − | + | + | + | + | + | +a | + | + | + | + | + | − | − | − | − | − | − | − |
| altered-long-ray | + | + | + | + | −a | − | − | − | − | − | − | − | − | − | − | − | + | +a | − | +a | −a | −a | − | − | − | − | +a | −a | −a | − | + | − | +a | + | + | − | − | − | − | − | −a | − | − | − |
| alexandroff-square | + | + | +a | + | + | + | + | −a | − | −a | − | − | + | − | +a | + | + | +a | + | + | +a | −a | − | − | − | − | + | + | −a | + | + | − | + | + | + | + | + | − | − | − | − | − | − | − |
| concentric-circles | + | + | +a | + | + | + | + | +a | − | +a | − | − | + | − | +a | + | + | + | + | −a | − | −a | − | − | − | − | + | + | −a | + | + | − | + | + | + | + | + | − | − | − | −a | − | − | − |
| strong-parallel-line | + | + | + | + | − | − | − | − | − | +a | −a | +a | +a | − | − | −a | − | − | − | − | − | − | − | + | +a | − | + | −a | + | − | − | − | + | − | +a | − | − | − | − | − | + | −a | − | − |
| omega-one-plus-one-plus-reverse-omega | + | + | + | + | + | + | + | + | − | − | − | − | + | − | +a | + | + | +c | + | − | − | − | − | + | + | + | + | + | −a | + | + | − | + | + | + | + | + | − | − | − | + | +a | − | − |
| closed-ray-bounded-rationals | +a | − | − | − | − | − | + | + | − | + | +a | + | + | − | +a | + | + | + | + | + | + | + | + | − | − | − | − | − | + | + | + | − | + | + | + | + | + | + | + | + | − | −a | + | − |
| closed-ray-omega-one | +a | − | − | − | − | − | + | + | − | + | − | −a | + | − | +a | + | + | + | + | + | + | + | + | − | − | − | − | − | + | + | + | − | + | + | + | + | + | + | + | + | − | − | + | − |
| cofinite-left-ray-omega-one | + | + | −a | − | − | − | − | − | − | +a | − | +a | − | − | − | − | + | +a | +a | − | − | − | − | +a | − | − | − | −a | + | − | + | − | + | + | + | −a | − | − | − | − | + | +a | −a | − |
| golomb-space | + | + | +a | −a | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | − | + | − | −a | − | − | − | − | − | +a | + | − | − | − | −a | − | + | − | − | − | − | +a | + | − | − | − |
| kirch-space | + | + | +a | −a | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | − | + | − | +a | − | − | − | − | − | −a | + | − | − | − | −a | − | + | − | − | − | − | +a | + | − | − | − |
| irrational-slope | + | + | +a | −a | − | − | − | − | − | + | +a | + | + | − | − | + | − | − | − | + | − | −a | − | − | − | − | − | −a | + | − | − | − | −a | − | + | − | − | − | − | +a | + | − | − | − |
| strong-ultrafilter | + | + | + | + | − | − | −c | − | − | − | − | +a | − | − | − | − | − | − | − | − | − | − | − | + | +a | − | + | −a | + | − | −c | − | + | − | +a | − | − | − | − | − | + | +a | +a | − |
| katetov-subspace | + | + | + | + | + | + | −c | − | − | − | − | +a | − | − | − | − | − | − | −a | − | − | − | − | + | +a | +a | + | + | + | − | −c | − | + | − | −a | − | − | − | − | − | + | +a | +a | − |
| two-limit-lattice | + | + | − | − | − | − | −a | − | − | + | +a | + | + | − | +a | + | + | + | + | − | − | − | − | +a | − | − | − | +a | + | + | + | − | + | + | + | + | + | − | − | − | + | +a | − | − |
| fortissimo-sierpinski | + | − | − | − | − | − | + | + | − | − | − | − | +a | − | − | −a | − | − | − | −a | − | −a | − | − | − | − | − | +a | − | +a | + | − | + | −a | − | − | − | − | − | − | − | + | − | − |
| integer-broom | +a | − | − | − | − | − | + | +a | − | +a | + | + | + | − | +a | + | + | + | + | + | + | −a | − | − | − | − | − | −a | + | + | + | − | −a | + | + | + | + | − | +a | + | − | − | − | − |
| converging-sequence-non-hausdorff | + | + | − | − | − | − | − | − | − | −a | − | + | + | − | +a | + | + | + | + | − | − | − | − | +a | − | − | − | +a | + | + | + | − | + | + | + | + | + | − | − | − | + | +a | − | − |
| dieudonne-plank | +x | +x | +x | +x | +x | +x | + | −a | −x | −x | −x | −x | +x | −x | −x | −x | − | − | −x | −x | −x | −x | −x | +x | +x | +x | +x | +x | −x | +x | + | −x | + | − | −x | −x | − | −x | −x | −x | +x | +x | −x | −x |
| long-circle | +x | +x | +x | +x | +x | +x | +x | +a | −x | −a | −x | −x | + | − | +x | + | + | +x | + | +x | +a | +a | −a | −x | −x | −x | + | + | −x | + | + | − | + | + | + | + | + | − | − | − | −x | −x | −x | − |

By kind [tool]: base rows 2,508 cells (394 asserted, 28 through candidates, the rest by implications);
constructed rows 88 (56 by transfers, 6 asserted, 26 by implications).

### 1.3 What each row asserts, and how

**M** Mathlib instance or one lemma · **e/m/h** direct proof easy / medium / hard · *italic*: secondary fact ·
"[own]": no source states it (§1.5). Everything else is derived. "π-Base:" marks a value only π-Base asserts.

Constructed rows:

- `dieudonne-plank`: ¬completely normal **m** (it contains the deleted Dieudonné plank as an open subspace, which
  is not normal; complete normality is hereditary to open subspaces: the existing `subspace-*` lemmas); everything
  else by transfers, with T2's three product transfers (Lindelöf × compact; extremal disconnectedness to the
  factors). σ-compact derives false [own: the fortissimo factor is not].
- `long-circle` (L = the open long ray R with ∞): completely normal **m** (a space is completely normal when every
  open subspace is normal; L is compact Hausdorff, and a proper open subset misses some point p ≠ ∞, so lies in
  L ∖ {p}, which is *linearly orderable* (order (p, end) < ∞ < (start, p)) and so completely normal by the existing
  theorem); ¬first countable **e** (at ∞, as for [0, ω₁]); path connected **m** (∞ is the limit of the short end, so
  [ε, x] ∪ {∞}-paths through the short end, with batch 2's long-ray path lemma for the arcs [ε, x]); locally connected
  **m** (a basic neighbourhood of ∞ is two rays joined at ∞); ¬locally path connected **e–m** (a path from ∞ to a
  point y of the long end inside such a neighbourhood would have an image containing [y, end), which is not
  metrizable). Sequentially compact derives [own: a sequence has a subsequence in a compact interval [a, b] or
  tending to the short end, hence to ∞].

Base rows (the asserted set, then the arguments):

**Planks (S1).** One general theorem, owned by S1, gives the non-normality of all three deleted planks (the
existing deleted Tychonoff plank included): *let X and Y be T₁, let p ∈ X be such that any countably many
neighbourhoods of p have a common point other than p, and let q ∈ Y be the limit of a sequence of isolated points
y_n ≠ q; then (X × Y) ∖ {(p, q)} is not normal, and not countably paracompact.* (A = (X ∖ {p}) × {q} and
B = {p} × (Y ∖ {q}) are disjoint and closed; an open U ⊇ B contains sets N_n × {y_n} with N_n a neighbourhood of p;
a point x ≠ p of ⋂ N_n gives points (x, y_n) of U converging to (x, q) ∈ A. For countable paracompactness, the
decreasing closed sets {p} × {y_m : m ≥ n} and the existing criterion.) [own; the classical argument, checked for
ω₁ + 1 (countable intersections of tails), the fortissimo point (cocountable sets) and the Fort point (countably
many cofinite sets meet in a cocountable, hence nonempty, set).]
- `deleted-dieudonne-plank`: zero-dimensional, scattered **e**; ¬weakly locally compact **e** (compact subsets of a
  fortissimo space are finite); ¬ccc **e**; *¬sequential*, *¬sequentially discrete* **e**; ¬normal, ¬countably
  paracompact **m** (the S1 lemma); ¬pseudocompact **e** [own, agrees with π-Base] (take countably many columns x_m,
  let f be m on the whole column of x_m and 0 elsewhere: continuous, since the fortissimo point's neighbourhoods
  are cocountable and may omit the x_m).
- `thomas-plank`: totally separated, weakly locally compact, scattered **e**; *Fréchet–Urysohn* **m**; ¬first
  countable **e** (at the Fort points (p, n)); ¬ccc **e**; ¬normal, ¬countably paracompact **m** (the S1 lemma: a
  cofinite neighbourhood family's countable intersection is cocountable); ¬pseudocompact **e** [own, agrees with
  π-Base] (f(x_m, m) = m on distinct columns x_m and 0 elsewhere: each row meets the support once, each column is
  eventually 0).
- `alexandroff-plank`: functionally Hausdorff, semiregular, second category **m**; ¬regular **e** ((ω₁, 0) and the
  closed set [0, ω₁) × {0}); ¬Lindelöf, ¬ccc **e**; ¬countably compact **e** (the points (ω₁, −1/n) are closed and
  discrete); ¬connected, ¬locally connected, ¬totally path disconnected **e–m**; ¬first countable **e**;
  **¬countably paracompact m [own]** (the decreasing closed sets {(ω₁, −1/m) : m ≥ n}: any open G_n ⊇ F_n contains
  boxes (α_m, ω₁] × (−1/m − δ, −1/m + δ), and the points (β, 0) with β above sup α_m lie in every cl G_n; the
  existing criterion `countably-paracompact-decreasing-closed-sets`); **pseudocompact m [own]** (for continuous f,
  f(·, y) is eventually constant on [0, ω₁] for each y, so above the supremum α of these bounds over rational y < 0
  the function does not depend on β for y < 0, and f(β, y) → f(β, 0) as y ↑ 0 for β ∈ (α, ω₁); so f is bounded
  near (ω₁, 0) from below, and elsewhere the neighbourhoods are those of the compact product). **The remaining
  greedy suggestion had ¬pseudocompact; it is wrong** [own].

**Extensions of ℝ (S2).** Shared: *submetrizable* (the topology is finer than the Euclidean one) **e** for every
row except the discrete rational extension; the general theorem *a finer topology τ′ ⊇ τ with cl_τ′ U = cl_τ U for
every τ′-open U is connected when τ is* (S2 owns it) gives connected **e–m** for the four indiscrete/pointed rows.
- `indiscrete-rational-extension` (#66): second countable **e**; connected (lemma); totally path disconnected **m**
  [own] (V ∩ ℚ is a neighbourhood of a rational q, so a path takes rational values on an open set of [0, 1], on
  whose components it is constant by Sierpiński's theorem; by Euclidean continuity that open set is also closed,
  so the path is constant or misses ℚ, and then it is constant); ¬second category **e** [own, agrees with π-Base]
  (ℚ is open, so the irrationals form a closed set with empty interior, and each rational is closed with empty
  interior); ¬σ-compact **m** (compact sets are Euclidean compact, and the irrationals would be σ-compact);
  ¬locally connected **m**; ¬semiregular **e** (regular open sets are Euclidean regular open); ¬pseudocompact **e**
  (x ↦ x).
- `indiscrete-irrational-extension` (#67): as #66 with *Baire* **e–m** [own] (ℚᶜ is open, dense and Euclidean
  there) in place of ¬second category.
- `pointed-rational-extension` (#68): *a closed discrete set of size 𝔠* **e** (the irrationals), first countable,
  separable **e**; connected (lemma); totally path disconnected, ¬locally connected **m**; ¬second category **e–m**;
  ¬semiregular, ¬pseudocompact **e**. ¬normal and ¬countably paracompact by T1's Jones implications.
- `pointed-irrational-extension` (#69): as #67; second countable **e** (the sets {q} ∪ (ℚᶜ ∩ U) for q rational and
  ℚᶜ ∩ U, U a rational interval).
- `discrete-rational-extension` (#70): completely metrizable **m** (metrizable by Urysohn's theorem: regular and
  second countable; then T1's general theorem *a metrizable space that is the union of two completely metrizable
  subspaces is completely metrizable*, with ℚ, discrete, and the Euclidean irrationals); zero-dimensional, second
  countable **e**; ¬σ-compact **m** (a compact set is Euclidean compact, so the irrationals would be σ-compact).
- `rational-extension-plane` (#72): *closed discrete set of size 𝔠* (the irrational points), first countable,
  separable, scattered **e**; ¬totally separated **m**; ¬semiregular, ¬pseudocompact **e**.

**Finer topologies on ℝ (S3).**
- `countable-complement-extension` (#63): submetrizable, Lindelöf, *anticompact*, ccc, ¬separable (countable sets
  are closed) **e**; connected, locally connected **m** (π-Base; intervals stay connected: a cocountable-open
  partition of an interval is a Euclidean one up to countable sets); ¬semiregular **e**; ¬pseudocompact **e**;
  **Baire [own] m** (the open sets are exactly U ∖ C, U Euclidean open, C countable, so the nowhere dense sets are
  the subsets of Euclidean nowhere dense ∪ countable sets, and meagre sets are Euclidean meagre).
- `deleted-sequence-of-intervals`: submetrizable, second countable, sigma-compact, Baire **e**; connected **m**
  (π-Base, through σ-connectedness; prove directly), semiregular **m**, ¬path connected **m**, ¬locally connected
  **e**, ¬countably paracompact **m** (π-Base), ¬pseudocompact, ¬totally path disconnected **e**.
- `reals-cocountable-point`: T₁, ¬T₂ **e**; strongly connected **m**; separable, σ-compact, locally connected,
  Baire **e**; ¬path connected **m**; ¬hyperconnected, ¬totally path disconnected **e**; ¬semiregular **e–m**;
  ¬weakly locally compact **e**; *¬sequential* **m**; ¬countably paracompact **m** (π-Base).

**Doubled points (S4).** Shared Lean: a "two points with the same punctured neighbourhoods" lemma giving T₁ ∧
¬T₂, and ¬semiregular (every regular open set containing one twin contains the other).
- `telophase` (#73): T₁, compact, second countable, path connected, locally path connected, Baire **e–m**;
  ¬semiregular, ¬strongly connected **e**.
- `modified-telophase`: T₁, compact, second countable, connected, Baire **e–m**; ¬path connected **m**, ¬locally
  connected **m**; ¬semiregular, ¬strongly connected, ¬totally path disconnected **e**.
- `omega-one-plus-one-doubled-endpoint`: compact, totally disconnected, scattered **e**; sequentially compact **m**;
  *¬sequential*, ¬ccc **e**; ¬semiregular **e**; ¬extremally disconnected **e**.
- `everywhere-doubled-line`: T₁, separable, first countable, path connected, locally path connected, *locally
  compact*, Baire **e–m**; *closed discrete set of size 𝔠* **e** (the upper copy); ¬pseudocompact, ¬semiregular,
  ¬locally relatively compact **e–m**.
- `double-origin-plane` (#74): T₂, second countable, path connected, locally path connected, σ-compact, Baire,
  semiregular **e–m**; ¬Urysohn **e** (the closures of the half-discs at the two origins meet on the x-axis);
  ¬pseudocompact **e**.

**Plane topologies (S5, S6).**
- `deleted-diameter` (#76), `half-disc` (#78): submetrizable; *closed discrete set of size 𝔠* (the x-axis) **e**;
  separable, first countable **e**; path connected, locally path connected **m** (basic sets are path connected
  through the deleted disc's upper half); Baire **m** (half-disc: the open half-plane is open, dense and Euclidean
  [own]); ¬semiregular, ¬pseudocompact **e**.
- `deleted-radius` (#77): submetrizable, *hereditarily Lindelöf* **m**, separable, first countable **e**, path
  connected, locally path connected **m**, Baire **m**, ¬second countable **e**, ¬σ-compact **m**, ¬semiregular,
  ¬pseudocompact **e**.
- `radial-plane`: submetrizable; *closed discrete set of size 𝔠* **e** (any circle: each line meets it in at most
  two points, so it is closed and discrete) [own]; separable **e** [own: a radially open set contains a vertical
  segment, then horizontal segments at rational heights, which contain points of ℚ²]; path connected, locally path
  connected **e**; *¬Fréchet–Urysohn* **m** (π-Base); ¬semiregular, ¬pseudocompact **e**; **Baire: sources silent,
  see §5 (risk)**.
- `rational-tangent-disc` (#83): completely metrizable **m** (metrizable by Urysohn's metrization: regular as a
  subspace of the Niemytzki plane, second countable since only countably many points have tangent discs; then T1's
  union theorem, with the open half-plane and the countable discrete set of axis points); σ-compact **e**; path
  connected, locally path connected **e**; ¬weakly locally compact **m** (as for the Niemytzki plane).
- `butterfly-space`: perfectly normal **h** (π-Base; the reason the space exists: a perfectly normal, non-metrizable
  relative of the Niemytzki plane), functionally Hausdorff **m**, separable, first countable, σ-compact **e**, path
  connected, locally path connected, Baire **m**, ¬metrizable **m** (π-Base), ¬weakly locally compact **m**.

**Arens squares (S7).** Shared: Hausdorff-but-not-Urysohn arguments by closures of basic neighbourhoods.
- `irregular-lattice` (#79): totally separated, second countable, scattered, *countable* **e**; ¬semiregular,
  ¬pseudocompact **e–m**.
- `arens-square` (#80): T₂ **e**, **¬Urysohn m** (the closures of neighbourhoods of (0, 0) and (1, 0) meet at the
  points (½, r√2): π-Base's correction of the book), totally disconnected, second countable, *countable*,
  semiregular **e–m**; ¬second category **e** (countable, no isolated points); ¬pseudocompact **m**.
- `simplified-arens-square` (#81): T₂, ¬Urysohn **e–m**; second countable, path connected, locally path connected,
  σ-compact, semiregular, second category **e–m**; ¬pseudocompact **e**.
- `scott-arens-square`: Urysohn **m**, ¬functionally Hausdorff **m–h** (the point of Scott's repair), totally
  disconnected, second countable, *countable*, semiregular, ¬second category, ¬pseudocompact **e–m**.
- `minimal-hausdorff` (#100): T₂, ¬Urysohn **e–m**; second countable, *countable* **e**; **scattered e [own]** (the
  isolated points are dense, and the derived set {(ω, j)} ∪ {a, −a} is discrete); ¬connected, second category
  (isolated points), semiregular **e–m**; pseudocompact **m** (π-Base). Totally disconnected derives [own].

**Hedgehogs and wedges (S8).** General theorems owned by S8: *if X is metrizable and A ⊆ X closed, the quotient
X/A is perfectly normal and paracompact* (normal and closed sets Gδ by saturating metric neighbourhoods;
paracompact from a locally finite refinement of the cover of X ∖ A and the member at the collapsed point) **m**;
*if moreover A contains an infinite closed discrete set of points that are not interior to A, X/A is not first
countable at the collapsed point* (diagonal argument) **m**.
- `post-office-metric` (#139): completely metrizable **e** (T₁, first countable, almost discrete: the existing
  T643 theorem, or the metric is complete), zero-dimensional, *almost discrete* **e**; *¬countable extent* **e**;
  ¬weakly locally compact **e**.
- `radial-metric` (#140), `wheel-without-hub` (#132): completely metrizable **e–m**; path connected, locally path
  connected **e**; *¬countable extent* **e** (radial metric: a circle about the origin is closed and discrete);
  ¬weakly locally compact **e**.
- `radial-interval` (#141): functionally Hausdorff **e**; perfectly normal, paracompact **m** (the quotient lemma,
  with the homeomorphism to the wedge, or directly); path connected, locally path connected, Baire **e–m**; ¬first
  countable **m** (the second lemma); *¬countable extent* **e**.
- `countable-bouquet-of-circles`: functionally Hausdorff, perfectly normal, paracompact **m** (the quotient lemma
  applied to ℤ ⊆ ℝ); path connected, locally path connected, σ-compact, separable, Baire **e**; ¬first countable
  **m** (second lemma); ¬pseudocompact **e** (x ↦ |x sin πx| descends).

**Continua (S9, S10).**
- `nested-rectangles` (#115): completely metrizable, σ-compact **e**; **weakly locally compact e** [the set is closed
  in ℝ²: the vertical sides at x = ±n/(n+1) accumulate only on the two lines, the horizontal sides escape to
  infinity] (**book error**, §5); ¬compact **e**; ¬connected **e** (the rectangles and the lines are separated: π-Base
  through a property we lack; direct); ¬locally connected **m**; ¬totally path disconnected **e**.
- `nested-angles` (#122), `infinite-cage` (#123): completely metrizable **m** (neither set is closed: decide
  whether each is a Gδ in its closure directly, or use T1's union theorem with a closed part and a locally compact
  open part); σ-compact **e**; connected **m**; *¬locally compact* **e–m** (nested angles: at the apex (0, 1) the
  segments accumulate on the missing ray y = 1, x > 0; the cage likewise; both book errors); ¬locally connected,
  ¬path connected **m**; ¬totally path disconnected **e**.
- `wheel-detached-spokes`: metrizable, σ-compact **e**; connected **m**; ¬locally connected **m**; ¬path connected
  **m** (π-Base through σ-connectedness: no path leaves the origin); **¬second category e** (each spoke is nowhere
  dense: the other spokes accumulate on it); ¬totally path disconnected **e**.
- `integer-broom` (#121): T₀, compact, ultraconnected (the origin is in the closure of every point), *countable* **e**;
  **first countable e [own]**; completely normal **e–m**; **¬semiregular m [own]** (every regular open set of the
  part without the origin is a full column set ℕ × W, since the right-order factor is hyperconnected; the greedy
  had semiregular); ¬locally connected **m**; ¬second category **e** (each point is nowhere dense).
- `knaster-kuratowski-fan` (#128): metrizable, second countable **M**; **connected h** (the classical argument: a
  classical argument by Baire category in the Cantor set; the hard lemma of the batch);
  totally path disconnected **m** (a path's image projects to a connected subset of the Cantor set, so lies on one
  leg, whose points form a totally disconnected set) [the apex: paths through it stay on one leg]; **Baire m [own]**
  (F × irrational heights is a dense Gδ of the cone, completely metrizable, dense in the fan); ¬completely
  metrizable **m** (on a leg over an endpoint e the fan has only rational heights, not a Gδ of the leg);
  ¬locally connected **m**; ¬σ-compact **m** (π-Base: the fan is not σ-compact; Baire category in the irrational
  legs).
- `punctured-knaster-kuratowski-fan` (#129): metrizable, second countable **M**; totally disconnected **e–m**;
  **¬totally separated h** (π-Base; it comes out of the connectedness argument, not from a naive extension of a
  clopen partition to the fan); **Baire, ¬completely metrizable [own]** (as for the fan); ¬σ-compact **m**.

**Manifolds and long spaces (S11).**
- `real-projective-plane`: completely metrizable **m** (compact, Hausdorff, second countable: Urysohn's metrization
  [ML]), compact **e** (continuous image of the sphere), path connected **e**, locally path connected **m** (an open
  quotient map of a locally path connected space); *¬finite* **e**. Hausdorff is the work: **m**.
- `altered-long-ray` (#47): functionally Hausdorff **m**, sequentially compact **m**, connected **e–m**, second
  category **m**; ¬regular **e** (∞ and the closed set {(β, 0)}); **¬semiregular m [own]** (every regular open set
  containing ∞ contains points (γ, 0)); ¬path connected **m** (the long-ray path lemma); ¬ccc **e**; ¬locally
  connected **m**; ¬totally path disconnected **e**.

**Compact squares and two lines (S12).**
- `alexandroff-square` (#101): compact **m**, T₂ **e**, path connected **e–m** (vertical segments and the diagonal are
  Euclidean arcs) [π-Base: through arc connectedness], sequentially compact **m**, ¬ccc **e**, ¬locally connected
  **m**, ¬completely normal **m**, ¬first countable **e** (at diagonal points).
- `concentric-circles` (#97): compact, T₂, first countable **e–m**, completely normal **m**, ¬connected, ¬locally
  connected, ¬ccc, ¬totally path disconnected **e**.
- `strong-parallel-line` (#96): totally separated, Lindelöf, first countable, separable **e–m**; **pseudocompact m
  [own]** (a continuous f restricted to the upper line is right-continuous with left limits equal to f on the lower
  line, hence regulated and bounded on [0, 1); sources silent); ¬second countable, ¬σ-compact, ¬semiregular,
  ¬scattered **e–m**; **Baire m [own]** (the upper line is open, dense and a Sorgenfrey interval).

**Orders (S13).**
- `omega-one-plus-one-plus-reverse-omega`: *linearly orderable* **e**, compact **m** (a complete linear order with
  ends, via the existing `complete-linearly-orderable-implies-compact`), scattered **e**, ¬ccc **e**, *¬sequential*
  **e–m**. Sequentially compact through T1's T488.
- `closed-ray-*` (family, values proved for the family under conditions): T₀, *hereditarily connected* (the open
  sets form a chain), compact (a least element), second countable [countable]/¬separable [ω₁], *Alexandrov*,
  Baire, ¬scattered [dense orders] **e**.
- `cofinite-left-ray-omega-one`: totally disconnected, ¬T₂, separable, scattered, first countable **e**;
  sequentially compact **e–m**; **weakly locally compact e [own]** ([0, α] is compact); **¬semiregular e [own]**
  (every nonempty open set containing an infinite ordinal contains a cofinite subset of ω, so regular open
  neighbourhoods of infinite ordinals contain all infinite ordinals); ¬locally relatively compact **e**;
  ¬extremally disconnected **e**.

**Countable connected Hausdorff spaces (S14).** Shared: arithmetic progressions; "the closures of any two nonempty
open sets meet" (giving connected and ¬Urysohn at once).
- `golomb-space` (#60): T₂ **e** (CRT), ¬Urysohn **m**, second countable, *countable* **e**, strongly connected **m**
  (connected and countable gives it through the existing theorem: assert connected **m** instead if simpler),
  ¬second category **e**, ¬locally connected **m–h**, semiregular **m**.
- `kirch-space` (#61): as Golomb but **locally connected h** (Kirch 1969) and ¬semiregular **m**.
- `irrational-slope` (#75): T₂ **e**, ¬Urysohn **m**, second countable, *countable* **e**, connected **m**, ¬second
  category **e**, ¬locally connected **m**, ¬semiregular **m**.

**Ultrafilters (S15).**
- `strong-ultrafilter` (#113): totally separated **e**, extremally disconnected **m**, scattered **e**, separable **e**,
  *closed discrete set of size 𝔠* **m** (the free ultrafilters: at least 𝔠 of them, from an almost disjoint family),
  pseudocompact **m** [own, agrees with π-Base] (a continuous f takes at F the F-limit of f on ℕ; if f were unbounded,
  a free ultrafilter containing every {k : |f(k)| > n} would have no finite limit), ¬semiregular **m**.
- `katetov-subspace`: totally separated, zero-dimensional **e** (subspace of βℕ), extremally disconnected **m** (a
  dense subspace of βℕ), separable **e**, *closed discrete set of size 𝔠* **m** (the p_E are distinct and isolated:
  the sets E_r are almost disjoint), **Baire, scattered e [own]** (ℕ is open, dense and discrete; D is closed and
  discrete), ¬weakly locally compact **m**, ¬pseudocompact **m** (π-Base through Dieudonné completeness; a direct
  proof: the Stone extension of n on E_{r_n}, r_n → ∞, is finite on X and unbounded) [own].

**Small non-Hausdorff spaces (S16).**
- `two-limit-lattice` (S185's space): compact, totally disconnected, second countable, scattered, semiregular **e**;
  ¬normal **e** (the two added points are closed and not separated).
- `fortissimo-sierpinski`: *¬R₀*, *almost discrete*, Lindelöf, paracompact, semiregular **e**; ¬σ-compact, ¬connected,
  ¬locally connected, *¬sequential*, ¬limit point compact **e**.
- `converging-sequence-non-hausdorff`: compact, totally disconnected, *countable*, scattered, semiregular, ¬first
  countable **e–m**.

### 1.4 Direct proofs by difficulty

| difficulty | count [est] | where |
|---|---|---|
| Mathlib (instance or one lemma) | ≈45 | metrizable / second countable subtypes of ℝ², ℝ³; T₂ of subtypes; compactness of closed bounded plane sets; `Ultrafilter ℕ` subspace instances; ℝP² from `Projectivization` once Hausdorff |
| easy | ≈280 | most values above; the finite-neighbourhood arguments |
| medium | ≈125 | connectedness of the extensions; the plank lemmas; Baire facts; the quotient lemmas; the pseudocompactness arguments; semiregularity cells; local (path) connectedness of the plane topologies; long-circle cells; βℕ cells |
| hard | ≈20 | the Knaster–Kuratowski connectedness (one lemma for both fans); Kirch's local connectedness; the butterfly space's perfect normality; Scott's ¬functionally Hausdorff; the rational tangent disc's complete metrizability; Golomb's ¬local connectedness; the radial plane's Baire property (§5) |

### 1.5 Cells neither source settles

23 cells, each with an expected value and an argument in §1.3 [own]:
`alexandroff-plank` countably paracompact (false) and pseudocompact (**true**); second category (true) of
`countable-complement-extension`, `indiscrete-irrational-extension`, `half-disc`, `knaster-kuratowski-fan`,
`punctured-knaster-kuratowski-fan`, `strong-parallel-line`, `katetov-subspace`, and of `radial-plane` (**risk**, §5);
`minimal-hausdorff` totally disconnected and scattered (true); `punctured-knaster-kuratowski-fan` completely
metrizable (false); `strong-parallel-line` pseudocompact (true); `altered-long-ray` semiregular (false; the book's
"no" is its bundled notion); `cofinite-left-ray-omega-one` weakly locally compact (true) and semiregular (false);
`katetov-subspace` scattered (true); `integer-broom` first and second countable (true) and semiregular (false);
`dieudonne-plank` σ-compact (false); `long-circle` sequentially compact (true).

## 2. Missing general theory

Ranked by cells it settles in this batch [tool; "marginal" = cells that become unsettled without it, with the
other candidates in place] and by use later. Mathlib status at the pin [ML]. One owner per item.

| # | theorem(s) | batch 3 | later | Mathlib | cost | parcel |
|---|---|---|---|---|---|---|
| 1 | **submetrizable** (π-Base P112), new secondary property: `∃ t, ‹TopologicalSpace X› ≤ t ∧ @MetrizableSpace X t` (Mathlib's order: finer is smaller); implication submetrizable ⇒ functionally Hausdorff (π-Base T410's chain) | 11 rows (FH, and through it T₀–T₂½): one-for-one with asserting FH, but the fact is a one-liner where FH is a construction, and it is the factoring the rules ask for | Tangora, Brian's stack, the Peng–Wu group, many batch-4 refinements | none | small | T1 |
| 2 | **a closed discrete subset of size ≥ 𝔠** (π-Base P227), new secondary property; **Jones's lemma as implications**: separable ∧ P ⇒ ¬normal; separable ∧ P ⇒ ¬countably paracompact; P ⇒ ¬countable extent | 8 rows; marginal ≈ 10 cells (¬normal where nothing else gives it, and the factoring of 8 ¬CPa values) | the Niemytzki plane (integration may replace its two directly asserted values by the fact), Mysior plane, Tangora | the general theorems exist in our Lean (`IsClosed.not_normal_of_continuum_le_mk`, `IsClosed.not_countablyParacompactSpace_of_continuum_le_mk`) | small | T1 |
| 3 | **product transfers**: X Lindelöf, Y compact ⇒ X × Y Lindelöf (both orientations); X × Y Lindelöf ⇒ X, Y Lindelöf (nonempty); X × Y extremally disconnected ⇒ X, Y extremally disconnected (nonempty) | 2 (the Dieudonné plank) | every product with a compact factor (ω₁ × I^𝔠, long ray × I^𝔠 in batch 4) | no product-with-compact Lindelöf lemma | small–medium (the tube lemma for Lindelöf) | T2 |
| 4 | linearly orderable ∧ countably compact ⇒ sequentially compact (π-Base T488) | 1 (ω₁ + 1 + ω*) | the lexicographic orders of batch 4 | not as stated | medium (monotone subsequences; a monotone sequence in a countably compact LOTS converges to its supremum) | T1 |
| 5 | **Dowker**: perfectly normal ⇒ countably paracompact (unbundled: closed sets are Gδ, shrink by normality, then the existing Ishikawa criterion) | 0 marginal (27 cells could use it; others give them) | completes the diagram: the only single-property implication π-Base proves and we lack (`remaining --gaps`) | none | medium | T1 |
| 6 | open extension, second category: the forward direction with no side condition (a space of second category is nonempty), recorded as `forward_lean` on `open-extension-second-category` | 0 here | every later open extension | – | small | T1 |
| 7 | **completely metrizable unions**: a metrizable space that is the union of two completely metrizable subspaces is completely metrizable (each is a Gδ in the completion, and a finite union of Gδ sets is Gδ) — a general theorem, cited by proofs | 0 derivation cells; shortens 3 proofs (discrete rational extension, rational tangent disc, perhaps the cage) | Erdős-type and other metric rows | `IsGδ.isCompletelyMetrizableSpace` [ML]; whether "a completely metrizable subspace is Gδ" is in Mathlib: check first | small–medium | T1 |
| — | general theorems cited by proofs (never used by the derivation): deleted products are not normal / not countably paracompact (S1); finer topologies keeping closures of open sets keep connectedness (S2); a metrizable space whose non-isolated points form a closed completely metrizable set is completely metrizable (S2); collapsing a closed set of a metrizable space gives a perfectly normal paracompact space, not first countable under a condition (S8); two twins with the same punctured neighbourhoods (S4); the Knaster–Kuratowski connectedness lemma (S10) | – | – | – | – | owning space parcel |
| — | not needed this batch: compact ∧ hereditarily Lindelöf ⇒ sequentially compact (T806: S211, batch 4); T₁ ∧ semiregular ⇒ semi-Hausdorff (π-Base T421: the doubled-point rows assert ¬semiregular directly, one cell each either way); locally Euclidean as a secondary property (4 LPC/1C cells, each easy directly) | | | | | |

Without any candidate ([tool], `--no-cand --no-tx`), 16 cells stay unsettled on the rows as asserted: the gaps
are real but small; the batch is dominated by direct values (400 asserted main cells on 59 rows, 6.8 per row,
against batch 2's 3.8: these are the book's hand-made counterexamples, each with its own reasons).

Non-theory fixes for integration: none found. The construction arguments already carry `nonempty`
(`fortissimo-uncountable`, `countable-successor-ordinal` by family values, `open-long-ray` by its own condition) and
`example_name` (the two members) [checked].

## 3. New families and constructions

### 3.1 Closed-ray topologies (`closed-ray-topologies`)

As in §1.1. Conditions as the right-order family's (`countable`, `has-bot`, `has-top`, …, whichever the members
need); family values under them, in `Theorems/ClosedRayTopologies.lean`. Many proofs are the right-order family's
with "upper set" for "open ray"; the parcel may factor shared lemmas but does not edit the right-order family's
files (integration may). The family page's description says what the two topologies share and that the closed-ray
topology is the finest topology whose specialisation order is the given one (a result, e).

### 3.2 No new operator in batch 3

- **Subspace**: as in batch 2 §3.4, no mechanism. About 15 rows here are subtypes; their hereditary values are
  instances (T₀–T₃½, metrizable, first/second countable, totally disconnected) and the work is elsewhere.
- **Quotient / wedge / bouquet**: no operator. Two rows are wedges (the radial interval topology, the bouquet of
  circles); S8's two general theorems about collapsing a closed set of a metrizable space carry the shared
  argument. ℝP² uses Mathlib's `Projectivization` topology.
- **Alexandroff duplicate**: no source space in batches 3 or 4 is one. Not now.
- **Open extension and one-point compactification over new rows**: considered for the integer broom and S186
  (§1.1); each needs an intermediate row no source lists and saves at most three direct cells. Base rows.
- **Arbitrary powers (for batch 4).** Five source spaces need them: [0, 1]^𝔠 (S103, #105), ω^𝔠 (S101, #103),
  ω^(2^𝔠) (S222), ω₁ × [0, 1]^𝔠 (S104, #106), long ray × [0, 1]^𝔠 (S173), plus the Helly space (S105, #107) as a
  subspace of [0, 1]^𝔠. **Least mechanism**: one unary operator `continuum-power` (`lean: "ℝ → {arg1}"`, notation
  `{arg1}^{\mathfrak{c}}`), with transfer theorems copied from `countable-power` where they hold for any index set
  (T₀–T₃½, functionally Hausdorff, Urysohn, regular, semiregular, compact by Tychonoff [ML], connected, path
  connected, totally disconnected, totally separated, zero-dimensional, totally path disconnected, ultraconnected,
  strongly connected, hyperconnected) and the ones particular to 𝔠 factors (separable when the factor is, by
  Hewitt–Marczewski–Pondiczery; not first countable and not metrizable when the factor has two points
  that are not topologically indistinguishable). Then [0, 1]^𝔠 and ω^𝔠 are constructed rows, ω₁ × [0, 1]^𝔠 and long
  ray × [0, 1]^𝔠 are products over them, ω^(2^𝔠) and the Helly space base rows. The hard cells are not the
  operator's: ω^ω₁ is not normal (A. H. Stone), [0, 1]^𝔠 is not completely normal, not sequentially compact.

## 4. Own theory per page

Two to four results per page; **e/m/h** easy/medium/hard; **skip**: not now. The descriptions may state these
only once proved (the rule of §5).

| page | results |
|---|---|
| Dieudonné plank | the deleted plank is an open subspace that is not normal e; Lindelöf (the row) |
| deleted Dieudonné plank | not normal, not countably paracompact (the S1 lemma, its own page cites it) m |
| Thomas plank | homeomorphic to the uncountable Fort space × ω + 1 without its corner m; not normal m |
| Alexandroff plank | pseudocompact but not countably compact m; the point (ω₁, 0) cannot be separated from the bottom edge e |
| indiscrete / pointed extensions | finer than the Euclidean topology with the same regular open sets e; connected (the shared lemma) m |
| discrete rational extension | completely metrizable (S2's lemma) m; ℚ is open and discrete, the irrationals Euclidean e |
| rational extension of the plane | the irrational points form a closed discrete set e |
| countable complement extension | the open sets are U ∖ C e; its meagre sets are the Euclidean meagre sets m |
| deleted sequence of intervals | the K-topology's relative: semiregular where the K-topology is not m |
| ℝ with a cocountable point | strongly connected but not path connected m |
| telophase / modified telophase / doubled endpoint / everywhere doubled line | the twins have the same punctured neighbourhoods e; regular open sets cannot separate them e |
| double origin plane | Hausdorff but not Urysohn e |
| deleted diameter / radius, half-disc | the x-axis is closed and discrete (diameter, half-disc) e; Euclidean on the open half-plane e |
| radial plane | every circle is closed and discrete e; separable (the row) e; finer than the Euclidean plane e |
| rational tangent disc | a metrizable subspace of the Niemytzki plane m |
| butterfly space | perfectly normal but not metrizable (row) h |
| Arens square | not Urysohn (the book claims otherwise) m |
| Scott's Arens square | Urysohn but not functionally Hausdorff (row) h |
| minimal Hausdorff topology | no strictly coarser Hausdorff topology h (the book's title; skip if heavy) |
| post office metric | the only non-isolated point is the origin e; π-Base's uniqueness characterisation skip |
| radial metric | the subspace topology on each line through the origin is Euclidean e |
| radial interval topology | the wedge of 𝔠 lines m; not first countable at the origin m |
| bouquet of circles | homeomorphic to the wedge of countably many circles m; not homeomorphic to the Hawaiian earring m–h (first countability) |
| nested rectangles / angles / cage | closed in the plane (rectangles) e; the apex has no compact neighbourhood (angles, cage) m |
| wheel with detached spokes | each spoke is nowhere dense e |
| integer broom | the open extension of the right-order ℕ × ω + 1 m (optional) |
| Knaster–Kuratowski fan | connected with a dispersion point: removing the apex leaves a totally disconnected space h (the two rows together) |
| ℝP² | the quotient of the sphere by antipodes m; fundamental group skip |
| long circle | the closed long ray with ends identified m |
| altered long ray | not regular at ∞ e |
| Alexandroff square | the vertical and the diagonal subspaces are arcs e |
| strong parallel line | pseudocompact (row) m; Lindelöf not second countable e |
| ω₁ + 1 + ω* | the top of ω₁ is a sequence limit but not first countable e |
| closed-ray family | the finest topology with the given specialisation order e |
| Golomb / Kirch spaces | the closures of any two nonempty open sets meet m; Kirch's is locally connected, Golomb's not h |
| irrational slope topology | connected, countable and Hausdorff m |
| strong ultrafilter topology | the free ultrafilters form a closed discrete set e; pseudocompact (row) m |
| Katětov's space | not normal though separable (row, Jones) e |
| S185's space | compact, T₁, not Hausdorff, second countable e |
| fortissimo + Sierpiński | the fortissimo space and Sierpiński space glued at a point m |
| converging sequence of non-Hausdorff spaces | the one-point compactification of ℕ copies of the maximal compact space m |

## 5. Risks and decisions

- **D1 (owner, small): page boundaries.** Recommended: two pages for the closed-ray topologies only as a family
  (two members); separate pages for every "same row" pair of §1.1; the integer broom and S186 as base rows;
  `radial-metric` and `wheel-without-hub` separate unless S8 finds a homeomorphism.
- **D2 (owner, small): the rational and irrational extensions.** Recommended: four pages (#66–#69) over two
  parametrised Lean definitions. Alternative: two families ("indiscrete extensions of ℝ", "pointed extensions of
  ℝ") with members D = ℚ and D = ℚᶜ; it needs hypotheses on D that decide the whole row, more general proofs, and
  gives fewer pages.
- **The radial plane's second category.** Both sources are silent; I could not settle it quickly. Every radially
  open set is Euclidean-dense in some region? Not obviously. If the parcel cannot settle it (with a literature
  search: the "radial" or "star" topology on ℝ² is studied under those names), the cell becomes `value: unknown`
  with an open problem `radial-plane-baire` (origin here, an honest `literature_search`), and the row publishes with
  an explained open cell.
- **Hard cells that may stall a page** (the grid rule makes a page all-or-nothing): the Knaster–Kuratowski
  connectedness (two rows), Kirch's local connectedness, the butterfly space's perfect normality, Scott's square's
  failure of functional Hausdorffness, the rational tangent disc's complete metrizability. Each is classical (with a
  reference in π-Base or the book); the risk is Lean effort. Fallbacks: hand back the row with the cell's argument.
- **Values overturned by my reasoning** (the Alexandroff plank's pseudocompactness, the integer broom's
  semiregularity) are planning claims: the parcels prove them or report. If the Alexandroff plank turns out not
  pseudocompact, nothing else in the row changes.
- **Source errors expected**: book #80 Urysohn; #115, #122, #123 local compactness (×3 each); all already pinned
  book–π-Base disagreements, to become content pins. The book's semiregular and extremally disconnected marks on
  non-Hausdorff rows are its bundling (`book_bundles`). π-Base S185 (description of one space, name of another) is
  pinned as an upstream correction; our row `two-limit-lattice` covers the space it describes. Nothing else.
- **Generated-check shapes**: subtypes of `Fortissimo OmegaOne × OnePoint ℕ`, of `Ultrafilter ℕ`, of ℝ³; quotient
  types (`Quotient`, `Projectivization`) pasted into `example` statements; the new family's `[LinearOrder X]`
  binders (as the right-order family's). Keep every type a named `def`; every parcel runs the real generator on a
  scratch copy.
- **The description rule.** Batch 2's content checks found errors only in descriptions. With nine "same row" pairs,
  the risk this time is a description saying "unlike X, …" or "a different space from X" without a proof: the briefs
  forbid it.
- **Estimates** of difficulty are mine.

## 6. Parcels

Files in `parcels/`. Sizes as before (small ≈ a few easy proofs; medium ≈ a page of new mathematics or many easy
proofs; large ≈ a family, a hard lemma, or five rows with medium cells).

| parcel | content | rows | size | needs | starts |
|---|---|---|---|---|---|
| T1 `secondary-and-implications` | submetrizable; closed discrete set of size 𝔠 with Jones as implications; T488; Dowker; the open extension's `forward_lean`; completely metrizable unions | – | medium | – | at once |
| T2 `product-transfers` | Lindelöf × compact; Lindelöf and ED of a product pass to the factors | – | small–medium | – | at once |
| S1 `planks` | Dieudonné plank (constructed), deleted Dieudonné plank, Thomas plank, Alexandroff plank; the deleted-product lemma | 4 | large | T2 (the constructed row only) | at once |
| S2 `real-extensions` | #66, #67, #68, #69, #70, #72 | 6 | large | T1 (facts) | at once |
| S3 `finer-topologies-on-r` | countable complement extension, deleted sequence of intervals, ℝ with a cocountable point | 3 | medium | T1 (submetrizable) | at once |
| S4 `doubled-points` | telophase, modified telophase, ω₁ + 1 doubled endpoint, everywhere doubled line, double origin plane | 5 | medium–large | T1 (fact) | at once |
| S5 `plane-topologies` | deleted diameter, deleted radius, half-disc, radial plane | 4 | medium–large | T1 | at once |
| S6 `tangent-and-butterfly` | rational tangent disc, butterfly space | 2 | medium–large | – | at once |
| S7 `arens-squares` | irregular lattice, Arens square, simplified Arens square, Scott's square, minimal Hausdorff | 5 | large | – | at once |
| S8 `hedgehogs-and-wedges` | post office, radial metric, wheel without hub, radial interval, bouquet of circles; the quotient lemmas | 5 | medium–large | – | at once |
| S9 `plane-continua` | nested rectangles, nested angles, infinite cage, wheel with detached spokes, integer broom | 5 | medium–large | – | at once |
| S10 `knaster-kuratowski` | the fan and the punctured fan | 2 | large (hard lemma) | – | at once |
| S11 `manifolds-and-long-spaces` | ℝP², long circle (constructed), altered long ray | 3 | medium | – | at once |
| S12 `compact-squares` | Alexandroff square, concentric circles, strong parallel line | 3 | medium–large | – | at once |
| S13 `orders` | ω₁ + 1 + ω*, the closed-ray family (2 members), cofinite–left-ray join on ω₁ | 4 | medium | T1 (T488) | at once |
| S14 `countable-connected` | Golomb, Kirch, irrational slope | 3 | large | – | at once |
| S15 `ultrafilter-spaces` | strong ultrafilter topology, Katětov's subspace | 2 | medium | T1 (fact) | at once |
| S16 `small-non-hausdorff` | S185's space, fortissimo + Sierpiński, converging sequence of non-Hausdorff spaces | 3 | small–medium | – | at once |
| I `integration` | promotion, Lean moves, generated files, pins, docs, prose, checks | – | large | all | last, serial |

"Needs T1" means the staged records of T1's two secondary properties (written first by T1, within its first hour):
until they exist, a parcel asserts the main values directly and switches to the fact when the record appears.
Each lemma has one owner: T1 the secondary properties and implications; T2 the product transfers; S1 the
deleted-product lemma; S2 the refinement-connectedness lemma and the completely-metrizable lemma; S4 the twins
lemma; S8 the quotient lemmas; S10 the Knaster–Kuratowski lemma; S11 the long circle's model; S13 the family.

## 7. What remains for batch 4

46 source spaces (π-Base) after this batch, 20 of them book examples (#90–92, #94, #103, #105–107, #109, #112, #124–127,
#130, #131, #133, #136, #142, #143); the 11 generic book examples need no page.

| group | spaces | why batch 4 | axioms |
|---|---|---|---|
| powers and products with them | [0, 1]^𝔠 (S103), ω^𝔠 (S101), ω^(2^𝔠) (S222), ω₁ × [0, 1]^𝔠 (S104), long ray × [0, 1]^𝔠 (S173), Helly space (S105) | the `continuum-power` operator (§3.2), HMP, Stone's non-normality of ω^ω₁ | ZFC |
| corkscrews | Tychonoff corkscrew (S88), deleted (S89), Thomas corkscrew (S92), Hewitt's condensed corkscrew (S90) | the Jones machine (a quotient of ℤ copies of a plank, glued alternately); sources disagree on S88's compactness cells; S90 has 12 cells unknown to both | ZFC |
| countable connected, the rest | Gustin's sequence space (S122), Roy's lattice space and subspace (S123, S124) | the same machinery as S14 but heavier combinatorics; a natural follow-on parcel for S14's agent | ZFC |
| CH spaces | the two Luzin sets (S147, S148), Miller's biconnected set (S128) | constructed under CH: rows with `requires: [ch]`; **within reach** with the `ch` axiom we have | CH |
| box product | countable box product of ℝ (S107) | normality and paracompactness are open in ZFC (true under CH, Rudin; and under 𝔡 = 𝔠): open cells with an open problem, and a conditional case under `ch` **within reach** | ZFC + CH case |
| a CH-sensitive join | cofinite ∨ closed-ray topology on ω₁ + 1 (S211) | five cells unknown to both; path connectedness of a T₁ hyperconnected space of size ℵ₁ looks sensitive to whether ℵ₁ < 𝔠 | possibly CH |
| Bernstein-type | Bernstein's connected set (S121), Brian's stack of Bernstein sets (S171) | transfinite constructions of length 𝔠 (ZFC, choice-heavy); S121 has 12 cells unknown to both | ZFC |
| hard ZFC classics | weak topology on ℓ² (S21), Erdős space (S142), pseudo-arc (S127), Tangora's space (S130), Duncan's space (S132), Bing's G and Michael's subspace (S136, S137), Novak space (S109), Rudin's Dowker space and its realcompactification (S138, S208), Rudin's manifold (S197), Pol's space (S174) | each a research-level construction or a hard theorem (Erdős's non-zero-dimensionality; the pseudo-arc's hereditary indecomposability; Rudin's Dowker space) | ZFC |
| recent and obscure | Gao's space (S100), van Douwen's space (S161), Misra's spaces (S177, S178), σ(ω₁+1)^ω (S181), KP Hart's space (S183), Kannan–Rajagopalan–Hart (S172), Peng–Wu group (S179), Solomon's space (S180), Cohen's modification (S207), lexicographic [0, 1]^ω and ℤ^ω₁ (S212, S214), Mysior plane (S215), Ellentuck topology (S223) | papers to read; several have many cells unknown to both sources | ZFC |

Cheap enough to open batch 4 with: the Mysior plane, Erdős space, Duncan's space, the two lexicographic orders, the
Ellentuck topology and Cohen's modification (one or two parcels), and the CH rows.

**Rough count: about 46 rows in batch 4** (no collapses expected), so the import ends at **about 230 rows** (126 + 59 +
≈46), the plan's estimate. About 12 of batch 4's rows are likely to keep open cells or need conditional cases.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
