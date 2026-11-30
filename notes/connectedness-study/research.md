# Connectedness study: research and framework design

Research note prepared by an AI agent (Claude) for planning the fifth study, dated 2026-11-30. It is
a working document, not reader-facing content. Other agents were editing documentation and records in
this checkout while it was written; nothing outside `notes/connectedness-study/` and `work/` was changed
and `lake build` was not run.

Source tags, as in the separation note: **[ML]** Mathlib at the pin (`lean/.lake/packages/mathlib`,
d747d52), checked by reading the source; **[πB]** the π-Base snapshot (`data/sources/pi-base/`), checked
with the package's deduction engine and enumerator; **[SS]** the book layer
(`data/sources/steen-seebach-2e/properties.yaml`); **[W]** Willard, *General Topology* (text cache
`work/refs/willard/`), cited by item; **[own]** the agent's own argument, unverified until formalised;
**[mem]** memory only. Confidence is marked where it is not high.

Data files beside this note (regenerate the first three with
`uv run python notes/connectedness-study/analyse.py`, which also re-checks every count below):

- `rows.csv`: the 41 consistent combinations, each with its class and its witness, the product of the
  base spaces above it.
- `base_spaces.csv`: the 13 base rows (12 meet-irreducible rows and the top row) and their spaces.
- `theory.csv`: the 13 basis clauses, how each is proved, and which are missing from π-Base.
- `grid-existing.csv`: the 27 existing spaces on the 7 new properties: value, which cells are asserted
  and how, which are derived, difficulty.
- `new-spaces.csv`: the 5 new base spaces on all 26 main properties, with what Mathlib has.
- `analyse.py`: the script. Raw enumerator outputs are in `work/connectedness/` (`core7.txt`,
  `core10.txt`).

Row order everywhere (10 properties): **C PC LC LPC TD TS ZD T0 T1 T2** = connected, path connected,
locally connected, locally path connected, totally disconnected, totally separated, zero-dimensional,
T₀, T₁, Hausdorff.

## Summary

1. **Property set:** the seven connectedness properties C, PC, LC, LPC, TD, TS, ZD, plus the existing
   T₀, T₁, T₂ (no grid cost: already settled everywhere; they make the theory say the classical things,
   TD ⇒ T₁, TS ⇒ T₂, ZD ∧ T₀ ⇒ TS). All ten hold of the empty space with the Lean statements chosen in
   §1 (`PreconnectedSpace X`; `∀ x y : X, Joined x y`; Mathlib's classes for the rest).
2. **Theory:** 41 of the 1024 combinations are consistent, all realised in ZFC, nothing open, no
   set theory. 13 irredundant clauses, all Horn. π-Base's projection allows 46: it lacks two easy
   theorems about non-T₀ spaces (**connected ∧ zero-dimensional ⇒ indiscrete**, and **locally connected ∧
   zero-dimensional ⇒ locally path connected**), so five pinned differences and a candidate upstream
   report.
3. **The main design finding: the theory is Horn after all, and one operator does all the work.** Every
   one of the ten properties is conjunctive under the **binary product of nonempty spaces**
   (P(X × Y) ⇔ P(X) ∧ P(Y)), connectedness and path connectedness included. So the realisable rows are
   closed under AND, every realisable row is the AND of the base rows above it, and its witness is the
   **product** of those base spaces. No split into classes, no bridging points, no new topological
   construction: the existing Horn framework (`Slices/Horn.lean`) needs only a `prod` constructor in
   `Expr`, a `ProdConjunctive` hypothesis in place of `SumConjunctive`, and nonempty base spaces. The
   owner's bridged sum also works (with sums for the disconnected rows and bridged sums for the
   connected ones, over the same base library; §3.4), and the **pointed wedge** is the operator to build
   when connectedness is merged with the compactness and separation properties, which products do not
   preserve (§5).
4. **Base library: 13 spaces, 8 existing, 5 new.** Existing: one-point space (top), discrete ℕ, ℚ,
   Mysior's space (totally separated, not zero-dimensional), the non-Urysohn space (totally
   disconnected, not totally separated), the lexicographic square (connected, locally connected, not
   path connected), the Sierpiński space and the indiscrete pair. New: **[0,1]** (trivial), the
   **cofinite topology on ℝ** (easy-medium), the **convergent sequence with two limits** (easy), the
   **comb space** (medium) and the **cone over the lexicographic square** (path connected, locally
   connected, Hausdorff, not locally path connected; medium-hard, the one hard parcel).
