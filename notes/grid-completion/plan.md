# Completing the grid: sizing and plan

Status: planning note, 2026-11-30, written before any of the work it plans. Prepared by an AI agent
(Claude) for the coordinator and the owner; nothing outside `notes/grid-completion/` was changed.
Another agent was editing prose under `content/` while this was written; counts are of the working
tree at the time (39 spaces, 26 main and 15 secondary properties, 320 theorems).

Files beside this note:

- `spaces-hand.csv`: **the space list, by hand**: one row per proposed page (a family is one page),
  with the book examples and π-Base spaces it covers, whether we have it, difficulty class,
  construction, proposed batch and a note. Classes and constructions are my judgement from the
  sources' descriptions; they are estimates.
- `spaces.csv`: the same with computed columns (π-Base instances, distinct first-pass rows among
  them, π-Base unknown cells, book unsettled cells, frontier rank). Regenerate with
  `FRONTIER_JSON=<frontier --format json output> uv run python notes/grid-completion/analyse.py`.
- `cells-pibase.csv`: per π-Base space, its first-pass cells asserted / deduced / unknown in
  π-Base, and the two "direct proofs needed" proxies of §3.
- `cells-book.csv`: per book example, the first-pass chart cells the book settles.
- `analyse.py`: the script (one-off, untested), which also prints every count quoted below.

Tags: **[πB]** the pinned π-Base snapshot and the package's deduction engine; **[SS]** the book
layer; **[ML]** Mathlib at the pin, checked by grep of `lean/.lake/packages/mathlib`; **[est]** my
estimate; **[proxy]** a measured quantity standing in for the one we want.

## Summary

1. **Properties.** The book's charts have 61 columns. 25 are already main properties of ours, 3
   are our secondary properties to promote (limit point compact, countable chain condition,
   discrete), 15 are new, and 18 are excluded (5 bundled T₃–T₆ duplicates, 4 cardinality classes,
   9 second-tier). With perfectly normal (ours, not a chart column) the first pass has **44 main
   properties** (26 now). Eight of the 18 additions have a Mathlib definition; the rest are one-line
   definitions except semiregular (no regular-open sets in Mathlib) and one contested definition
   (the book's "strongly locally compact"; the two crosswalks read it differently, §1.3).
2. **Spaces.** π-Base has 227 spaces and the book 143 examples; through the crosswalk (no row is
   marked uncertain) they give **219 pages**, 39 of which we have (two of them gain new instances).
   **180 pages to add: 44 class A, 83 class B, 40 class C, 13 class D.** Eleven book examples are
   generic constructions with no chart row and need no page. 11 pages are families with several
   source instances; the sources' instances on new pages give **192 distinct first-pass rows**.
   About 35 new pages are built by constructions we already have (product, sum, countable power,
   one-point compactification, open extension).
3. **Cells.** First-pass grid ≈ 231 rows × 44 = **≈10,200 cells**, of which 1,014 are settled
   now; **≈9,150 new** (702 = the 39 existing spaces on the 18 new columns; ≈8,450 = new rows).
   π-Base settles 97.5% of its first-pass cells (9,734 of 9,988) but asserts only 7% of them (700);
   the book settles 85% of its (5,251 of 6,149). **218 cells, on 52 spaces, are settled by neither**,
   concentrated on ~20 hard spaces and on second category, countably paracompact and pseudocompact.
   **Direct proofs needed [proxy]: 16–33% of a base space's 44 cells** (irredundant generating sets
   under π-Base's whole theory: 7.2 per space; under only its theorems inside the first-pass
   vocabulary: 14.3). Our own existing spaces assert 4.7 of 26 (18%). Estimate **[est]**: ≈9 direct
   values per new base page, **≈1,300 direct value proofs** over ~140 base pages, most of them easy.
   Book/π-Base disagreements on first-pass cells: **24 cells** pinned (20 disagree, 5 book-conflict entries).
4. **Recommendations (§4):** (a) a family is one page whose rows are concrete instances, each a
   full grid row; Lean defines the family as a function of its parameters and proves values under
   hypotheses on them. (b) **Add the 18 properties first**, on the 39 spaces, then spaces with full
   44-column rows; the property phase is short and makes every later space a one-visit job.
   (c) No new construction is needed for the first batch; add **closed extension** and **arbitrary
   powers** next, a **subspace** transfer for hereditary properties later, quotients never as an
   operator. (d) One space (or 3–6 class-A spaces) per parcel, Lean in `Wip/`, content in the
   space's own directory; serial integration of the shared and generated files. (e) Build a per-space
   "what remains" report and a class-A scaffold first; the frontier enumeration and the grid page
   will not scale as they are.
5. **First batch: 28 basic spaces** (§5), with the property phase alongside. Then four more
   batches; the hard tail is ~17 pages (13 class D plus 4 long class C), several needing CH or
   ending in open cells.

## 1. Properties

### 1.1 Every book chart column

Columns in chart order (General Reference Chart, which contains all 61). "Ours": our id and role
(main / sec); for new ones, a proposed id. π-Base: crosswalk formula. Mathlib: declaration in the
Mathlib crosswalk (`same` rows) or "expr" (expressible, no declaration). Pass: **in** (have), **promote**
(secondary → main), **add**, or the exclusion: **bundled**, **card**, **tier2**.

