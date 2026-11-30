# Inventory of candidate results about single spaces

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the writing pass it served is done; the results it led to are in `content/spaces/*/results/`. Where it differs from the repository, the repository is right.

Working note for the writing pass that converts and adds results about single spaces
(`content/spaces/<id>/results/<id>.md`; schema in `content/README.md`, "Results", and writing rules in
`content/STYLE.md`). Prepared 2026-11-29 at commit 904eb1a plus the change that introduced results.
Not reader-facing.

For each space: the Lean declarations in its space file (and closely related theorem files) that
state something of independent interest about the space, whether or not a current proof uses them.
Each row gives the declaration (namespace `TopologyByExample.` omitted), a plain statement, where a
current content proof inlines the argument, and whether it is public (every declaration listed is
public and named unless marked otherwise; nothing in `lean/TopologyByExample/Spaces/` is
`private`). Declarations that are already the `lean` of a value or fact page are not listed again,
except where the space's page would also want the statement as a result. Values of properties that
`content/` does not yet have (normal, connected, totally disconnected, ...) are listed: they can be
results now, and would become facts if the property is ever added. Plumbing (the type synonym,
`toReal`, order isomorphisms, the topology instance itself) is left out.

Headline: candidate results in Lean per space (done = converted; status after the writing pass of
2026-11-29, on top of commit 20d8625):

| space | candidates | done |
|---|---|---|
| Sorgenfrey line | 8 | 6 results (all rows except the two below) |
| Sorgenfrey plane | 6 | 7 results |
| K-topology | 6 | 3 results |
| Arens–Fort space | 7 | 3 results, 2 facts |
| lexicographic square | 2 (+2 factoring items) | 1 result; both factoring items done |
| ω₁ | 6 | 6 results |
| ω₁^ℕ | 0 | - |
| βℕ (Stone–Čech) | 0 of ours; 4 in Mathlib | 2 results (one via a new two-line corollary) |
| rationals | 0 of ours; 3 in Mathlib | 2 results |
| Sierpiński space | 0 of ours; 2 in Mathlib | 1 result |
| discrete naturals, discrete reals, one-point space | 0 | - |

## Status after the writing pass

Done (result files under `content/spaces/<space>/results/`, all `status: lean`):

- **Sorgenfrey line:** `finer-than-euclidean` (`continuous_toReal`, cited by `t2.md`),
  `half-open-intervals-clopen` (`isClopen_Ico`), `totally-disconnected`
  (`instTotallyDisconnectedSpace`, newly named), `compact-subsets-countable` (existing; given an
  `order` and a reference), `continuous-addition` (`instContinuousAdd`, newly named; aside: translations
  are homeomorphisms), `completely-normal` (`instCompletelyNormalSpace`). `OrderClosedTopology` named
  `instOrderClosedTopology` but given no result. Skipped: `exists_rat_lt_forall_lt_of_isCompact`
  (kept as Claim 1 of the compact-subsets result), `denseRange_ratCast` (it is the separability proof).