5. **Grid: 27 existing spaces × 7 new properties = 189 cells.** Most follow from theorems once a
   handful of facts are asserted: 18 of the 27 spaces are zero-dimensional and need at most one fact
   each (mostly easy; products, powers and sums none). Medium cells: cofinite ℕ not path connected (**Sierpiński's theorem**, not in Mathlib),
   the K-topology not locally connected and not path connected, the lexicographic square locally
   connected and not path connected, the one-point compactification of the rational sequence topology
   zero-dimensional. **No cell is unknown.**
6. **Recommendation:** a study `connectedness` (Lean `S5`) with the ten properties, the product as its
   operator, 13 base spaces. Fallback if the cone stalls: publish first the seven connectedness
   properties alone (16 rows, 9 base rows), whose only non-T₂ witness (the closed extension of the
   lexicographic square) is easy, and add T₀–T₂ when the cone lands (§6).

## 1. Properties and definitions

### 1.1 Mathlib at the pin [ML]

| property | Mathlib | statement | empty space | our Lean statement |
|---|---|---|---|---|
| connected | `PreconnectedSpace` (`Connected/Basic.lean:694`); `ConnectedSpace` (`:702`) adds `Nonempty` | `IsPreconnected univ`: no two disjoint open sets, each meeting the space, cover it | `PreconnectedSpace ∅` holds; `ConnectedSpace ∅` fails | `PreconnectedSpace X` (as the crosswalk already records) |
| path connected | `PathConnectedSpace` (`Connected/PathConnected.lean:578`): fields `nonempty` and `joined : ∀ x y, Joined x y` | any two points are joined by a path | `PathConnectedSpace ∅` fails | `∀ x y : X, Joined x y` (recommended; equivalent to the crosswalk's `IsEmpty X ∨ PathConnectedSpace X`, decision D3) |
| locally connected | `LocallyConnectedSpace` (`Connected/LocallyConnected.lean:34`) | every neighbourhood filter has a basis of open connected sets | holds (vacuous) | the class. Equivalent to "connected (not necessarily open) neighbourhood bases" (`locallyConnectedSpace_iff_connected_basis`) and to "components of open sets are open" (`locallyConnectedSpace_iff_connectedComponentIn_open`) |
| locally path connected | `LocallyPathConnectedSpace` (`Connected/LocallyPathConnected.lean:64`; renamed from `LocPathConnectedSpace` on 2026-06-21, the old module is deprecated) | neighbourhood bases of path connected sets | holds | the class |
| totally disconnected | `TotallyDisconnectedSpace` (`Connected/TotallyDisconnected.lean:54`) | every preconnected set is a subsingleton | holds | the class |
| totally separated | `TotallySeparatedSpace` (`:220`) | distinct points are separated by a partition into two open sets | holds | the class |
| zero-dimensional | `ZeroDimensionalSpace` (`InductiveDimension/Classes.lean:105`), an `abbrev` for `HasSmallInductiveDimensionLT X 1` (refactored 2026) | equivalent to a base of clopen sets (`zeroDimensionalSpace_iff_isTopologicalBasis_isClopen`) | holds (the docstring says so explicitly: strictly the empty space has dimension −1) | the abbrev; the content definition is the clopen base |

So with these statements **the empty space has all ten properties**, as the owner decided for
connectedness. Consequences:

- Every implication of the study holds with the empty space included; the Mathlib versions of
  "path connected ⇒ connected" and "connected ∧ locally path connected ⇒ path connected" are stated
  for `PathConnectedSpace`/`ConnectedSpace` and need a two-line wrapper with an `isEmpty_or_nonempty`
  split.
- Transfer theorems that fail on the empty space get the side condition `nonempty`: "a product is
  connected only if its factors are" (∅ × Y = ∅ is connected for every Y), and "a sum of two nonempty
  spaces is not connected". `conditions.yaml`'s `nonempty.implied_by` gains the seven negations
  (`~connected`, …, `~zero-dimensional`), and `nontrivial.implied_by` likewise (a subsingleton has all
  seven).

Mathlib facts the study uses (instances unless named):

- PC ⇒ C (`PathConnectedSpace.connectedSpace`, `PathConnected.lean:722`); LPC ⇒ LC
  (`LocallyPathConnected.lean:200`); C ∧ LPC ⇒ PC (`pathConnectedSpace_iff_connectedSpace`, `:125`).
- TS ⇒ TD (`TotallySeparatedSpace.totallyDisconnectedSpace`); TS ⇒ T₂
  (`TotallySeparatedSpace.t2Space`, `Connected/Separation.lean:31`); T₀ ∧ ZD ⇒ TS
  (`TotallyDisconnected.lean:379`); ZD ⇒ completely regular (`Separation/CompletelyRegular.lean:196`);
  completely regular ∧ countable ⇒ ZD (`:237`); T₂ ∧ TD ∧ weakly locally compact ⇒ ZD
  (`Separation/Regular.lean:907`); ED ∧ T₂ ⇒ TS (`ExtremallyDisconnected.lean:58`).
- Preconnected ∧ TD ⇒ subsingleton (`subsingleton_of_preconnected_totallyDisconnected`, a theorem,
  not an instance); subsingleton ⇒ discrete (`Subsingleton.discreteTopology`); discrete ⇒ LC, ZD, TS,
  Alexandrov-discrete; indiscrete ⇒ ZD and Alexandrov-discrete; finite ⇒ Alexandrov-discrete;
  Alexandrov-discrete ⇒ LPC (`AlexandrovDiscrete.locallyPathConnectedSpace`).
- Products: `ConnectedSpace`, `PreconnectedSpace` (`Basic.lean:771, 777`), `PathConnectedSpace`
  (`Prod.instPathConnectedSpace`), `LocallyConnectedSpace` (`Prod.locallyConnectedSpace`),
  `LocallyPathConnectedSpace` (`Prod.locallyPathConnectedSpace`), `TotallyDisconnectedSpace`
  (`Prod.totallyDisconnectedSpace`), and the Pi versions, including the exact criteria
  `Pi.locallyConnectedSpace_iff` and `Pi.locallyPathConnectedSpace_iff`. Converses come from
  `IsCoinducing.locallyConnectedSpace`, `IsQuotientMap.locallyPathConnectedSpace`, images of
  (pre)connected spaces and embeddings. **Missing:** product instances for `TotallySeparatedSpace` and
  `ZeroDimensionalSpace`, subspace instances for both, and sum instances for LC, TS and ZD (Mathlib has
  sums for LPC and TD).
- Convex subsets of real vector spaces are LPC (`Convex.locallyPathConnectedSpace`,
  `Topology/Algebra/Module/LocallyConvex.lean:111`); `unitInterval` has `ConnectedSpace`; ℚ has
  `TotallyDisconnectedSpace` (`Instances/RatLemmas.lean:81`); the Stone–Čech compactification of a
  discrete space is extremally disconnected (`Category/Stonean/Adjunctions.lean:33`).
- Not in Mathlib: TD ⇒ T₁ (easy), Sierpiński's theorem, the comb space, the long line, cones.
  `Counterexamples/TopologistsSineCurve.lean` proves the sine curve connected and not path connected,
  but the Counterexamples library is not built by the cache, so it would be adapted (and listed in
  `LICENSING.md`), as the Sorgenfrey line was.

### 1.2 The book and π-Base

The crosswalks already map all seven (`data/crosswalks/steen-seebach--mathlib/properties.yaml`
l. 422–580; π-Base P36, P37, P41, P42, P47, P48, P50). I checked them and agree, with one remark: the
π-Base Lean crosswalk entry for P42 still names `LocPathConnectedSpace` (deprecated alias; harmless).

| our property | book id (p.) [SS] | π-Base | note |
|---|---|---|---|
| connected | `connected` (28) | P36 | π-Base's definition admits ∅ |
| path connected | `path-connected` (29) | P37 | |
| locally connected | `locally-connected` (30) | P41 | |
| locally path connected | `locally-path-connected` (30) | P42 | chart header "Local Path Connected" |
| totally disconnected | `totally-disconnected` (31–32) | P47 | |
| totally separated | `totally-separated` (32) | P48 | |
| zero-dimensional | `zero-dimensional` (33) | P50 | book and π-Base unbundled (no T₀) |

**Name traps** (for `Conventions` and the crosswalk, never in the definitions):

- **"Totally disconnected."** Engelking (and π-Base's note cites him) calls our totally separated
  spaces "totally disconnected" and our totally disconnected spaces "hereditarily disconnected"
  [πB, P47/P48 descriptions]. Older texts also use "totally disconnected" for zero-dimensional. We
  follow the book, Willard (29.1) and Mathlib: components are points.
- **"Zero-dimensional."** Many authors include T₁ or Hausdorff; the book [SS] and π-Base do not, and
  Mathlib's class is unbundled and admits ∅. The book notes that zero-dimensional spaces are regular (in
  its unbundled sense), which matches Mathlib's ZD ⇒ completely regular.
- **"Arc connected."** The book's arcs are injective paths; the modern arc is an embedding (π-Base P95
  vs P38). Deferred anyway.
- **"Extremally disconnected."** The book's includes Hausdorff, Mathlib's does not (crosswalk:
  `different-concept`). Deferred.
- **"Locally connected."** "Connected im kleinen at every point" is equivalent globally, not
  pointwise; the definition should be the open-base one.
- **Book: "totally separated implies completely Hausdorff and Urysohn" (p. 32).** The book's "Urysohn"
  is functional separation. With our names: totally separated ⇒ Urysohn (T₂½), which the study uses as a
  theorem for the grid (§4.3, the non-Urysohn space).

### 1.3 The property set

**Recommended: C, PC, LC, LPC, TD, TS, ZD, T₀, T₁, T₂.** Considered and deferred:

| candidate | Mathlib | verdict |
|---|---|---|
| hyperconnected (irreducible) | `PreirreducibleSpace` | easy to add later: product-conjunctive, gives clauses with T₂ (hyperconnected ∧ T₂ ⇒ subsingleton); deferred to keep the first study small |
| ultraconnected | absent | deferred |
| arc connected, locally arc connected | absent-expressible | deferred: needs arcs as embeddings; for T₂ spaces arc connected = path connected, so the interesting rows are non-T₂ |
| totally path disconnected | absent-expressible | plausible later (product-conjunctive, hereditary); adds rows between TD and ¬PC |
| extremally disconnected | `ExtremallyDisconnected` (unbundled) | **not product-conjunctive** (βℕ × βℕ is not ED [mem]), so it would break the operator; defer to the wedge era |
| σ-connected, biconnected, dispersion point, hereditarily connected | absent | deferred; biconnected and dispersion points are good *pages* (Knaster–Kuratowski) rather than columns |
| regular, completely regular, Urysohn | existing | product-conjunctive, so a merge with the separation study up to completely regular uses the same operator (§5); not in the first study |

## 2. The theory

### 2.1 Counts

- **Ours: 41 of 1024 rows consistent** with the 13 clauses of §2.2; all 41 are realised (§3.3), so
  this is the exact ZFC theory. By class: 19 disconnected, 8 connected not path connected, 14 path
  connected.
- **π-Base's projection** (`enumerate --properties P36,P37,P41,P42,P47,P48,P50,P1,P2,P3`,
  `work/connectedness/core10.txt`): 46 consistent rows, 12 irredundant clauses, 24 witnessed by π-Base
  spaces and 22 "open". The 22 are almost all non-T₀ rows and sums: for example `0010000111` (LC, T₂,
  nothing else) is the lexicographic square plus a point, and `0000001000` (zero-dimensional only) is ℚ ×
  the indiscrete pair. π-Base does not combine spaces, so these are gaps, not disagreements.