| book column | ours | π-Base | Mathlib | pass |
|---|---|---|---|---|
| t0 | t0 (main) | P1 | `T0Space` | in |
| t1 | t1 (main) | P2 | `T1Space` | in |
| t2 | t2 (main) | P3 | `T2Space` | in |
| t2-half | urysohn (main) | P4 | `T25Space` | in |
| t3 | regular (main) | P11 | `RegularSpace` | in |
| t3-half | completely-regular (main) | P12 | `CompletelyRegularSpace` | in |
| t4 | normal (main) | P13 | `NormalSpace` | in |
| t5 | completely-normal (main) | P14 | `CompletelyNormalSpace` | in |
| semiregular | **semiregular** (new) | P10 (book: P10 ∧ T₂) | expr (no regular-open predicate) | add |
| regular | = T₃ + T₁ | P5 | `T3Space` | bundled |
| urysohn | **functionally-hausdorff** (new) | P9 | expr (`∃ f : C(X, I)`) | add |
| completely-regular | = T₃½ + T₁ | P6 | `T35Space` | bundled |
| normal | = T₄ + T₁ | P7 | `T4Space` | bundled |
| completely-normal | = T₅ + T₁ | P8 | `T5Space` | bundled |
| perfectly-normal | = perfectly T₄ + T₁ | P67 | `T6Space` | bundled |
| compact | compact (main) | P16 | `CompactSpace` | in |
| sigma-compact | sigma-compact (main) | P17 | `SigmaCompactSpace` | in |
| lindelof | lindelof (main) | P18 | `LindelofSpace` | in |
| countably-compact | countably-compact (main) | P19 | `CountablyCompactSpace` | in |
| sequentially-compact | sequentially-compact (main) | P20 | `SeqCompactSpace` | in |
| weakly-countably-compact | limit-point-compact (sec) | P21 | expr (`AccPt`) | promote |
| pseudocompact | **pseudocompact** (new) | P22 | expr | add |
| locally-compact | weakly-locally-compact (main) | P23 | `WeaklyLocallyCompactSpace` | in |
| strongly-locally-compact | **locally-relatively-compact** (new; id to decide, §1.3) | P24 | expr | add |
| sigma-locally-compact | **sigma-locally-compact** (new) | P25 | expr (σ-compact ∧ WLC) | add |
| separable | separable (main) | P26 | `SeparableSpace` | in |
| second-countable | second-countable (main) | P27 | `SecondCountableTopology` | in |
| first-countable | first-countable (main) | P28 | `FirstCountableTopology` | in |
| countable-chain-condition | countable-chain-condition (sec) | P29 | expr | promote |
| paracompact | **paracompact** (new) | P30 | `ParacompactSpace` | add |
| metacompact | – | P31 | expr | tier2 |
| countably-paracompact | **countably-paracompact** (new) | P32 | expr | add |
| countably-metacompact | – | P33 | expr | tier2 |
| fully-normal | – | P35 (fully T₄) | expr | tier2 |
| fully-t4 | – | P34 (fully normal) | expr | tier2 |
| connected | connected (main) | P36 | `PreconnectedSpace` | in |
| path-connected | path-connected (main) | P37 | `PathConnectedSpace` (∨ empty) | in |
| arc-connected | – | P38 | expr | tier2 |
| hyperconnected | **hyperconnected** (new) | P39 | `PreirreducibleSpace` | add |
| ultraconnected | **ultraconnected** (new) | P40 | expr | add |
| locally-connected | locally-connected (main) | P41 | `LocallyConnectedSpace` | in |
| locally-path-connected | locally-path-connected (main) | P42 | `LocallyPathConnectedSpace` | in |
| locally-arc-connected | – | P43 | expr | tier2 (with arc connected; my reading) |
| biconnected | – | P44 | expr | tier2 |
| has-dispersion-point | – | P45 | expr | tier2 |
| totally-path-disconnected | **totally-path-disconnected** (new) | P46 | expr | add |
| totally-disconnected | totally-disconnected (main) | P47 | `TotallyDisconnectedSpace` | in |
| totally-separated | totally-separated (main) | P48 | `TotallySeparatedSpace` | in |
| extremally-disconnected | **extremally-disconnected** (new) | P49 (book: P49 ∧ T₂) | `ExtremallyDisconnected` (unbundled) | add |
| zero-dimensional | zero-dimensional (main) | P50 | `ZeroDimensionalSpace` | in |
| scattered | **scattered** (new) | P51 | expr (`Preperfect`) | add |
| discrete | discrete (sec) | P52 | `DiscreteTopology` | promote |
| metrizable | metrizable (main) | P53 | `MetrizableSpace` | in |
| sigma-locally-finite-base | – | P54 | expr | tier2 |
| topologically-complete | **completely-metrizable** (new) | P55 | `IsCompletelyMetrizableSpace` | add |
| second-category | **second-category** (new) | ¬P56 | `¬ IsMeagre univ` | add |
| countable | countable (sec) | P57 | `Countable` | card (stays secondary) |
| cardinality-less-than-c | – | P58 | expr | card |
| cardinality-c | – | P65 | expr | card |
| cardinality-at-most-2-to-c | – | P59 | expr | card |
| strongly-connected | **strongly-connected** (new) | P60 | expr (`C(X, ℝ)` constant) | add |

Count: 25 in + 3 promote + 15 add = 43 chart columns, + perfectly normal = **44 main properties**.
Excluded 18: bundled 5, card 4, tier2 9 (the owner's list; I put locally arc connected with arc
connected, and fully T₄ with fully normal/collectionwise normal: confirm).

