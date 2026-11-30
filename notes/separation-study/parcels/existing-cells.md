# Parcel: separation cells of the existing spaces

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the separation study is published (`content/slices/separation.md`); every parcel is integrated, and `Wip/` files named here have moved to their final modules. Where it differs from the repository, the repository is right.

Working note (AI agent, 2026-11-29). Lean: `lean/TopologyByExample/Wip/SeparationCells.lean` (module
`TopologyByExample.Wip.SeparationCells`). It builds with no warnings, passes
`lake exe runLinter TopologyByExample.Wip.SeparationCells`, has no `sorry`, and its main results
use only `propext`, `Classical.choice`, `Quot.sound`. It imports `Wip/SeparationTheorems` and
`Wip/SeparationWellOrder` (the general lemmas of the transfers parcel, `transfers.md`). At integration
each declaration moves into its space's file (namespaces are final).

Every derived cell below was compiled as a derivation (instance search or a one-line term) in a
scratch file that imports this module, `Wip/SeparationOperators` and Mathlib. The research's
expected values (`grid.csv`) are **all confirmed**; none turned out wrong. Nothing is unsettled.

Abbreviations: T0 T1 T2 T2½ reg CR nor CN PN. "basis" = the study's implications (T1⇒T0, T2⇒T1,
T2½⇒T2, CR⇒reg, CN⇒nor, PN⇒CN, T0∧reg⇒T2½, T1∧nor⇒reg/CR, reg∧nor⇒CR, PN⇒CR, T0∧PN⇒T1).
"ST" = `Wip/SeparationTheorems.lean`, "SO" = `Wip/SeparationOperators.lean`, "SWO" =
`Wip/SeparationWellOrder.lean`, "SC" = this parcel's file. All names are in `TopologyByExample`.

## Direct facts proved here (SC)

| declaration | statement | kind |
|---|---|---|
| `Sierpinski.not_t1Space` | `¬T1Space Prop` | specific fact |
| `KTopology.instT25Space` | the K-topology is T2½ (finer than ℝ, `T25Space.of_injective_continuous`) | specific fact |
| `SorgenfreyLine.exists_countable_biUnion_eq`, `SorgenfreyLine.instHereditarilyLindelofSpace` | ℝₗ is hereditarily Lindelöf | specific fact |
| `SorgenfreyLine.instPerfectlyNormalSpace` | ℝₗ is PN: reg (T1 ∧ CN) + HL + ST `perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace` | value proof |
| `DoubleArrow.instPerfectlyNormalSpace` | double arrow PN: reg + existing `instHereditarilyLindelofSpace` + same ST theorem | value proof |
| `ArensFort.instPerfectlyNormalSpace` | Arens–Fort PN: countable ∧ T1 ∧ normal, ST `perfectlyNormalSpace_of_countable` | value proof (derivable if that theorem is an implication) |
| `LexicographicSquare.not_perfectlyNormalSpace` | ¬PN: Lindelöf ∧ PN ⇒ HL ⇒ ccc (ST), existing `not_countableChainCondition` | value proof |
| `OmegaOne.not_perfectlyNormalSpace` | ¬PN: SWO `not_perfectlyNormalSpace_of_bddAbove_of_countable` + existing `bddAbove_of_countable` | value proof |
| `StoneCechNaturals.branchCode`, `branchUltrafilter`, … , `exists_discreteTopology_continuum_le_mk` | βℕ has a discrete subspace of size 𝔠 (almost disjoint family of branches of the binary tree; each branch set in a non-principal ultrafilter; the basic clopen set of the branch isolates it) | specific fact |
| `StoneCechNaturals.not_completelyNormalSpace` | ¬CN: separable + discrete subspace of size 𝔠 + ST `not_completelyNormalSpace_of_continuum_le_mk` (Jones for CN, no T1 needed) | value proof |

"Value proof" = a one-line application of a general theorem whose hypothesis (hereditarily Lindelöf,
"countable sets bounded" in a well order, a discrete subspace of size 𝔠) is not a content property.
If the content adds hereditarily Lindelöf as a secondary property, the Sorgenfrey/double-arrow PN and
lexicographic ¬PN values become derivations from the HL facts.

No general theorem was proved here: every one needed already existed in ST/SWO/SO. No duplicates.

## The table

