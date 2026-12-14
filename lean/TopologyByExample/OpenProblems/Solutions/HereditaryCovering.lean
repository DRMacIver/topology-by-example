/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CofiniteHereditarilySeparable
public import TopologyByExample.Theorems.HereditaryCovering
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.WellOrderLowerSet

/-!
# Hereditary separability and covering properties: sixteen catalogue questions

Three elementary facts settle sixteen questions of the catalogue, with no set-theoretic
hypothesis.

* A hereditarily separable, hereditarily paracompact space is hereditarily Lindelöf. This
  answers TBE-OP-10640 negatively.
* A σ-compact submetrizable space has a countable network. So it is hereditarily separable and
  hereditarily Lindelöf, it is separable, it has countable tightness and the countable chain
  condition, and its weight is at most the continuum. This answers TBE-OP-10641, 10447, 10461,
  10896, 11050 and 11061 negatively.
* Hereditary separability bounds neither the cardinality nor the weight of a space with weak
  separation. The initial ordinal of a cardinal `κ` with the lower set topology is a
  hereditarily separable, T₀, sober, scattered d-space of cardinality `κ`, and its weight is at
  least `κ`. This answers TBE-OP-8009, 8554, 8592, 9713, 9989, 10774 and 10944 positively. A
  type of cardinality `κ` with the cofinite topology is a hereditarily separable T₁ space,
  which answers TBE-OP-7848 and 9160 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.HereditaryCovering

open FrontierMined

/-! ### Hereditarily separable and hereditarily paracompact spaces -/

/-- TBE-OP-10640. A hereditarily paracompact, hereditarily separable space is hereditarily
Lindelöf. -/
theorem op10640 : ¬Curated100Frontier10640 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace

/-! ### σ-compact submetrizable spaces -/

/-- TBE-OP-10641. A σ-compact submetrizable space is hereditarily separable. -/
theorem op10641 : ¬Curated100Frontier10641 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-10447. A σ-compact submetrizable space has weight at most the continuum. -/
theorem op10447 : ¬Curated100Frontier10447 := by
  rintro ⟨X, _, _, _, h⟩
  exact h weightAtMostContinuum_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-10461. A σ-compact submetrizable space has the countable chain condition. -/
theorem op10461 : ¬Curated100Frontier10461 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fun _ hS hd ↦
    countable_of_pairwiseDisjoint_of_sigmaCompactSpace_of_submetrizableSpace hS hd

/-- TBE-OP-10896. A σ-compact submetrizable space is separable. -/
theorem op10896 : ¬Curated100Frontier10896 := by
  rintro ⟨X, _, _, _, h⟩
  exact h separableSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-11050. A σ-compact submetrizable space has countable tightness. -/
theorem op11050 : ¬Curated100Frontier11050 := by
  rintro ⟨X, _, _, _, h⟩
  exact h countablyTightSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-11061. A σ-compact submetrizable space is hereditarily Lindelöf. -/
theorem op11061 : ¬Curated100Frontier11061 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilyLindelofSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-! ### Large hereditarily separable spaces with the lower set topology -/

/-- TBE-OP-8009. The initial ordinal of `2 ^ 𝔠` with the lower set topology is hereditarily
separable, and its weight is greater than the continuum. -/
theorem op8009 : Curated100Frontier8009 := by
  obtain ⟨X, _, -, hS, -, -, -, -, hW⟩ := exists_wellOrder_lowerSet_space (2 ^ 𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hS, hW (cantor 𝔠)⟩

/-- The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology: a hereditarily separable,
T₀, sober, scattered d-space of cardinality greater than `2 ^ 𝔠`. -/
private theorem exists_large_lowerSet_space :
    ∃ (X : Type) (_ : TopologicalSpace X), ¬(#X ≤ 2 ^ 𝔠) ∧ HereditarilySeparableSpace X ∧
      T0Space X ∧ DSpace X ∧ SoberSpace X ∧ ScatteredSpace X := by
  obtain ⟨X, _, hX, hS, hT, hD, hQ, hC, -⟩ :=
    exists_wellOrder_lowerSet_space (2 ^ (2 ^ 𝔠 : Cardinal.{0}))
  exact ⟨X, inferInstance, by rw [hX]; exact (cantor _).not_ge, hS, hT, hD, hQ, hC⟩

/-- TBE-OP-8554. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable T₀ space of cardinality greater than `2 ^ 𝔠`. -/
theorem op8554 : Curated100Frontier8554 := by
  obtain ⟨X, _, hX, hS, hT, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hT, hX⟩

/-- TBE-OP-8592. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable d-space of cardinality greater than `2 ^ 𝔠`. -/
theorem op8592 : Curated100Frontier8592 := by
  obtain ⟨X, _, hX, hS, -, hD, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hD, hS, hX⟩

/-- TBE-OP-9713. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable sober space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9713 : Curated100Frontier9713 := by
  obtain ⟨X, _, hX, hS, -, -, hQ, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hQ, hX⟩

/-- TBE-OP-9989. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable scattered space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9989 : Curated100Frontier9989 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hC, hX⟩

/-- TBE-OP-10774. The initial ordinal of `𝔠` with the lower set topology is a hereditarily
separable scattered space whose cardinality is not less than the continuum. -/
theorem op10774 : Curated100Frontier10774 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC, -⟩ := exists_wellOrder_lowerSet_space (𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hS, hC, by rw [hX]; exact lt_irrefl _⟩

/-- TBE-OP-10944. The initial ordinal of `𝔠` with the lower set topology is a hereditarily
separable scattered space of cardinality `𝔠`. -/
theorem op10944 : Curated100Frontier10944 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC, -⟩ := exists_wellOrder_lowerSet_space (𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hX, hS, hC⟩

/-! ### Large hereditarily separable T₁ spaces with the cofinite topology -/

/-- A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology: a hereditarily separable T₁
space of cardinality greater than `2 ^ 𝔠`. -/
private theorem exists_large_cofinite_space :
    ∃ (X : Type) (_ : TopologicalSpace X), ¬(#X ≤ 2 ^ 𝔠) ∧ HereditarilySeparableSpace X ∧
      T1Space X ∧ TopologicalSpace.SeparableSpace X := by
  obtain ⟨X, _, hX, hS, hT, hD⟩ := exists_cofinite_space (2 ^ (2 ^ 𝔠 : Cardinal.{0}))
  exact ⟨X, inferInstance, by rw [hX]; exact (cantor _).not_ge, hS, hT, hD⟩

/-- TBE-OP-7848. A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology is a separable T₁
space of cardinality greater than `2 ^ 𝔠`. -/
theorem op7848 : Curated100Frontier7848 := by
  obtain ⟨X, _, hX, -, hT, hD⟩ := exists_large_cofinite_space
  exact ⟨X, inferInstance, hD, hT, hX⟩

/-- TBE-OP-9160. A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology is a hereditarily
separable T₁ space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9160 : Curated100Frontier9160 := by
  obtain ⟨X, _, hX, hS, hT, -⟩ := exists_large_cofinite_space
  exact ⟨X, inferInstance, hS, hT, hX⟩

end TopologyByExample.OpenProblems.Solutions.HereditaryCovering