Mathlib names re-checked for the unbundled reading [ML]: `ParacompactSpace` (no separation; metric ⇒
paracompact is `EMetric.instParacompactSpace`, i.e. Stone's theorem is in Mathlib; compact × paracompact
instances exist), `ExtremallyDisconnected` (no T₂), `PreirreducibleSpace` (holds of ∅),
`IsCompletelyMetrizableSpace`, `IsMeagre` (with `BaireSpace.of_completelyPseudoMetrizable` and
`BaireSpace.of_t2Space_locallyCompactSpace`), `Preperfect` and `Topology/CantorBendixson.lean` (for
scattered). No `IsRegularOpen`, no pseudocompact, no countably paracompact, no arc/locally-arc notions,
no functionally Hausdorff class.

### 1.2 The 18 additions: cost, theory, transfer

π-Base theorem counts: all theorems mentioning the property / those inside the first-pass vocabulary
[πB]. Transfer: does it pass along our five constructions (sum ⊕, product ×, countable power ω,
one-point compactification OPC, open extension OE)? From π-Base's meta-properties and standard facts
[own, unverified until formalised].

| property | defining it | π-Base thms | main implications (to / from) | transfer |
|---|---|---|---|---|
| discrete (promote) | Mathlib | 35 / 2 | ⇒ metrizable, scattered, ED, locally compact…; finite T₁ ⇒ discrete | ⊕ ✓, finite × ✓, ω ✗ (unless ≤1 pt), OPC/OE: not discrete (new point) |
| scattered | `∀ s, Preperfect s → s = ∅` (easy) | 16 / 2 | discrete ⇒ scattered; scattered ∧ T₁ ⇒ totally disconnected; countable compact T₂ ⇔ scattered-related (Mazurkiewicz–Sierpiński, optional) | ⊕ ✓, finite × ✓, ω ✗ |
| extremally disconnected | Mathlib (unbundled) | 13 / 4 | ED ∧ T₂ ⇒ totally separated / zero-dim (regular); ED ∧ T₂ ⇒ no nontrivial convergent sequences (needs care); hyperconnected ⇒ ED | ⊕ ✓, × ✗ (βℕ² is not ED), OE: check |
| totally path disconnected | `∀ x y, Joined x y → x = y` (easy) | 11 / 2 | totally disconnected ⇒ TPD; TPD ∧ path connected ⇒ subsingleton | ⊕ ✓, × ✓, ω ✓ |
| hyperconnected | Mathlib | 26 / 8 | ⇒ connected, pseudocompact, ED, strongly connected; T₂ ∧ hyperconnected ⇒ subsingleton | × ✓ (arbitrary), ⊕ ✗ (two nonempty summands), OE ✓ (iff) |
| ultraconnected | closures of points meet (easy) | 15 / 2 | ⇒ path connected (every pair joined via a common point of closures), normal (vacuously) ; T₁ ∧ ultraconnected ⇒ subsingleton | × ✓, ⊕ ✗ |
| strongly connected | every `C(X, ℝ)` constant (easy) | 6 / 3 | ⇒ connected; hyperconnected or ultraconnected ⇒ strongly connected; CR ∧ T₀ ∧ strongly connected ⇒ subsingleton | × ✓, ⊕ ✗ |
| limit-point compact (promote) | `AccPt` (easy; secondary already) | 6 / 3 | countably compact ⇒ LPC; LPC ∧ T₁ ⇒ countably compact | ⊕ ✓, × ✗ |
| pseudocompact | `C(X,ℝ)` bounded (easy) | 5 / 3 | countably compact ⇒ pseudocompact; pseudocompact ∧ normal ∧ T₁ ⇒ countably compact; pseudocompact ∧ paracompact ∧ T₂ ⇒ compact | ⊕ ✓, × ✗ in general (× compact ✓) |
| locally relatively compact | needs the decision of §1.3 | 7 / 4 | ⇒ WLC; WLC ∧ T₂ ⇒ it | ⊕ ✓, finite × ✓, ω ✗ |
| σ-locally compact | σ-compact ∧ WLC (definitional) | 6 / 3 | characterisation, free | ⊕ ✓, finite × ✓ |
| countable chain condition (promote) | easy (secondary already) | 10 / 2 | separable ⇒ ccc | ⊕ ✓; × **not provable in ZFC** (productivity of ccc is independent), so product cells need direct proofs (usually via separability) |
| paracompact | Mathlib | 19 / 2 | compact, metrizable ⇒ paracompact (Mathlib); paracompact ∧ T₂ ⇒ normal (Mathlib); Lindelöf ∧ regular ⇒ paracompact (Morita; not in Mathlib) | ⊕ ✓, × ✗ (× compact ✓, Mathlib) |
| countably paracompact | easy definition, care with refinements | 12 / 4 | paracompact or countably compact ⇒ CP; perfectly normal ⇒ CP | ⊕ ✓, × ✗; Dowker theory out of scope |
| completely metrizable | Mathlib | 9 / 3 | ⇒ metrizable; ⇒ second category if nonempty (Baire); compact metrizable ⇒ it | ⊕ ✓, ω ✓, × ✓ |
| second category | `¬ IsMeagre univ` (easy) | 5 / 0 | completely metrizable / locally compact T₂ ⇒ (nonempty) Baire ⇒ second category; empty space is meagre (a side condition) | ⊕ ✓ (one summand suffices), × ✗ in general |
| functionally Hausdorff | `∃ f : C(X, I)` separating points (easy) | 9 / 2 | CR ∧ T₁ ⇒ FH ⇒ Urysohn (T₂½) | ⊕ ✓, × ✓, ω ✓, OE ✗ |
| semiregular | needs `IsRegularOpen` and a base of them (care) | 5 / 2 | regular ⇒ semiregular; semiregular ∧ T₂ ∧ … ; Kolmogorov-quotient invariant | ⊕ ✓, × ✓ |