- **The five rows π-Base allows and we refute**: `1000001000`, `1100001000`, `1010001000`,
  `1110001000`, `0010001000`. Each is non-T₀ and zero-dimensional, and either connected or locally
  connected. They are refuted by the two theorems π-Base lacks (checked: `pb.refute` finds no proof of
  either):
  - **connected ∧ zero-dimensional ⇒ indiscrete** [own, elementary]: the only clopen sets are ∅ and X,
    and they form a base;
  - **locally connected ∧ zero-dimensional ⇒ locally path connected** [own, elementary]: each component
    is open (LC), closed, and zero-dimensional and connected, hence indiscrete; so the space is a
    disjoint sum of indiscrete spaces.

  These go in `data/crosswalks/content--sources/differences.yaml` as slice differences from π-Base's
  projection; an upstream report is the owner's call.
- Seven-property version (no T₀–T₂): 16 consistent rows, 9 base rows (§6.3).

### 2.2 The basis (13 clauses, all Horn)

Priority order as the slice tooling sorts it (fewest literals first). `theory.csv` has the same table.
"New" means a new content theorem with a new (short) Lean proof.

| # | clause | basic fact | Lean |
|---|---|---|---|
| 1 | PC ⇒ C | | `PathConnectedSpace.connectedSpace` + empty case |
| 2 | LPC ⇒ LC | | instance |
| 3 | TS ⇒ TD | | instance |
| 4 | TD ⇒ T₁ | components are closed | **new, easy** |
| 5 | TS ⇒ T₂ | | `TotallySeparatedSpace.t2Space` |
| 6, 7 | T₂ ⇒ T₁, T₁ ⇒ T₀ | | existing content theorems |
| 8 | C ∧ LPC ⇒ PC | path components are open | `pathConnectedSpace_iff_connectedSpace` + empty case |
| 9 | C ∧ TD ⇒ LC | **chain**: C ∧ TD ⇒ discrete (a connected totally disconnected space has at most one point); discrete ⇒ LC | Mathlib theorem + instance |
| 10 | LC ∧ TD ⇒ ZD | **chain**: LC ∧ TD ⇒ discrete (components are open singletons); discrete ⇒ ZD | **new, easy** + instance |
| 11 | ZD ∧ T₀ ⇒ TS | | instance |
| 12 | C ∧ ZD ⇒ LPC | **chain**: C ∧ ZD ⇒ indiscrete; indiscrete ⇒ LPC | **new, easy** + instances (through Alexandrov-discrete) |
| 13 | LC ∧ ZD ⇒ LPC | components are open and indiscrete | **new, easy-medium** |

Secondary properties: `discrete` (exists), **`indiscrete`** (new; Mathlib `IndiscreteTopology`; the
existing general theorems `indiscrete-connected`, `indiscrete-not-t0`, `indiscrete-perfectly-normal`
become implications from it). Optionally `subsingleton` (`Subsingleton X`) if the owner prefers
"connected ∧ totally disconnected ⇒ at most one point" to be the stored theorem, with
"subsingleton ⇒ discrete" as the next link (decision D4).

All 13 are irredundant (`analyse.py` checks). They are equivalent to π-Base's 12 plus the two new
theorems (π-Base's "LC ∧ TD ⇒ LPC" follows from 10 and 13).

**Non-Horn facts and how to record them.** Inside the study there are none: "connected and totally
disconnected implies at most one point" becomes the Horn implication C ∧ TD ⇒ discrete (or ⇒
subsingleton) into a secondary property, and the chains carry its consequences to the main properties.
That is exact: a chain resolvent is a theorem about every space, and no side condition is involved. The
only statements that need side conditions are about operators: "a product is connected only if its
factors are" (needs nonempty factors) and "a sum of two nonempty spaces is not connected"; these are
transfer theorems with `conditions: [arg1.nonempty, arg2.nonempty]`, which the basis never contains. A
statement such as "a nontrivial connected T₁ space is not totally disconnected" is the contrapositive of
clause 9 with `nontrivial`, so it never needs to be stored. Facts like "a connected completely regular T₁
space with two points has at least 𝔠 points" are about cardinality (secondary properties `countable`,
`finite`); they are not clauses of the study but do settle grid cells (§4).

### 2.3 Operators

For nonempty arguments (X, Y). "iff" = the result has the property iff all arguments do; ✓/✗ = always
/ never (for nonempty, resp. nontrivial, arguments).