- **Sorgenfrey plane:** `antidiagonals-closed`, `subsets-of-antidiagonals-closed`,
  `antidiagonals-discrete` (`instDiscreteTopologyAntidiagonal`, newly named),
  `antidiagonals-cardinality`, `antidiagonals-not-separable`,
  `rational-irrational-points-not-separated`, `not-normal`. `countable-extent.md` now cites the first,
  third and fourth. Skipped: `isSeparable_antidiagonal` (trivial: in a separable space every subset is
  contained in the closure of a countable set; the result's remark makes the point instead).
- **K-topology:** `zero-and-k-not-separated` (cited by `regular.md`), `euclidean-away-from-zero`,
  `compact-sets-avoiding-zero` (cited by `sigma-compact.md`, whose two claims moved into them).
  Skipped: `isOpen_iff` (the content's definition), `isClosed_kSet` (one line by the definition),
  `not_normalSpace`/`not_pseudoMetrizableSpace` (general consequences of not regular; the general step
  "T₁ normal ⇒ regular" has no theorem page).
- **Arens–Fort space:** results `sets-containing-p-closed`, `no-sequence-converges-to-p` (the
  `first-countable.md` aside now cites it), `normal` (`instNormalSpace`, newly named; direct proof);
  facts `regular.md` (`instRegularSpace`, newly named) and `sequential.md` (false,
  `not_sequentialSpace`; Fréchet–Urysohn false and first countable false follow by theorems).
  Skipped: `isOpen_iff` (the definition), isolated points (one line from the definition).
- **Lexicographic square:** result `connected` (`instConnectedSpace`), citing a new general theorem
  `theorems/dense-complete-order-connected.md` (Mathlib `ordered_connected_space`). Factoring:
  `complete-linearly-orderable.md` now cites `lexicographic-product-complete`; new general theorem
  `theorems/lexicographic-product-first-countable.md` (`ProdLex.firstCountableTopology`), cited by
  `first-countable.md` (the five-case argument and the criterion aside are gone). Skipped:
  `fst_eq_of_mem_Ioo` (as the inventory suggested).
- **ω₁:** `uncountable`, `initial-segments-countable` (`countable_Iio`), `countable-sets-bounded`,
  `no-greatest-element`, `closed-initial-segments-compact`, `closed-initial-segments-open`; cited from
  `index.md`, `first-countable.md`, `omega-bounded.md`, `weakly-locally-compact.md`. Skipped:
  `countable_Iic` (a remark after the `countable_Iio` result).
- **βℕ:** `universal-property` (new corollary
  `StoneCechNaturals.existsUnique_continuous_comp_pure_eq` of Mathlib's `continuous_ultrafilter_extend`,
  `ultrafilter_extend_extends`, `denseRange_pure`), `totally-disconnected` (Mathlib
  `instTotallyDisconnectedSpaceUltrafilter`). Skipped: clopen basic sets (already in the definition),
  `denseRange_pure` (it is the separability proof).
- **Rationals:** `compact-sets-have-empty-interior` (`Rat.interior_compact_eq_empty`, cited by
  `weakly-locally-compact.md`), `totally-disconnected` (`Rat.instTotallyDisconnectedSpace`). Skipped:
  `Rat.dense_compl_compact` (equivalent restatement), `Rat.not_countably_generated_cocompact` (technical).
- **Sierpiński space:** `classifies-open-sets` (`continuous_Prop`). Skipped: `nhds_true`, `nhds_false`,
  `isOpen_singleton_true` (immediate from the definition).

The "natural but missing" lists below are untouched: nothing new was proved.

## Sorgenfrey line (`Spaces/SorgenfreyLine.lean`, namespace `SorgenfreyLine`)

| declaration | statement | inlined in | notes |
|---|---|---|---|
| `countable_of_isCompact` | every compact subset of $\mathbb{S}$ is countable | was `sigma-compact.md`; **converted**: `results/compact-subsets-countable.md`, cited from `sigma-compact.md` | |
| `exists_rat_lt_forall_lt_of_isCompact` | for compact $K$ and any $x$ there is a rational $q < x$ above every point of $K$ below $x$ | Claim 1 of the result above | a lemma; keep it as the claim unless wanted separately |
| `isClopen_Ico`, `isClopen_Ici`, `isClopen_Iio` | basic intervals $[a, b)$ and the rays $[a, \infty)$, $(-\infty, a)$ are clopen | the result above ("the ray is closed") | with the next row: the line is zero-dimensional |
| anonymous `instance : TotallyDisconnectedSpace ℝₗ` | the line is totally disconnected | nowhere | **anonymous**: give it a name before citing |
| `instCompletelyNormalSpace` | the line is completely (hereditarily) normal | nowhere | normal is not a content property |
| anonymous `instance : ContinuousAdd ℝₗ`, `instance : OrderClosedTopology ℝₗ` | addition is continuous; the order is closed | `sorgenfrey-plane/countable-extent.md` uses that translations are homeomorphisms (proved inline) | **anonymous**; a result "translations $x \mapsto x + c$ are homeomorphisms" is missing as a named statement |
| `continuous_toReal` | the topology is finer than the Euclidean one (the identity to $\mathbb{R}$ is continuous) | nowhere | |
| `denseRange_ratCast` | $\mathbb{Q}$ is dense | `separable.md` (it is the value's proof) | probably not worth a separate result |

Also present, of less independent interest: `nhds_basis_Ico`, `nhds_basis_Ico_rat`,
`nhds_basis_Ico_inv_pnat` (neighbourhood bases; `first-countable.md`), `isOpen_iff`, `isClosed_iff`,
`exists_Ico_disjoint_closed`, `nhds_eq_map`, `nhds_eq_comap`, `map_toReal_nhds`.

Natural but missing in Lean: the line is not a topological group (negation is not continuous);
every compact subset is reverse well ordered (every nonempty subset of a compact set has a greatest
element, the key step of Claim 1); the line is hereditarily Lindelöf and hereditarily separable;
it is a Baire space; it is paracompact and perfectly normal.

## Sorgenfrey plane (`Spaces/SorgenfreyPlane.lean`, namespace `SorgenfreyLine`)

| declaration | statement | inlined in | notes |
|---|---|---|---|
| `isClosed_antidiagonal` | each antidiagonal $\{x + y = c\}$ is closed | `countable-extent.md` | |
| anonymous `instance (c) : DiscreteTopology {x + y = c}` | each antidiagonal is discrete | `countable-extent.md` | **anonymous** |
| `cardinal_antidiagonal`, `not_countable_antidiagonal` | each antidiagonal has cardinality $\mathfrak{c}$ (is uncountable) | `countable-extent.md` (uncountable) | the three rows together are the natural result "each antidiagonal is a closed discrete subspace of cardinality $\mathfrak{c}$" |
| `isClosed_of_subset_antidiagonal` | every subset of an antidiagonal is closed in the plane | nowhere | |
| `not_normalSpace_prod`, `not_separatedNhds_rat_irrational_antidiag` | the plane is not normal; explicitly, the rational and irrational points of the antidiagonal $x + y = 0$ cannot be separated | nowhere | normal is not a content property; the classical highlight of this space |
| `isSeparable_antidiagonal`, `not_separableSpace_antidiagonal` | an antidiagonal is a separable subset (of the separable plane) but not a separable subspace | nowhere | a closed subspace of a separable space need not be separable |

Also present: `isClopen_Ici_prod` (closed quadrants $[x, \infty) \times [y, \infty)$ are clopen),
`nhds_prod_antitone_basis_inv_pnat`.

Natural but missing: the plane is not Lindelöf although each factor is (exists as
`not_lindelofSpace_prod`, derived on the site); the plane is completely regular (Tychonoff) but not
normal, the standard example for that pair.

## K-topology (`Spaces/KTopology.lean`, namespace `KTopology`)

| declaration | statement | inlined in | notes |
|---|---|---|---|
| `isOpen_iff` | the open sets are exactly the $U \setminus B$, $U$ Euclidean open, $B \subseteq K$ | `index.md` (the equivalent description) | |
| `isClosed_kSet` | $K$ is closed | `regular.md` | |
| `not_disjoint_nhdsSet_kSet_nhds_zero` | $0$ and $K$ have no disjoint neighbourhoods | `regular.md` (the whole proof) | the specific fact behind "not regular" |
| `continuousAt_toReal_symm` | the identity from the Euclidean line is continuous at every $x \ne 0$ | `sigma-compact.md`, Claim 1 | |
| `isCompact_image_toReal_symm` | a Euclidean compact set not containing $0$ is compact in the K-topology | `sigma-compact.md`, Claim 2 | natural result; Claim 1 becomes its proof |
| `not_normalSpace`, `not_pseudoMetrizableSpace` | not normal; not pseudometrizable | nowhere | normal is not a content property; "not normal" follows from not regular (T₁ normal spaces are regular), a general argument |

Also present: `continuous_toReal` (finer than Euclidean), `nhds_basis_of_mem`,
`nhds_basis_of_notMem`, `isOpen_compl_kSet`, and lemmas about $K \subseteq \mathbb{R}$ itself
(`countable_kSet`, `zero_notMem_kSet`, `isClosed_insert_zero_kSet`, `eventually_mem_kSet_imp_eq`).

Natural but missing: the K-topology is connected but not path connected; $0$ has no compact
neighbourhood (on the site only the derived "not weakly locally compact"); it is functionally
Hausdorff (being finer than the Euclidean topology).

## Arens–Fort space (`Spaces/ArensFort.lean`, namespace `ArensFort`)

| declaration | statement | inlined in | notes |
|---|---|---|---|
| `isOpen_iff`, `isOpen_iff_finite` | characterisation of open sets (a set containing $p$ is open iff it contains all but finitely many points of all but finitely many columns) | `index.md` | probably the definition itself |
| `nhds_of_ne`, `isOpen_singleton_of_ne`, `isDiscrete_compl_basePoint` | every point other than $p$ is isolated; $X \setminus \{p\}$ is discrete | `t2.md`, `weakly-locally-compact.md` | |
| `isClosed_of_basePoint_mem` | every set containing $p$ is closed | nowhere | |
| `not_tendsto_basePoint` | no sequence of points other than $p$ converges to $p$ | `first-countable.md`, the "Alternatively" aside | strong candidate; the aside would then cite it |
| `basePoint_mem_closure_compl`, `isSeqClosed_compl_basePoint` | $X \setminus \{p\}$ is sequentially closed but not closed | nowhere | with `not_sequentialSpace`, `not_frechetUrysohnSpace`: sequential and Fréchet–Urysohn are secondary content properties, so these are **fact** candidates (`sequential.md: false`), not results |
| anonymous `instance : RegularSpace ArensFort`, `instance : NormalSpace ArensFort` | the space is regular and normal | nowhere | **anonymous**; regular is a secondary content property (a fact candidate); normal is not a property |
| (key step of `not_weaklyLocallyCompactSpace`) | every neighbourhood of $p$ contains an infinite closed discrete set | `weakly-locally-compact.md` | not a separate declaration |

Natural but missing: a characterisation of the compact subsets; the space is zero-dimensional.

## Lexicographic square (`Spaces/LexicographicSquare.lean`, `Theorems/ProdLex.lean`)

| declaration | statement | inlined in | notes |
|---|---|---|---|
| `instConnectedSpace` | the square is connected | nowhere | not a content property |
| `ProdLex.fst_eq_of_mem_Ioo` with `not_countableChainCondition` | the vertical segments $\{x\} \times (0, 1)$ are open intervals | `countable-chain-condition.md` | the page's argument is specific and short; fine as is |

Factoring items (for the theorem side, not results):

- **Known gap:** `complete-linearly-orderable.md` repeats the general lexicographic-product argument
  (least upper bounds in $I^2$ by cases). It should state that $I = [0, 1]$ is a complete linear
  order and cite the theorem `lexicographic-product-complete`
  (`ProdLex.exists_isLUB_and_exists_isGLB`); the Lean value proof
  `exists_completeLinearOrder_orderTopology` already goes through `ProdLex.instCompleteLinearOrder`.
- `first-countable.md` gives a five-case argument specific to $I^2$, while the Lean proof is the
  general `ProdLex.firstCountableTopology` (a lexicographic product of densely ordered first
  countable orders, the second bounded, is first countable), which has no theorem page yet. A
  general theorem page for it would let the value page cite it.

Natural but missing: the square is connected but not path connected; it is hereditarily normal
(as a linearly ordered space).

## ω₁ (`Spaces/OmegaOne.lean`, namespace `OmegaOne`)

| declaration | statement | inlined in | notes |
|---|---|---|---|
| `countable_Iio`, `countable_Iic` | every initial segment $[0, \alpha)$, $[0, \alpha]$ is countable | `index.md`, Definition ("two facts used throughout") | |
| `bddAbove_of_countable` | every countable subset is bounded above | `index.md`, `omega-bounded.md` | with the row above: the two facts the index page states; natural results the pages then cite |
| `isCompact_Iic` | each $[0, \alpha]$ is compact | `omega-bounded.md` (via the general theorem), `weakly-locally-compact.md` | |
| `isOpen_Iic` | each $[0, \alpha]$ is open | `index.md` | |
| `instNoMaxOrder` | there is no greatest element | nowhere explicit | |
| `instUncountable` | $\omega_1$ is uncountable | nowhere explicit | |

Natural but missing: every continuous real-valued function on $\omega_1$ is eventually constant;
the pressing-down lemma (Fodor); the intersection of two closed unbounded sets is closed and
unbounded; $\omega_1$ is normal but not metrizable; $\omega_1$ is sequentially compact (derived on
the site).

## ω₁^ℕ (`Spaces/OmegaOnePower.lean`)

Only value-level declarations (`omegaBounded`, `instCountablyCompactSpace`, `not_compactSpace`,
`not_weaklyLocallyCompactSpace`, `not_lindelofSpace`). No candidate results identified.

## Stone–Čech compactification of ℕ (`Spaces/StoneCechNaturals.lean`, Mathlib `Topology.Compactification.StoneCech`)

Our file has only the values `separableSpace` and `not_seqCompactSpace`. Mathlib supplies, for
`Ultrafilter α`: `ultrafilter_isOpen_basic` and `ultrafilter_isClosed_basic` (the sets
$\widehat{A}$ are clopen), the `TotallyDisconnectedSpace` instance, `denseRange_pure` ($\mathbb{N}$
is dense), and `continuous_ultrafilter_extend` (every map to a compact Hausdorff space extends
continuously: the universal property).

Natural but missing: $\beta\mathbb{N}$ has no nontrivial convergent sequences (stronger than the
sequential-compactness value); $|\beta\mathbb{N}| = 2^{\mathfrak{c}}$; $\beta\mathbb{N}$ is
extremally disconnected.

## Rationals (`Spaces/Rationals.lean`, Mathlib `Topology.Instances.RatLemmas`)

Our file has only `not_weaklyLocallyCompactSpace`, whose content proof (`weakly-locally-compact.md`)
proves inline that no compact subset of $\mathbb{Q}$ contains a nonempty open set. Mathlib supplies
it: `Rat.interior_compact_eq_empty` (every compact subset has empty interior),
`Rat.dense_compl_compact`, and the `TotallyDisconnectedSpace ℚ` instance;
`Rat.not_countably_generated_cocompact` is also there. The first is the natural result, and the
value page would then cite it.

## Sierpiński space (`Spaces/Sierpinski.lean`, Mathlib `Topology.Order`)

Our file has only `not_t2Space`. Mathlib supplies `continuous_Prop` (a map to the Sierpiński space
is continuous iff the preimage of the open point is open: the space classifies open sets) and
`nhds_true`, `nhds_false`, `isOpen_singleton_true`.

## Discrete naturals, discrete reals, one-point space

No candidate results (only value-level declarations: `DiscreteReals.not_countable`,
`DiscreteReals.not_lindelofSpace`, instances).