Cost of the general theory [est]: ≈90 transfer theorems (18 × 5 operators, many trivial, a few
"does not transfer" which then means direct cells on constructed spaces) and ≈60–90 implications and
general theorems, mostly short; the long ones are Morita's theorem (Lindelöf regular ⇒ paracompact),
pseudocompact normal ⇒ countably compact, semiregular basics, and ED Hausdorff spaces having no
nontrivial convergent sequences.

### 1.3 Definitions needing the owner

- **Strongly locally compact.** The book's chart column (its definition: every point has an open
  neighbourhood with compact closure) is mapped by the π-Base crosswalk to P24 ("a local *base* of
  neighbourhoods with compact closure") and by the Mathlib crosswalk to the book's own wording. The two
  differ without Hausdorff. Mathlib's own `LocallyCompactSpace` (compact neighbourhood base) is a third
  notion and not a book column. Proposal: take the book's notion under a neutral id; decide whether
  Mathlib's `LocallyCompactSpace` should also become main (it is canonical in Mathlib and π-Base has it).
- **Semiregular, extremally disconnected:** the book bundles T₂; unbundle (π-Base does). Book 0-marks on
  non-Hausdorff spaces then settle nothing (the script treats them so).
- **Second category:** the book's (not meagre in itself), not Baire; the empty space is meagre, so
  "completely metrizable ⇒ second category" needs the nonempty side condition (we have `conditions.yaml`).
- **σ-locally compact** is a conjunction of two main properties: a column that costs nothing but is
  redundant; keep it (the book has it) or drop it.
- **Ids:** the book's "Urysohn" is functionally Hausdorff, ours is T₂½; give the new one
  `functionally-hausdorff` with a terminology note.

### 1.4 Order of adding

Seven groups; all independent of each other, so they can be parcelled in parallel and integrated in
this order (cheapest and best-supported by Mathlib first; the groups carrying most source-unknown
cells last):

1. **Disconnectedness extremes:** discrete (promote), scattered, extremally disconnected, totally path
   disconnected.
2. **Connectedness extremes:** hyperconnected, ultraconnected, strongly connected.
3. **Completeness and category:** completely metrizable, second category.
4. **Compactness variants:** limit point compact (promote), pseudocompact, strongly locally compact,
   σ-locally compact.
5. **Separation refinements:** functionally Hausdorff, semiregular.
6. **Paracompactness:** paracompact, countably paracompact.
7. **Chain condition:** countable chain condition (promote).

On the existing spaces: π-Base settles 375 of the 378 new cells of our 21 π-Base-mapped spaces. The
work is in our 18 own spaces (Franklin–Rajagopalan family, Vaughan, Mysior, comb, cone, ω₁-powers…):
324 cells, some possibly delicate (countable paracompactness, pseudocompactness and ccc of the
Franklin–Rajagopalan spaces and of Vaughan's space). Estimate: **6–8 parcels** for the property phase.

## 2. Spaces

### 2.1 Totals

| | pages | note |
|---|---|---|
| have | 39 | discrete (gains sizes 2^𝔠 and ℵ₁) and indiscrete (gains 3 points, ω, ℝ) become family pages |
| add | **180** | A 44, B 83, C 40, D 13 |
| generic book examples | 11 | #5, 12, 16, 32, 33, 34, 39, 110, 134, 137, 138: constructions or collections, no chart row, no page |
| aliases | 6 book numbers | #58, #59 (≅ ℚ), #102 (≅ Baire space), #37, #108 (≅ ℝ^ω; #108 is C[0,1]), #135 (≅ discrete ℕ per crosswalk): a homeomorphism result on the page, or (where the homeomorphism is deep: Anderson's theorem, Sierpiński's characterisation of ℚ) a page of their own with a direct row |

Classes: **A** a type Mathlib has, or one of our existing constructions applied to spaces we have or
will have in the same batch; **B** an elementary definition, own file, routine proofs; **C** a
substantial construction or proof (Mysior/Vaughan scale); **D** set-theoretic machinery, CH, or
values the sources leave unknown/that are open.

π-Base's "Mysior plane" (S215) is **not** our Mysior's space (different paper); S20 (Fort space on a
countable set) is listed on two pages (the Fort-space family and the countable closed ordinals, as
Γ = ω). No crosswalk row is marked `uncertain`.

### 2.2 Families (one page, several rows)

| page | sources | distinct first-pass rows among π-Base instances | rows to give |
|---|---|---|---|
| finite-discrete | #1; S1, S189 | 1 | one (2 points) |
| discrete-reals (have) | #3, #44; S3, S219 | 1 | none new; instances listed |
| indiscrete-pair (have) | #4; S4, S190, S193, S194 | 1 | none new |
| particular-point | #8, #9, #10; S7, S8, S9 | 3 | finite, countably infinite, uncountable |
| excluded-point | #13–15; S11, S12, S13 | 2 | finite or countable vs uncountable (check finite vs countable) |
| fort-space | #23, #24; S20, S154 | 2 | countable (= ω+1), uncountable |
| fortissimo-space | #25; S22, S155, S157 | 1 | one (sizes differ only on cardinal properties) |
| closed-ordinal-countable | #41; S34, S20 | 1 | one |
| open-ordinal-countable | #40; S33 | 1 (π-Base) | 2 if Γ = ω (discrete) is listed |
| right-order-topology | #49, #50; 12 instances (S10, S42, S150, S151, S159, S160, S166, S167, S187, S199, S200, S220, S221; S217 ours) | 6 | ≈6, by order type (finite, ω, ω*, ℚ∩[0,1], ℝ, ω₁) |
| omega-power-uncountable | #103; S101, S222 | 2 | ω^𝔠 (separable), ω^(2^𝔠) (not) |
| lines-many-origins | S83, S84, S85 | 3 | 2, ℵ₀, uncountably many origins |
| tangent-disc | #83; S75 | 1 | one (S = ℚ) |

The other new pages are single spaces: **≈192 new rows** in all.

### 2.3 Constructions

New pages expressible by constructions (from `spaces-hand.csv`, column `construction`):

| construction | new pages | status |
|---|---|---|
| product (binary, or with a discrete space for an indexed sum) | 17 | have |
| one-point compactification | 8 | have |
| sum | 5 | have |
| countable power | 4 | have |
| open extension | 1 (ℚ with a focal point) | have |
| subspace | 15 (deleted planks, punctured fans, Helly space, metric fan, earring, Warsaw circle, Erdős space, Katětov's subspace…) | **candidate**: transfers only hereditary properties (T₀–T₂, T₂½?, regular, CR, first/second countable, metrizable, TD, TPD, scattered…), so it saves part of a row, never all |
| arbitrary (uncountable) power | 2 (+ ambient of 2 more) | **candidate**: [0,1]^𝔠, ω^𝔠, ω^(2^𝔠); compactness by Tychonoff (Mathlib) |
| quotient | 4 (sequential fan, bouquet of circles, ℝP², glued fortissimo) | not as an operator: quotients preserve too little; treat as base spaces |
| closed extension | 1 (#56 prime ideal topology = closed extension of cofinite ℕ) | **candidate**, cheap, and it is book #12 |
| upper / lower (ray) topology of a linear order | the right-order family | Mathlib's `Topology.WithUpper`/`WithUpperSet` make it class A; not an operator |

The other ~120 new pages are base spaces.

### 2.4 Frontier ranks

Rerun of the frontier tool on the current content (same options as
`work/frontier/frontier-size6-after-characterisation.txt`; 26 main properties, combinations of size ≤ 6):
2,277 minimal unresolved combinations, 1,577 witnessed by a source space not yet imported. Top pages by
combinations they would witness: weak topology on ℓ² (267), countable bouquet of circles (267),
butterfly space (245), Niemytzki plane (243), radial interval topology (233), [0,1]^𝔠 (227), Helly space
(223), long ray and two-sided long line (201), deleted radius (200), wheel without its hub (191), radial
metric (191), ℝ^ω (187). A greedy cover of the source-witnessed combinations takes 40 spaces. These ranks are with respect to the *current*
26 properties; with 44 they will change, and the tool will not scale as is (§4e).

## 3. Cells

| quantity | count |
|---|---|
| first-pass rows ≈ 39 existing + 192 new | ≈231 |
| cells ≈ 231 × 44 | ≈10,160 |
| settled now (39 × 26) | 1,014 |
| new cells on existing spaces (39 × 18) | 702 |
| new cells on new rows (≈192 × 44) | ≈8,450 |
| π-Base: its 227 spaces × 44 | 9,988: asserted 700, deduced 9,034, unknown 254 |
| book: 143 examples × 43 chart columns | 6,149: settled 5,251, conflicting charts 4, unsettled 894 (of which 559 are the 13 examples with no chart row: the 11 generic ones, #44 and #49) |
| settled by neither source | **218 cells on 52 spaces** |
| book/π-Base disagreements on first-pass cells (pinned) | 24 cells: 20 `disagree` + 5 `book-conflict` entries |

Unknown-to-both cells by property: second category 19, countably paracompact 15, pseudocompact 13,
sequentially compact 11, locally (path) connected 10 each, countably compact 9, ccc 9, others ≤ 8. By
space: KP Hart's modified cocountable 16, Kannan–Rajagopalan–Hart 14, Hewitt's condensed corkscrew 12,
Bernstein's set 12, Miller's set 12, Solomon's space 12, σ(ω₁+1)^ω 11, Peng–Wu group 10, long ray ×
[0,1]^𝔠 9, Rudin's manifold 9; then ≤ 6 each.

The pinned disagreements on first-pass cells are: #24 ccc, #35 second countable, #62 second category,
#80 T₂½ (the Arens square: a known book error), #81 semiregular, #90 (Tychonoff corkscrew) countably
compact / sequentially compact / limit point compact / countably paracompact, #101 T₅, #103 ccc,
#115/#119/#122/#123 (nested rectangles, broom, nested angles, cage) locally compact, strongly locally
compact and σ-locally compact, #141 paracompact.

**How many cells need a direct proof** [proxy]. For each π-Base space I computed an irredundant subset
of its known first-pass row from which π-Base's deduction recovers the whole row (greedy removal, best of
four orders): with π-Base's **whole theory** (948 theorems, intermediate properties allowed) and with only
the **56 theorems inside the first-pass vocabulary**. The first is what we would need if we imported
π-Base's theory projected onto our properties; the second if we imported nothing beyond direct
implications. Averages over the 206 π-Base spaces we lack: **7.2 (16%)** and **14.3 (33%)** of 44.
π-Base's own *asserted* count is a poor proxy (it asserts first-pass traits on only 3.2 of 44 per space;
it reaches the rest through non-first-pass properties). Our own content asserts 183 values over
39 × 26 cells (4.7 per space, 18%).

Sample (π-Base space: first-pass asserted / deduced / unknown in π-Base; generating set under the whole
theory / under first-pass theorems only):

| space | class | asserted | deduced | unknown | basis (whole) | basis (first-pass) |
|---|---|---|---|---|---|---|
| ℝ (S25) | A | 3 | 41 | 0 | 5 | 16 |
| Cantor space (S26) | A | 3 | 41 | 0 | 4 | 13 |
| Hilbert cube (S32) | A | 3 | 41 | 0 | 5 | 15 |
| particular point on ℝ (S9) | B | 0 | 44 | 0 | 7 | 14 |
| cocountable ℝ (S17) | B | 1 | 43 | 0 | 7 | 12 |
| either-or (S14) | B | 3 | 41 | 0 | 8 | 15 |
| Michael line (S63) | B | 1 | 43 | 0 | 10 | 17 |
| topologist's sine curve (S113) | B | 5 | 39 | 0 | 7 | 15 |
| Niemytzki plane (S74) | C | 3 | 41 | 0 | 11 | 16 |
| long ray (S38) | C | 1 | 43 | 0 | 9 | 18 |
| Helly space (S105) | C | 4 | 38 | 2 | 6 | 15 |
| weak ℓ² (S21) | C | 4 | 40 | 0 | 8 | 14 |
| Knaster–Kuratowski fan (S125) | C | 2 | 41 | 1 | 7 | 15 |

Reading: class A spaces need ~4–5 direct facts once the theory is rich (ℝ, Cantor set, Hilbert cube are
then nearly free: metrizable, compact or not, connectedness, completeness); B and C spaces need 7–11.
Our theory will sit between the two columns, nearer the first as it grows, so **≈9 direct values per
new base page** [est], ≈1,300 in all, plus secondary facts. Constructed pages need 0–3 each (the cells
whose property does not transfer: normality, paracompactness, ccc, pseudocompactness, second category
on products).

## 4. Design questions

**(a) Parameterised families.** Recommendation: *a row is a concrete instance; a page is a family.*
In `content/`, add a family record (e.g. `families/<id>.md`, or a `family:` block in the page's
`index.md`) holding the definition, the parameters and the family's own theory; each row is a space
record (`spaces/<family>-<instance>/`, or nested under the family directory) with `family: <id>` and the
parameter value, e.g. particular point on `Fin 3`, on ℕ, on ℝ. The grid rule applies to each listed
row, in full; nothing is required of parameter values not listed. Rows are chosen to give each
distinct row the sources exhibit (§2.2), the book's instance first. A value that holds for the whole
family (or under a hypothesis on the parameter) is a family result (a `general` theorem, or a
result with a hypothesis), and each row's value cites it; the derivation engine stays per-row and
unchanged. In Lean, a family is a type-valued function of its parameters (`ParticularPoint α p`,
`ExcludedPoint α p`, `Fort α p`, `Fortissimo α`), with instances and theorems under hypotheses
(`[Finite α]`, `[Countable α] [Infinite α]`, `Uncountable α`); a row's `lean.type` is the
specialisation. On the site the family page shows the definition once, then one column per row, merging
values that agree and saying which hypothesis each value uses. Existing single-instance pages that
belong to a family (Sierpiński space, the left ray on ω₁, the indiscrete pair) keep their pages and
are linked as rows; do not renumber ids.

**(b) Properties first, spaces first, or interleave.** Recommendation: **properties first, briefly;
then spaces only.** Cost argument: settling a property on a space is cheap when an agent is already
studying that space and expensive when it is a revisit (the context of each space has to be rebuilt,
and the hard cells are exactly the space-specific ones). Adding the 18 properties now costs 702 cells
on 39 spaces, of which π-Base settles all but 3 on the 21 it knows; adding them after the spaces
would cost ≈3,900 cells as revisits of 219 pages. The property phase is ≈6–8 parcels against
≈110–140 for the spaces, so the owner's priority (spaces) costs little delay: the definitions and
core theorems land first (serial, small), then the 39 existing spaces are settled on them in parallel
with the first space batch, whose rows are written on all 44 columns from the start.

**(c) Constructions to add first.** None is needed for the first batch: product, sum, countable power,
OPC and open extension already give ≈35 new pages (A-class, nearly free). Then: **closed extension**
(cheap, book #12, one page now and useful for witnesses); **arbitrary power** (with the product
transfer theorems generalised; needed for [0,1]^𝔠, ω^𝔠, the Helly space's ambient, [0,Ω) × I^I);
a **subspace** transfer for hereditary properties (saves part of 15 rows; cheapest as a set of
"hereditary" theorems rather than a full operator). Not quotients, cones or hedgehogs as operators
now; the bridged sum/wedge idea stays for a future study.

**(d) Parcelling.** One parcel = one class-C space, one or two class-B spaces, or 3–6 class-A/constructed
spaces, each with its full 44-column row, its page (definition, own theory, results), Lean under
`lean/TopologyByExample/Wip/` and content under its own `content/spaces/<id>/`. Parallel-safe:
distinct space directories and Wip files. **Serial** (an integrator per batch): `lean/TopologyByExample.lean`
and `lean/README.md`, the generated `ContentCheck.lean`/`SliceCheck.lean`, `content/property-order.yaml`,
`data/crosswalks/content--sources/differences.yaml` (pinned source differences), `conditions.yaml`, and
**new general theorems** (two parcels proving the same lemma is the main collision risk: keep a claimed-
theorem list per batch, and let a parcel that needs a missing general theorem either claim it or assert
the space-specific instance). Property groups are separate parcels but must be integrated before the
space batches branch. Use git worktrees per parcel if builds interfere (`lake build` in one checkout by
several agents is the practical bottleneck).

**(e) Tooling.** Pays for itself, in order:
1. **"What remains" report per space** (`content remaining <space>`): the derived row, the unsettled
   main cells, and for each its π-Base value with π-Base's derivation (theorems mapped to ours where they
   exist, flagged where not) and the book's mark; plus a suggested minimal set of values to assert
   (the greedy generating-set computation of `analyse.py`, run against *our* theory). This is the parcel
   brief generator.
2. **Scaffold for class A and constructed spaces**: from a π-Base id or a construction expression, write
   `index.md` (cross-ids, references, construction, conditions) and a Lean stub with the `TopCat`
   instance and the obvious instances.
3. **Theory-gap report per property group**: π-Base theorems inside the new vocabulary that our theory
   lacks (the frontier's `pibase_theorems_to_import`, restricted).
4. **Integrator script**: regenerate the generated files, run `content check`, pin new source
   differences with a stub note, list grid gaps.

What will not scale (measured now, 39 × 26): `content check` 4.1 s; `content grid` 1.7 s; site build
28.9 s (on the committed content; the working tree's build failed on the other agent's in-progress link);
frontier 201 s wall / 1,721 s CPU; `ContentCheck.lean` 4,364 lines / 268 KB, 2 s to build;
`SliceCheck.lean` 6,889 lines / 700 KB, 16 s; `MathlibCheck.lean` 1,141 lines, 6.5 s; a clean build of our
library ≈1 min 46 s wall (from a build log of 2026-11-30, not re-measured); our Lean is 87 files, 35k lines.
At ≈231 × 44 [est]: content check and site build grow roughly with cells × theorems, so perhaps
30–90 s and 3–5 min: acceptable. **The frontier tool will not scale**: its combination enumeration over
88 literals to size 6 grows ≈60× and its construction closure grows quadratically in spaces; restrict it
to property groups or switch it to a per-cell metric. **The grid page** (10k cells) needs grouping by
property family, filtering and probably one table per group. `ContentCheck.lean` will reach ≈30–40k
lines: split it by space (one generated module per space or per batch) so it builds in parallel and
diffs stay local. Slice checks are unaffected (the studies keep their properties; new spaces only add
witnesses). The pinned differences file grows by the ≈24 first-pass disagreements plus whatever we find.

## 5. Batches

### 5.1 First batch (28 pages), with the property phase alongside

**Status (2026-11-30): integrated.** 34 grid rows (the countable Fort space merged into the countable
successor ordinal row), every cell Lean-verified; see `notes/grid-completion/batch-1/`.

All class A except three easy B; each row on all 44 columns. Sources: book example numbers / π-Base ids.

| page | class | sources | own theory beyond the row (Lean-provable candidates) |
|---|---|---|---|
| real line | A | #28 / S25 | completeness and Baire category; connected subsets are intervals; σ-compact and not compact; uncountable; every open set a countable union of intervals |
| Euclidean plane | A | – / S176 | product of lines; ℝ² ∖ point connected while ℝ ∖ point is not (so ℝ ≇ ℝ²) |
| interval [0,1) | A | – / S210 | not compact, locally compact, OPC is [0,1] |
| closed half-plane | A | – / S225 | product ℝ × [0,∞) |
| circle | A | – / S170 | compact connected; fundamental group ℤ (in Mathlib); not homeomorphic to an interval |
| sphere S² | A | – / S169 | simply connected (if Mathlib supports it); compact metrizable |
| torus | A | – / S224 | product of circles |
| Cantor set | A | #29 / S26 | ≅ 2^ω; compact metrizable zero-dimensional perfect; every compact metric space is its continuous image (Mathlib has the surjection from ℕ → Bool) |
| Hilbert cube | A | #38 / S32 | countable power of [0,1]; universal for separable metrizable spaces (embedding, Mathlib-adjacent) |
| ℝ^ω | A | #36 (aliases #37, #108) / S30 | countable power; Polish; not locally compact; not normable |
| ℚ^ω | A | – / S146 | countable power; not locally compact; not completely metrizable |
| Baire space B(𝔠) | A | #104 / S102 | countable power of discrete ℝ; completely metrizable, not separable |
| finite discrete | A | #1 / S1, S189 | (family) |
| discrete, new instances | A | #3, #44 / S219 | instances of sizes ℵ₁, 2^𝔠 |
| indiscrete, new instances | A | #4 / S190, S193, S194 | instances on 3 points, ω, ℝ |
| particular point (family) | B | #8–#10 / S7, S8, S9 | path connected, hyperconnected; closures; compact iff finite |
| excluded point (family) | B | #13–#15 / S11, S12, S13 | compact; ultraconnected; scattered |
| cocountable ℝ | B | #20 / S17 | convergent sequences are eventually constant; not first countable; Lindelöf; hyperconnected |
| Fort space (family) | A | #23, #24 / S20, S154 | = OPC of a discrete space; countable case ≅ ω+1 |
| countable open ordinals [0,Γ) | A | #40 / S33 | Mathlib ordinal topology; metrizable, scattered |
| countable closed ordinals [0,Γ] | A | #41 / S34 | compact countable metrizable; Cantor–Bendixson rank |
| [0,ω₁] | A | #43 / S36 | OPC of ω₁; compact, not first countable at ω₁, normal |
| Tychonoff plank | A | #86 / S78 | product [0,ω₁] × [0,ω]; not normal (we already have `PlankNotNormal.lean`) |
| ω₁ × [0,ω₁] | A | – / S218 | product; not normal |
| right order topology (family) | A | #49, #50 / 12 π-Base instances | Mathlib upper topologies; ≈6 rows |
| OPC of ℚ | A | #35 / S29 | OPC; not Hausdorff |
| double pointed cocountable | A | #21 / S18 | product with the indiscrete pair |
| odd-even topology | A | #6 / S5 | ≅ ℕ × indiscrete pair |

Property phase alongside (§1.4): definitions and core theorems of the 18 first (serial), then the 39
existing spaces settled on them (parallel, ≈6–8 parcels), while batch 1 writes full rows.

### 5.2 The batches after it [est]

**Status (2026-11-30): batch 3 integrated.** 57 grid rows (183 in all) on 56 new pages and one new family
(closed-ray topologies; 12 families), every cell Lean-verified apart from the five existing open cells; the
minimal Hausdorff topology (#100) is the existing non-Urysohn row, and the wheel without its hub is deferred.
57 source spaces remain (`remaining --all`).

**Earlier: batch 2 integrated.** 53 grid rows (126 in all) on 51 new pages and two families,
every cell Lean-verified, drawn from plan batches 2–4 as `notes/grid-completion/batch-2/research.md` chose them
(the long lines, Niemytzki, the Michael line, sine curves, brooms and the earring were pulled forward).

| batch | pages | dominated by | parcels [est] |
|---|---|---|---|
| 2 | 51 | the remaining constructed and finite pages (17, nearly free: deleted integer, Hjalmar Ekdal, double pointed reals, ℚ with a focal point, sums, posets, R × ω…) and elementary non-Hausdorff or ℕ/ℝ topologies (either-or, compact complement, modified Fort, fortissimo, interval topologies, divisor, Khalimsky, ultrafilter topologies, Arens space, lines with many origins, bouquet of circles, ℝP²) | ≈17 |
| 3 | 43 | refinements of ℝ and the plane and the connectedness geometry: rational/irrational extensions, Michael line, telophase, double origin plane, deleted diameter/radius, half-disc, lattice and Arens-type squares, tangent disc, planks, concentric circles, sine curves, brooms, cages, wheels, radial topologies, butterfly space, earring, Warsaw circle | ≈25 |
| 4 | 43 | class C in ZFC: long lines (6 pages from one hard parcel), Niemytzki, Arens square, corkscrews, irrational slope, Golomb's and the prime integer topologies, minimal Hausdorff, Alexandroff square, [0,1]^𝔠, ω^𝔠, Helly, weak ℓ², Erdős space, KK fans, Gustin, Roy, Tangora, Duncan, Bing's G and Michael's subspace, Misra, σ-product, lexicographic orders, Ellentuck, Cohen's modification, van Douwen, Gao | ≈40 |
| 5 (tail) | 17 | class D and the longest C: Bernstein's connected set, Brian's stack, pseudo-arc, Miller's biconnected set (CH), the two Luzin sets (CH), Rudin's manifold, Hewitt's condensed corkscrew, Novak space, Peng–Wu group, Kannan–Rajagopalan–Hart, the countable box power of ℝ, Rudin's Dowker space and its Hewitt realcompactification, Pol's space, Solomon's space, Katětov's subspace of βℕ | ≈20+, with stalls |

Pull forward within batches by frontier rank: the long ray (one parcel unlocks six pages, rank 201), the
bouquet of circles, butterfly space, radial interval topology, deleted radius, Niemytzki plane, weak ℓ².

**Expected to need axioms or end as open cells:** the box power of ℝ^ω (normality and paracompactness
open in ZFC; known under CH or 𝔡 = 𝔠: independent-or-open cells), the two Luzin sets and Miller's
biconnected set (constructed under CH: `requires`), Rudin's nonmetrizable manifold (built from a van
Douwen line; whether its construction needs an axiom beyond ZFC is unchecked; 9 cells unknown to both
sources), and the cells neither source settles on Kannan–Rajagopalan–Hart,
KP Hart's space, Solomon's space, the σ-product, Peng–Wu (§3). βℕ ∖ ℕ is in neither source and is not
proposed.

**Size overall [est]:** ≈110–140 parcels for the spaces and 6–8 for the properties, against ≈32 parcels
for the four studies with parcels so far: roughly four times the work done, most of it routine.

## 6. Risks and unknowns

- **The grid rule makes each page all-or-nothing.** A single hard cell (second category of Tangora's
  space, pseudocompactness of a corkscrew) keeps a page out of a publishing build unless it is an open
  problem; "we could not formalise a known result" is not an open problem. Expect a tail of unpublished
  pages, or a decision on how to show them.
- **Theory volume.** π-Base has ≈230 theorems touching the new properties; ours must cover their
  projection. The "16% vs 33% direct" spread is exactly this: each missing general theorem turns into
  direct cells on many spaces.
- **Mathlib gaps that are whole parcels:** long line, box topology, regular open sets, pseudocompactness,
  Jones's lemma (Niemytzki), A. H. Stone's non-normality of ω^ω₁, Hewitt–Marczewski–Pondiczery
  (separability of [0,1]^𝔠), Morita's theorem, hereditary indecomposability (pseudo-arc), Bernstein-set
  constructions.
- **Contested definitions** (§1.3) must be settled before the property phase; a later change would ripple
  through every row.
- **Source errors.** 24 first-pass disagreements are pinned already; π-Base's deductions on rarely-studied
  spaces and the book's charts will yield more, each a differences entry and sometimes a research question.
- **Families can multiply rows** beyond §2.2 if the owner wants every book parameter value that changes a
  row (the ray topologies alone could reach ~10).
- **Prose volume:** ≈180 pages of definitions, descriptions and own theory through the Sonnet-writes /
  Opus-checks pipeline; the "love letter" pages are where the time goes, not the rows.
- **Tool scaling** (§4e): the frontier tool, the grid page, the single generated check file.
- **Parallel integration:** collisions on general theorems and generated files; build contention.
- **Estimates here are judgement**: the class of each space is from its description, not from an attempt
  to formalise it; a few B may prove C (the irrational slope and Golomb topologies, the corkscrews, the
  ultrafilter spaces), and a few C may stall.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