| operator | C | PC | LC | LPC | TD | TS | ZD | T₀ T₁ T₂ |
|---|---|---|---|---|---|---|---|---|
| disjoint sum X ⊕ Y | ✗ | ✗ | iff | iff | iff | iff | iff | iff |
| **product X × Y** | iff | iff | iff | iff | iff | iff | iff | iff |
| countable power X^ℕ | iff | iff | iff X LC ∧ X C | iff X LPC ∧ X PC | iff | iff | iff | iff |
| open extension X* | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ | T₀ iff; T₁, T₂ ✗ |
| one-point compactification | no clean rule; X* LC ⇒ X LC, X* LPC ⇒ X LPC (X is open); X TD ∧ WLC ∧ T₂ ⇒ X* ZD | | | | | | | existing |
| **pointed wedge** X ∨ Y (any base points) | iff | iff | iff | iff | iff | iff | iff | iff |
| **bridged sum** X ∪ [0,1] ∪ Y | iff | iff | iff | iff | ✗ | ✗ | ✗ | iff |
| quotient cone CX | ✓ | ✓ | iff | iff | ✗ | ✗ | ✗ | iff |

Sources and arguments:

- **Product** [W 26.10, 27B.2, 27.13, 29.3; ML instances]: ⇐ by Mathlib instances for C, PC, LC, LPC, TD,
  T₀–T₂ (the project has `t0Space_prod_iff` etc. in `Operators/Product.lean`); TS and ZD ⇐ are new
  (clopen boxes) and easy. ⇒: projections are continuous open surjections (images of connected and path
  connected spaces; quotient maps preserve LC and LPC), and X embeds as X × {y} (TD, TS, ZD, T₀–T₂ are
  hereditary). Confidence high.
- **Countable power**: Mathlib's `Pi.locallyConnectedSpace_iff`, `Pi.locallyPathConnectedSpace_iff`;
  the rest as for products.
- **Open extension** X* = X ∪ {p}, opens ∅ and U ∪ {p} [own]: t ↦ p for t > 0, t ↦ x at 0 is a path
  (preimages of open sets are (0,1] or [0,1]); the same inside each basic neighbourhood U ∪ {p}, so LPC.
  Not T₁ ⇒ not TD; a clopen set is ∅ or X*, so ZD would make X* indiscrete, but {p} is open. These two
  "always" transfers (PC, LPC) are what the grid needs for the two open extensions.
- **Wedge** X ∨ Y = (X ⊕ Y)/(x ∼ y) [own, medium confidence on the full list]: X and Y embed (the
  inclusion is continuous and an embedding: an open U ⊆ X extends to U, or U ∪ Y if it contains x) and are
  retracts (collapse the other summand to the glued point; continuous by the quotient property). So
  hereditary and image-closed properties give ⇒. ⇐: C, PC (union of two connected sets with a common
  point); LC, LPC, ZD at the glued point (take U ∪ V from bases at x and y); TD (a connected set meeting
  both X∖{x} and Y∖{y} has a retract image that is not a point); TS (separate across the glued point by
  a clopen set of one summand); T₀, T₁, T₂ (case check; T₀ holds even at non-closed points). **The choice
  of base points does not matter for these ten.** It matters for normality-type properties (§5).
- **Bridged sum** B = wedge(wedge(X, [0,1]) at 0, Y at 1) [own]: its row is the AND of X's, Y's and
  [0,1]'s, so it kills exactly TD, TS, ZD. Bridging is wedging with an arc; the arc adds nothing for the
  other properties. Points again do not matter for the ten.
- **Quotient cone** CX = X × [0,1] / X × {1} [own]: contractible; at the apex, for any open U ∋ apex, the
  set of (x,t) with {x} × [t,1] ⊆ U is open (tube lemma on the compact {x} × [t,1]) and star-shaped, so
  the apex has path connected neighbourhood bases **for every X**; elsewhere CX is locally X × [0,1). T₂
  iff X T₂ (separate the apex from (x,t) by levels).

  **Which cone.** For compact X the quotient cone is OnePoint(X × [0,1)) and is compact; that is the only
  case the study uses. For non-compact X the quotient cone is not first countable at the apex (e.g. over
  discrete ℕ it is a hedgehog with the quotient topology) and not metrizable, while the *metric cone* of a
  bounded metric space (apex neighbourhoods are tubes X × (1−ε, 1]) is metrizable. On the ten properties
  of this study the two agree. On the 19 existing ones, for compact X: compact, Lindelöf, σ-compact,
  countably and sequentially compact, WLC ✓; FC, SC, separable, metrizable, T₀–T₂, Urysohn, regular, CR
  iff X (normal ✓ when X is T₂); PN iff X PN (PN × metrizable is PN, and closed maps preserve PN [mem]);
  **CN can fail even when X is CN** (Katětov, §4.2: X × [0,1) CN forces X PN). The quotient cone is not
  needed as an `Expr` operator (§3.5).

## 3. The decision procedure

### 3.1 The idea

The owner's question was how to decide combinations containing "connected" when sums destroy
connectedness. The answer for this property set: **use a different meet operator.** A binary operator
`⊗` on nonempty spaces is *conjunctive* for a property P if P(X ⊗ Y) ⇔ P(X) ∧ P(Y). If every property of
a study is conjunctive for one operator, the realisable rows are closed under AND and everything in
`Slices/Horn.lean` goes through verbatim with `⊗` in place of `⊕`: the theory is Horn, the base rows are
the meet-irreducibles, and every realisable row is the meet of the base rows above it, witnessed by the
`⊗`-combination of those base spaces. The binary product is conjunctive for all ten properties (§2.3).

So **the classes collapse**: there is no need to decide by the value of C or PC and use different
operators. `rows.csv` lists the product witness for all 41 rows. Disconnected rows come out as products
with a disconnected factor (e.g. `0000000111` is discrete ℕ × ℚ × Mysior × non-Urysohn × lexicographic
square × comb × cone × [0,1], which is Hausdorff and has none of the other seven), connected rows as
products of connected factors.

The class sizes, for comparison with the owner's picture: 19 disconnected rows, 8 connected-not-path-
connected, 14 path connected; within each class the rows are AND-closed on the other properties, as
expected, and the same is true across classes.

### 3.2 Lean: what to prove once, what per study

**Generic (once), in `Slices/Basic.lean`, `Slices/Horn.lean`, `Slices/Open.lean`:**

