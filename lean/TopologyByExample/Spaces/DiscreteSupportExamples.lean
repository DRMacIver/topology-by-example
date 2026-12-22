/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DiscreteSupportExtension
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Finite support extensions of large discrete spaces

Instantiates `FiniteSupportExtension` on the discrete space of cardinality `2 ^ (2 ^ 𝔠)`
(`LargeSpace`) and on the discrete reals (`RealsSpace`). Both are ultraconnected, semiregular,
Alexandrov, and anticompact (hence have no nontrivial convergent sequence); `LargeSpace` has
cardinality exceeding `2 ^ 𝔠` and fails the countable chain condition, Lindelöf, and countable
compactness, while `RealsSpace` has cardinality `𝔠`.

Extracted from `TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete` and
`TopologyByExample.OpenProblems.Solutions.TbeOp6655.DiscreteReals` (written by Codex under
the direction of Deklan Webster) by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.DiscreteSupportExamples

open FiniteSupportExtension

/-- Discrete set of cardinality `2 ^ (2 ^ 𝔠)`. -/
abbrev LargeLabels := WithDiscreteTopology (Set (Set ℝ))

/-- Finite support extension of the discrete space of cardinality `2 ^ (2 ^ 𝔠)`. -/
abbrev LargeSpace := FiniteSupportExtension LargeLabels

private theorem large_labels : 2 ^ 𝔠 < #LargeLabels := by
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real]
  exact cantor _

instance instUncountableLargeLabels : Uncountable LargeLabels :=
  aleph0_lt_mk_iff.mp ((aleph0_le_continuum.trans_lt (cantor _)).trans large_labels)

/-- `LargeSpace` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinalityAtMostTwoToContinuum_large : ¬ #LargeSpace ≤ 2 ^ 𝔠 := by
  rw [mk_eq]
  exact large_labels.not_ge

/-- `LargeSpace` is ultraconnected. -/
theorem ultraconnected_large : UltraconnectedSpace LargeSpace := inferInstance

/-- `LargeSpace` is anticompact. -/
theorem anticompact_large : AnticompactSpace LargeSpace := anticompact_of_discrete

/-- `LargeSpace` is semiregular. -/
theorem semiregular_large : SemiregularSpace LargeSpace := semiregular_of_discrete

/-- `LargeSpace` is Alexandrov discrete. -/
theorem alexandrov_large : AlexandrovDiscrete LargeSpace := alexandrov_of_discrete

/-- `LargeSpace` does not satisfy the countable chain condition. -/
theorem not_ccc_large :
    ¬ ∀ S : Set (Set LargeSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_discrete

/-- `LargeSpace` is not Lindelöf. -/
theorem not_lindelof_large : ¬ LindelofSpace LargeSpace := not_lindelof

/-- `LargeSpace` is not countably compact. -/
theorem not_countablyCompact_large : ¬ CountablyCompactSpace LargeSpace :=
  not_countablyCompact_of_discrete

/-- `LargeSpace` is nontrivial. -/
instance instNontrivialLarge : Nontrivial LargeSpace := by
  have hlt : (1 : Cardinal) < #LargeSpace :=
    (one_lt_aleph0.trans aleph0_lt_continuum).trans ((cantor _).trans (by
      rw [mk_eq]; exact large_labels))
  exact Cardinal.one_lt_iff_nontrivial.mp hlt

/-- Finite support extension of the discrete reals. -/
abbrev RealsSpace := FiniteSupportExtension (WithDiscreteTopology ℝ)

/-- `RealsSpace` has cardinality `𝔠`. -/
theorem cardinal_reals : #RealsSpace = 𝔠 :=
  mk_eq.trans ((mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real)

/-- `RealsSpace` is ultraconnected. -/
theorem ultraconnected_reals : UltraconnectedSpace RealsSpace := inferInstance

/-- `RealsSpace` is anticompact. -/
theorem anticompact_reals : AnticompactSpace RealsSpace := anticompact_of_discrete

/-- `RealsSpace` is semiregular. -/
theorem semiregular_reals : SemiregularSpace RealsSpace := semiregular_of_discrete

/-- `RealsSpace` is nontrivial. -/
instance instNontrivialReals : Nontrivial RealsSpace := by
  have hlt : (1 : Cardinal) < #RealsSpace := by
    rw [cardinal_reals]
    exact one_lt_aleph0.trans aleph0_lt_continuum
  exact Cardinal.one_lt_iff_nontrivial.mp hlt

end TopologyByExample.DiscreteSupportExamples