| space | T0 | T1 | T2½ | reg | CR | nor | CN | PN |
|---|---|---|---|---|---|---|---|---|
| one-point, discrete ℝ, discrete ℕ, ℚ, ℕ^ℕ | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d |
| Sierpiński | 1 inst | **0 SC** | 0 d | 0 d | 0 d | 1 d | 1 inst | 0 d |
| K-topology | 1 d | 1 d | **1 SC** | 0 existing | 0 d | 0 d | 0 d | 0 d |
| Sorgenfrey line | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d | 1 existing | **1 SC** |
| Sorgenfrey plane | 1 d | 1 d | 1 T | 1 T | 1 T | 0 existing | 0 d | 0 d |
| lexicographic square | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d | 1 inst (order) | **0 SC** |
| Arens–Fort | 1 d | 1 d | 1 d | 1 existing | 1 d | 1 existing | 1 d | **1 SC** |
| βℕ | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d | **0 SC** | 0 d |
| ω₁ | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d | 1 inst (order) | **0 SC** |
| double arrow | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d | 1 inst (order) | **1 SC** |
| rational sequence | 1 d | 1 d | 1 d | 1 d | 1 d | 0 existing | 0 d | 0 d |
| its compactification | 1 d | 1 d | 1 d | 1 d | 1 d | 1 d | 0 T | 0 d |
| open extension of ω₁, of ω₁^ℕ | 1 T | 0 existing | 0 d | 0 d/T | 0 d | 0 T | 0 d | 0 d |

Derivations, cell by cell where not obvious from the basis:

- **Metrizable spaces**: metrizable ⇒ PN (Mathlib instance), then PN ⇒ CN ⇒ nor, PN ⇒ CR ⇒ reg;
  T2 is existing (metrizable ⇒ T2), T1, T0 by the basis; T2½ by T0 ∧ reg.
- **Sierpiński** (`Prop`): T0 is the Mathlib instance (`Topology.IsScott.instT0Space`); CN is the
  Mathlib instance `CompletelyNormalSpace Prop`; nor from CN; ¬reg: T0 ∧ reg ⇒ T2½ ⇒ T2, existing
  `Sierpinski.not_t2Space`; ¬T2½ and ¬CR from ¬reg/¬T2; ¬PN: T0 ∧ PN ⇒ T1 (ST
  `t1Space_of_t0Space_of_perfectlyNormalSpace`), ¬T1. Checked against Mathlib's unbundled classes:
  regular fails (`{False}` is closed, its only neighbourhood is the whole space); normal holds
  (every pair of disjoint closed sets contains `∅`); `{False}` is closed but not a Gδ.
- **K-topology**: T2 existing; ¬nor: T1 ∧ nor ⇒ reg, existing `not_regularSpace` (the existing
  `not_normalSpace` also states it).
- **Sorgenfrey line**: reg, CR from T1 ∧ CN (existing `instCompletelyNormalSpace`).
- **Sorgenfrey plane** (construction `product`): T2½, reg, CR by the product transfers (SO
  `t25Space_prod_iff`, `regularSpace_prod_iff`, `completelyRegularSpace_prod_iff`, or Mathlib's
  product instances) from the line; ¬nor existing `SorgenfreyLine.not_normalSpace_prod`.
- **Lexicographic square, ω₁, double arrow**: CN is Mathlib's `OrderTopology.completelyNormalSpace`;
  in content this needs an implication "linearly orderable ⇒ completely normal" (all three record
  `exists_*linearOrder_orderTopology`). The rest of the positive row from T1 ∧ CN.
- **Arens–Fort**: reg, nor existing (`instRegularSpace`, `instNormalSpace`); PN as above; CN from PN.
- **βℕ** (`Ultrafilter ℕ`): T2 existing; nor from compact ∧ T2 (Mathlib instance; content needs the
  implication compact ∧ T2 ⇒ normal); CR from T1 ∧ nor; ¬PN from ¬CN. Independently, ¬PN also
  follows from ¬FC (FC ⇒ sequential, sequential ∧ countably compact ⇒ sequentially compact, existing
  `not_seqCompactSpace`) and ST `firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace`;
  both routes compile.
- **Rational sequence**: CR from T2 ∧ WLC via ST
  `completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace` (regular from R1 ∧ WLC,
  Mathlib); ¬nor existing `not_normalSpace`.
- **Its compactification** (construction `one-point-compactification`): T2 existing transfer; nor from
  compact ∧ T2; ¬CN by SO `not_completelyNormalSpace_onePoint` from ¬nor of the rational sequence
  topology.
- **Open extensions** (construction `open-extension`): T0 by SO `OpenExtension.t0Space_iff`; ¬T1
  existing; ¬reg also SO `OpenExtension.not_regularSpace`; ¬nor by SO `OpenExtension.not_normalSpace`
  (needs T1 X and `Nontrivial X`: ω₁ and ω₁^ℕ are T2 and uncountable). Nothing space-specific needed.

## Unsettled

Nothing in this parcel.