| declaration | content | difficulty |
|---|---|---|
| `Expr.prod (e f)` | new constructor; `eval` → `TopCat.of (eval e × eval f)`; `row` → `row e ⊓ row f`; `leaves` → append | low |
| `SpaceProperty.ProdConjunctive P` | `∀ X Y [Nonempty X] [Nonempty Y], P.Holds (X × Y) ↔ P.Holds X ∧ P.Holds Y` | low |
| `Realises.prod` | nonempty X, Y realising r, s ⇒ X × Y realises r ⊓ s | low |
| `inductive Combinator \| sum \| prod`, `Expr.combineList` | `sumList` generalised | low |
| `SliceData.combinator : Combinator := .sum` | new field with default, so S1–S4 are untouched at source level | low |
| `Expr.Within c e` (decidable) | every internal node of `e` is the combinator `c`; `witnessExpr` lies within `D.combinator` | low |
| `Expr.nonempty_eval` | a `prod`-only expression over nonempty base spaces denotes a nonempty space | low |
| `Expr.realises_eval` (restated for `Within .sum`) and `Expr.realises_eval_prod` (`Within .prod`, `ProdConjunctive`, nonempty bases) | the two evaluation theorems | low |
| `SliceData.Library.nonempty` | a field for prod slices (or a separate `NonemptyLibrary` extending `Library`) | low |
| `realises_of_solve_eq_witness_prod`, `solve_correct_prod`, `exists_realises_iff_consistent_prod`, and the `solveExcept` twins in `Open.lean` | as the existing ones, with `ProdConjunctive` and nonempty bases | low |

The existing theorems keep their statements (their proofs gain a `Within .sum` step). Alternative, if
the owner wants Basic/Horn untouched: a separate `Slices/Product.lean` with its own `PExpr`; simpler to
review, but merged studies will later want sums, products and wedges in one `Expr`, so I recommend the
constructor. For the later wedge, `Expr.eval` must produce pointed spaces (`B : ι → Σ X : TopCat, X`, or
a `TopCat` with a chosen point), with the wedge's base point the left argument's.

**Per study (`Slices/S5.lean`, `Slices/S5/Complete.lean`, as for S4):**

- the ten `SpaceProperty`s and `prodConjunctive : ∀ i, (prop i).ProdConjunctive` — ten iff lemmas,
  three already in `Operators/Product.lean` (T₀–T₂), seven new (mostly Mathlib instances plus converses;
  TS and ZD need short proofs): **low**, ~250 lines;
- `holds_of_homeomorph` (as S4): low;
- `data : SliceData 10 13` with `combinator := .prod`, the 13 clauses, the base rows, `valid` (each
  clause from the content theorems), `covers` by `decide +kernel` (1024 rows × 13 clauses × 13 base rows:
  smaller than S3's 2048 rows, so seconds);
- the library: the 13 spaces with `Nonempty` instances and `realises_*` lemmas from the space files;
- `S5.solve_correct_library`, `S5.exists_topCat_realises_iff_consistent`, `S5.ncard_setOf_realisable`
  (= 41).

**Python** (`src/topology_by_example/slices.py`, `content.py`): a slice field `combine: product`
(default `sum`); `decide` builds the left-nested product of the base spaces above the row; the witness
check evaluates it with the product transfer theorems. One tooling gap: those transfers carry the
condition `nonempty` on their arguments, and conditions are never derived, so the row of a nested
product cannot be evaluated today. Fix: let `evaluate` establish `nonempty` for a `product` (or `sum`)
node whose arguments have it (a small rule "the product of nonempty spaces is nonempty", proved in the
generated Lean check), and record `nonempty` as a condition of every base space. The theory guard and the
π-Base cross-check work unchanged (with the five pinned differences).

### 3.3 Every combination's witness

All 41, with expressions, are in `rows.csv` (`analyse.py` checks that each row is the meet of the base
rows above it). A few for orientation:

| row | meaning | witness |
|---|---|---|
| `1111111111` | top | one-point space |
| `1111001000` | indiscrete, ≥ 2 points | indiscrete pair (base) |
| `1000000111` | connected T₂, nothing else (sine curve, K-topology) | lexicographic square × comb × cone × [0,1] (lexicographic square × comb suffices) |
| `1100000110` | path connected T₁, not LC, not T₂ | comb × cone × cofinite ℝ × [0,1] (comb × cofinite ℝ suffices) |
| `0000001000` | zero-dimensional only (π-Base "open") | discrete ℕ × ℚ × indiscrete pair |
| `0011001000` | locally path connected, ZD, not connected, not T₀ (sum of indiscrete spaces) | discrete ℕ × indiscrete pair |

(The canonical witness uses *all* base spaces above the row, as the existing algorithm does; shorter
products often exist, as noted.) **No combination resists the scheme.**

### 3.4 The owner's bridged sums, checked

They work, with two operators: for a row with C = 0, the **sum** of the base spaces above it (sums are
conjunctive on LC, LPC, TD, TS, ZD, T₀–T₂ and make C, PC false); for a row with C = 1, the **bridged
sum** of the base spaces above it, all of which are connected (bridging is conjunctive on C, PC, LC, LPC,
T₀–T₂ and makes TD, TS, ZD false). This is correct because every connected row other than the top row and
the indiscrete row has TD = TS = ZD = 0 (clauses 9, 3, 12), and those two rows are base rows and need no
combination. So the observation that "bridging only yields a connected space when each summand is
connected" is right, and harmless: every base row above a connected row is connected. The local
properties do **not** depend on the attachment points (LC and LPC at the attachment point reduce to the
summand's local base there, and both are global iff's; §2.3). The same 13 base spaces serve.

Why not use it: it needs an adjunction-space construction in Lean (a quotient of X ⊕ [0,1] ⊕ Y, ten
transfer proofs through quotient neighbourhoods), base points in the library, and a two-operator
algorithm with a case split in `Covers` — all to compute what the product computes with Mathlib's
instances. Its natural successor, the **wedge**, is the operator to build for merges (§5), and the
bridged sum is then just a wedge with [0,1].

### 3.5 What `Expr` should grow by

For this study: `prod` only. Not needed now: `wedge` (merges), `cone` (it would make [0,1] = C(point),
comb ≈ C(convergent sequence) and the lexicographic cone derived, saving three base spaces, but needs a
quotient construction and 26 transfer theorems; not worth it), `bridge`.

## 4. Witnesses and the grid

### 4.1 Base library (row order C PC LC LPC TD TS ZD T₀ T₁ T₂)

| # | row | space | status | values to assert (the rest derived) | difficulty |
|---|---|---|---|---|---|
| 0 | `1111111111` | one-point space (top) | existing | none (discrete and indiscrete) | trivial |
| 1 | `0011111111` | discrete ℕ | existing | ¬C | trivial |
| 2 | `0000111111` | ℚ | existing | ZD (countable CR) | easy |
| 3 | `0000110111` | Mysior's space | existing | TS (the wedges U_x are clopen: `Mysior.isClopen_wedge` exists); ¬ZD from ZD ⇒ CR and the existing ¬CR | easy |
| 4 | `0000100111` | countable non-Urysohn space | existing | TD; ¬TS from **TS ⇒ Urysohn** (new easy theorem) | easy |
| 5 | `0000100110` | **convergent sequence with two limits** | new | TD; 19-row as cofinite ℕ | easy |
| 6 | `1010000111` | lexicographic square | existing | C (existing general theorem), LC, ¬PC | easy-medium |
| 7 | `1100000111` | **comb space** | new | PC, ¬LC; compact metrizable | medium |
| 8 | `1110000111` | **cone over the lexicographic square** | new | PC, LC, ¬LPC; T₂, FC, ¬separable, ¬CN | medium-hard |
| 9 | `1111000100` | Sierpiński space | existing | C, LPC | trivial |
| 10 | `1111000110` | **cofinite topology on ℝ** (book #19) | new | PC, LPC; 19-row in `new-spaces.csv` | easy-medium |
| 11 | `1111000111` | **[0,1]** | new | C, PC, LPC, ¬TD; all 19 true | trivial |
| 12 | `1111001000` | two-point indiscrete space | existing | none (indiscrete) | trivial |

Choices and alternatives (decision D5):

- **Row 3 is an existing space.** Mysior's space turns out to be totally separated but not
  zero-dimensional, a row usually illustrated by Erdős space or Roy's lattice subspace (both much
  harder). [own, high confidence: isolated points and the wedges U_x are clopen and separate every
  pair; ZD would make it completely regular.]
- **Row 4**: the existing non-Urysohn space; π-Base's classic is the punctured Knaster–Kuratowski fan.
- **Row 5**: the two-limit sequence is the ω+1 version of π-Base S000037 (ω₁+1 with the endpoint
  doubled); ℚ with a doubled origin also works but is not compact.
- **Row 7**: Warsaw circle or the closed infinite broom have the same row; the comb is the simplest.
  ¬LC: in a ball of radius ½ about (0,1) the component of (0,1) is the vertical segment {0} × (½, 1], not
  a neighbourhood.
- **Row 8**: π-Base knows only the long circle (S000196, OnePoint of the open long ray) for "path
  connected, locally connected, Hausdorff, not locally path connected". The cone is easier in Lean: the
  long circle needs the long ray's path connectedness, a transfinite gluing of paths. I found no metric
  example; complete metric connected locally connected spaces are arcwise connected [mem:
  Moore–Menger–Mazurkiewicz], so a metric one would have to be incomplete. **Model:**
  `OnePoint (LexicographicSquare × Set.Ico (0:ℝ) 1)`, which for compact L is the cone. Its values:
  - PC: s ↦ (x, t + s(1 − t)) for s < 1 and ∞ at s = 1 tends to ∞ because compact subsets of L × [0,1)
    lie in L × [0, 1 − ε];
  - LC: at ∞, {∞} ∪ L × (1 − ε, 1) is a neighbourhood base of connected sets (unions of segments
    through ∞); elsewhere L × [0,1) is LC (Mathlib) and open;
  - ¬LPC: L × [0,1) is open, so it would be LPC, so L would be LPC (quotient), hence path connected;
  - 19-row: compact, T₂ (OnePoint of a WLC T₂ space), so normal, CR, regular, Urysohn; FC (at ∞ the
    sets above with ε = 1/n); ¬SC, ¬separable (open subspace L × (0,1)); ¬metrizable; sc (compact ∧ FC);
    **¬CN by Katětov's theorem**, own proof in §4.2; ¬PN follows.
- **Row 10**: line with two origins or the telophase topology (book #73) have the same row; the cofinite
  topology is in Mathlib (`CofiniteTopology ℝ`) and every injection [0,1] → U into a cofinite U is a
  path.

### 4.2 Two general theorems the witnesses need

- **Sierpiński's theorem** (for [0,1]): [0,1] is not the union of countably many (≥ 2) pairwise disjoint
  nonempty closed sets [W 28E.2 states it for all continua]. Proof for the interval [own, standard]: let F
  be the union of the boundaries of the pieces; F is closed (its complement is the union of their
  interiors) and nonempty; by Baire some boundary ∂F_n contains a nonempty relatively open set I ∩ F;
  a component J of I ∖ F_n with an endpoint in I lies in the interior of a single F_m (it misses F, and
  the interiors are disjoint open sets), so its endpoint is in F_m ∩ F_n. **Medium**, ~300 lines; Mathlib
  has Baire (`BaireSpace`, `nonempty_interior_of_iUnion_of_closed`). Needed only for cofinite ℕ ¬PC (the
  fibres of a path are closed, disjoint and countably many). Deserves a page.
- **Katětov's theorem** (the half used): if X × Y is completely normal and Y has a nontrivial convergent
  sequence y_n → y₀, then every closed F ⊆ X is a G_δ [mem for the attribution; own proof]. Proof: in the
  open subspace Z = X × Y ∖ (F × {y₀}) the sets A = (X ∖ F) × {y₀} and B = F × {y_n : n ≥ 1} are closed
  and disjoint; take disjoint open U ⊇ A, V ⊇ B; with W_n = {x : (x, y_n) ∈ V} and G_m = ⋃_{n ≥ m} W_n,
  F = ⋂ G_m (a box N × (neighbourhood of y₀) ⊆ U at x ∉ F keeps x out of W_n for large n). **Medium**,
  ~200 lines; with X = L normal and not perfectly normal (both existing Lean facts) it gives the cone's
  ¬CN.

### 4.3 The existing 27 spaces on the seven new properties

Full table with methods: `grid-existing.csv`. Rows (C PC LC LPC TD TS ZD):

| row | spaces |
|---|---|
| `1111111` | one-point space |
| `0011111` | discrete ℕ, discrete ℝ |
| `0000111` (zero-dimensional) | ℚ, Arens–Fort, Baire space, double arrow, ω₁, ω₁^ℕ, Sorgenfrey line and plane, rational sequence topology and its compactification, βℕ, the four Franklin–Rajagopalan spaces |
| `0000110` | Mysior's space |
| `0000100` | non-Urysohn space |
| `1010000` | cofinite ℕ, lexicographic square |
| `1000000` | K-topology |
| `1111000` | Sierpiński space, both open extensions |
| `1111001` | indiscrete pair |

How they are established:

- **Zero-dimensional spaces (15)**: one asserted fact each, ZD (or TS for βℕ), except the products,
  powers and sums, which come from the ZD transfers; TS and TD then follow, and ¬C, ¬LC follow from
  C ∧ TD ⇒ discrete and LC ∧ TD ⇒ discrete with an existing value that rules out discreteness (discrete
  ⇒ metrizable, FC, WLC are existing theorems; e.g. ω₁ is not metrizable, Baire space not WLC). The
  double arrow is the one where ¬discrete needs ¬finite (or a direct ¬C). Arens–Fort and ℚ need no fact
  at all once "countable completely regular ⇒ zero-dimensional" (Mathlib instance) is a theorem.
  Difficulty: easy each; ZD of the rational sequence compactification is medium-easy (a transfer
  "X TD ∧ WLC ∧ T₂ ⇒ OnePoint X TD", then Mathlib's compact T₂ TD ⇒ ZD).
- **Connected spaces**: the open extensions get everything from two new "always" transfers (PC, LPC);
  Sierpiński and the indiscrete pair are trivial.
- **The medium cells**:
  - cofinite ℕ ¬PC: Sierpiński's theorem (medium). C and LC are easy (every nonempty open set is an
    infinite cofinite space). This is the classical example.
  - K-topology: C (easy: (−∞, 0] and (0, ∞) carry the usual topology, and 0 is in the closure of the
    second); ¬PC (easy-medium: path components are (−∞, 0] and (0, ∞); a path through 0 into (0, ∞)
    would have a compact image containing a closed infinite discrete subset of K); ¬LC (medium-easy: at
    0 every finite union of the intervals (1/(n+1), 1/n) splits off, so the component of 0 in
    (−1/N, 1/N) ∖ K is (−1/N, 0]). The notes' claim "connected, not path connected" is confirmed
    [own, high].
  - lexicographic square: LC (open order intervals of a dense complete order are connected; the
    existing `ordered_connected_space` argument applies to intervals); ¬PC (a path's image is connected,
    so an order interval, containing uncountably many disjoint open vertical segments, whose preimages are
    disjoint nonempty open subsets of [0,1], contradicting separability; Mathlib
    `Set.PairwiseDisjoint.countable_of_isOpen`). Easy-medium. The notes' claim is confirmed [own, high].
  - Mysior TS, non-Urysohn TD: easy.
- **Mysior's space and the Franklin–Rajagopalan space need no local connectedness argument**: both are
  totally disconnected and not discrete, so not locally connected (clause 10's chain). The brief expected
  these to be hard; they are not.
- **Sources**: π-Base values agree with all of these where the space has a π-Base id (checked for the
  connected ones: cofinite ℕ S000015 `1010000110`, Sierpiński `1111000100`, indiscrete pair
  `1111001000`, lexicographic square `1010000111`; the zero-dimensional ones are standard). Book chart
  cells were not compared cell by cell; the content check will do that through the cross-ids.

### 4.4 Optional famous spaces (pages, not base spaces)

Rows on the ten in `analyse.py` (`SPACES`); all are products of base rows, so none is needed by the
algorithm.

| space | row | Lean | note |
|---|---|---|---|
| topologist's sine curve | `1000000111` | easy-medium: C, ¬PC adaptable from Mathlib Counterexamples; ¬LC medium-easy; compact metrizable | the canonical "connected, not path connected" page |
| Cantor set | `0000111111` | easy (Mathlib `Instances/CantorSet.lean`; compact metrizable ZD) | |
| ℝ | `1111000111` | trivial | |
| long line / long ray | `1111000111` | hard (path connectedness across ω₁ segments) | connected, LPC, hence path connected; famous for metrizability, not connectedness |
| extended long ray | `1010000111` | medium-hard | alternative to the lexicographic square |
| long circle | `1110000111` | hard | π-Base's only witness of base row 8 |
| Warsaw circle | `1100000111` | medium-hard | |
| Knaster–Kuratowski fan, punctured fan | `1000000111`, `0000100111` | **hard** (the dispersion point argument needs a careful Cantor-set construction; ~1500+ lines) | the page for "biconnected / dispersion point" if those are ever added |
| Golomb space, Bing's space | `1000000111` | hard (connectedness of Golomb's arithmetic-progression topology is elementary number theory; non-local-connectedness is a recent result [mem: Banakh et al.]) | countable connected Hausdorff spaces |
| Erdős space | `0000110111` | medium-hard | alternative to Mysior |

## 5. Set theory, open problems and the existing properties

- **Within the study: nothing independent, nothing open.** Every consistent row has a ZFC witness built
  from five new and eight existing ZFC spaces.
- **Meeting the 19 existing properties only through the grid** costs nothing beyond §4: the new
  spaces' 19-rows are settled (two are compact metrizable, three need a few facts each; the cone's ¬CN is
  the only non-trivial one), and the existing spaces' new values are settled. The grid will expose
  **mixed implications** that a future merge would need as clauses: T₂ ∧ TD ∧ WLC ⇒ ZD (Mathlib),
  ZD ⇒ CR (Mathlib), TS ⇒ Urysohn (needed now), LC ∧ TD ⇒ discrete ⇒ metrizable, LC ∧ ZD ⇒ (sum of
  indiscrete spaces) FC, WLC, PN, C ∧ TD ⇒ everything. The slice check's theory guard projects only onto
  the study's properties, so these do not disturb it.
- **Merges** (not planned now; for the design record):
  - The product is conjunctive (nonempty factors) for FC, SC, separable, metrizable, T₂, compact,
    σ-compact, sequentially compact, WLC, T₀, T₁, Urysohn, regular, CR, but **not** for Lindelöf,
    countably compact, normal, completely normal, perfectly normal. So connectedness can be merged with
    the separation study up to completely regular, and with S1/compactness minus Lindelöf and countable
    compactness, using products alone.
  - The **pointed wedge at closed points** is conjunctive for all 26 [own, unverified for normal, CN, PN
    and regular; each looks routine: a closed set of X ∨ Y is a pair of closed sets, and the glued point
    can be put on whichever side of a separation needs it]. With it, the merged theory of all 26 would
    again be Horn, witnesses being wedges of base spaces. Point choice matters there: glue at closed
    points. The indiscrete pair has no closed point, so wedges with it need checking (the separation
    properties are the delicate ones). This is where the owner's "careful choice of bridging points"
    becomes real.
  - Open rows would be inherited, not new: a connected space with Nyikos's properties exists iff a Nyikos
    space does (wedge it with [0,1]; first countability, separability, countable compactness and
    non-compactness survive). Likewise for Ostaszewski/Weiss and L-space families.
  - One classical independent statement involves connectedness — a compact connected linearly ordered
    ccc non-separable space is a Suslin continuum — but it needs "linearly orderable" and ccc; with main
    properties only, "compact, connected, perfectly normal, non-metrizable" is realised in ZFC by the cone
    over the double arrow [own: PN × metrizable is PN and the collapse is a closed map].

## 6. Recommendation

### 6.1 The study

- **Name** "Connectedness", id `connectedness`, `lean_name: S5`, `in_progress` until done.
- **Properties** (new main): connected, path connected, locally connected, locally path connected,
  totally disconnected, totally separated, zero-dimensional; plus T₀, T₁, Hausdorff (existing main).
  New secondary: indiscrete. Existing secondary: discrete.
- **Basis**: the 13 clauses of §2.2 (ten implications, three chains). Five pinned differences from
  π-Base.
- **Operator**: binary product (`combine: product`).
- **Base library**: 13 spaces (§4.1), five new.
- **Theorems**: `S5.solve_correct_library`, `S5.exists_topCat_realises_iff_consistent`,
  `S5.ncard_setOf_realisable` (41).

### 6.2 Parcels

New Lean can be written in parallel under `lean/TopologyByExample/Wip/` and integrated later.

| parcel | content | depends on | difficulty |
|---|---|---|---|
| A | property records (7 main, `indiscrete` secondary), forms, cross-ids, conventions notes (name traps of §1.2), `conditions.yaml` `implied_by` additions | – | low |
| B | basis theorems: TD ⇒ T₁, LC ∧ TD ⇒ discrete, C ∧ TD ⇒ discrete, C ∧ ZD ⇒ indiscrete, LC ∧ ZD ⇒ LPC, indiscrete ⇒ C/LPC/ZD, discrete ⇒ LC/LPC/TS/ZD, wrappers for PC ⇒ C and C ∧ LPC ⇒ PC; plus TS ⇒ Urysohn, ZD ⇒ CR, countable ∧ CR ⇒ ZD, T₂ ∧ TD ∧ WLC ⇒ ZD for the grid | A | low (~300 lines) |
| C | transfers: product (7 iff, TS and ZD new), sum (LC, TS, ZD new; C, PC ✗ with conditions), countable power (ZD, TS, TD), open extension (PC, LPC ✓), one-point compactification (LC, LPC to X; TD/ZD from X) | A | low (~400 lines) |
| D | framework: `Expr.prod`, `ProdConjunctive`, `Combinator`, `Within`, `_prod` theorems in Basic/Horn/Open; Python `combine`, product witnesses, condition propagation for `nonempty` | – | low-medium (~250 Lean lines + tooling) |
| E | [0,1], cofinite ℝ, two-limit sequence (spaces, 26-rows) | B, C | trivial / easy-medium / easy |
| F | comb space | B | medium (~400 lines: closedness, PC, ¬LC) |
| G | lexicographic square: LC, ¬PC | B | easy-medium (~200) |
| H | Katětov's theorem (the G_δ half) | – | medium (~200) |
| I | cone over the lexicographic square | C, G, H | medium-hard (~500) |
| J | Sierpiński's theorem; cofinite ℕ ¬PC, C, LC | – | medium (~350) |
| K | K-topology C, ¬PC, ¬LC | B | medium-easy (~250) |
| L | the other grid facts (15 ZD facts, Mysior TS, non-Urysohn TD, Sierpiński, rational sequence compactification ZD) | B, C | easy each (~400 total) |
| M | slice record, `Slices/S5.lean`, `S5/Complete.lean`, differences pinned, site check | D, E, F, I, L | low-medium |
| N (optional) | topologist's sine curve, Cantor set, ℝ pages | B | easy-medium |

Critical path: D and I (with G and H). Everything else is parallel and mostly easy.

### 6.3 Fallback first study

If the cone (parcel I) stalls: publish the **seven connectedness properties alone** first. Its theory
is the projection of the 41 rows: **16 consistent rows, 9 base rows**
(`0000100 0000110 0000111 0011111 1010000 1100000 1110000 1111000 1111001` + top). Its basis is the
eight clauses of §2.2 that mention only the seven (1, 2, 3, 8, 9, 10, 12, 13) **plus one chain through
T₀**: TD ∧ ZD ⇒ TS, as [TD ⇒ T₁, T₁ ⇒ T₀, ZD ∧ T₀ ⇒ TS] (without it the eight clauses allow 19 rows,
e.g. `0000101`; checked). Its
"path connected, locally connected, not locally path connected" witness need not be Hausdorff: the
**closed extension of the lexicographic square** (add a point p whose only neighbourhood is the whole
space; book's "closed extension topology") is path connected (t ↦ x for t < 1, p at 1), locally
connected, not LPC, T₀ — easy given parcel G. T₀–T₂ are then added when the cone lands, which
re-derives the ten-property study. The grid cost is the same either way.

### 6.4 Risks

- **The cone** (medium-hard) is the only witness without an easy alternative; the fallback covers it.
- **Sierpiński's theorem** (medium) is needed for one grid cell (cofinite ℕ ¬PC); without it that cell
  would be an explicit `unknown` with a known answer, which the grid rule allows but the site would show as
  unformalised.
- **Tooling**: deriving `nonempty` through operators is a small but real change to the derivation engine
  (conditions are currently never derived).
- **Framework change**: adding a constructor to `Expr` touches the proofs (not statements) of the
  existing four studies' generic theorems; a lower-risk alternative is a separate `Slices/Product.lean`.
- **Confidence**: high for the theory (every row has a witness and every clause a proof sketch), the
  product transfers and the base rows; medium for the wedge claims of §2.3/§5 (only needed later);
  memory-only for the attributions to Katětov, Moore–Menger–Mazurkiewicz and Banakh et al.

### 6.5 Decisions for the owner

- **D1. Property set**: the ten (recommended), or the seven first (§6.3).
- **D2. Operator**: the product now (recommended); bridged sums as proposed (works, more Lean); the
  wedge later for merges.
- **D3. Path connected in Lean**: `∀ x y : X, Joined x y` (recommended) or the crosswalk's
  `IsEmpty X ∨ PathConnectedSpace X`; equivalent, both admit ∅.
- **D4. The stored form of "connected and totally disconnected"**: into `discrete` (recommended, no new
  property) or into a new secondary `subsingleton`.
- **D5. Witness choices**: two-limit sequence (vs ℚ with a doubled origin); cofinite ℝ (vs line with two
  origins, telophase); comb (vs Warsaw circle, broom); cone over the lexicographic square (vs long circle);
  Mysior for "totally separated, not zero-dimensional" (vs Erdős space).
- **D6. The five π-Base differences**: pin; whether to report the two missing theorems upstream is the
  owner's call (π-Base's AI policy applies).
- **D7. Optional pages**: topologist's sine curve, Cantor set, ℝ (cheap); Knaster–Kuratowski fan and the
  long line (hard) later.

## Sources

- Mathlib at d747d52: `Topology/Connected/{Basic,Clopen,PathConnected,LocallyConnected,
  LocallyPathConnected,TotallyDisconnected,Separation}.lean`, `Topology/InductiveDimension/Classes.lean`,
  `Topology/AlexandrovDiscrete.lean`, `Topology/Order.lean`, `Topology/Separation/{Regular,
  CompletelyRegular}.lean`, `Topology/ExtremallyDisconnected.lean`, `Topology/Algebra/Module/
  LocallyConvex.lean`, `Topology/Instances/RatLemmas.lean`, `Counterexamples/TopologistsSineCurve.lean`.
- π-Base snapshot: P1–P3, P36–P50, P95, P96, P125, P137, P189, P233, P234, P247; S000015, S000016,
  S000037, S000065, S000083, S000113, S000125, S000126, S000142, S000196, S000205; enumerator output in
  `work/connectedness/`.
- Steen & Seebach, 2nd ed., via `data/sources/steen-seebach-2e/properties.yaml` (pp. 28–33); Examples 12
  (closed extension), 19 (uncountable cofinite), 73 (telophase) by number only.
- Willard: 26–29 (26.10, 27.5, 27.9, 27.13, 27B, 27C "pathwise connectification", 27F, 28E.2, 29.1, 29.3, 29.5,
  29.7, 29.8).
- From memory, unchecked here: Katětov's product theorem; Moore–Menger–Mazurkiewicz; βℕ × βℕ not
  extremally disconnected; Banakh et al. on the Golomb space; closed maps preserve perfect normality.
