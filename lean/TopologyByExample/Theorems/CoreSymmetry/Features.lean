/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreSymmetry.Action
public import TopologyByExample.Theorems.CoreSymmetry.Factors
public import TopologyByExample.Theorems.CoreSymmetry.Stabilizers

/-!
# Five independent properties of the homeomorphism group

For every assignment of the five conditions, take a second-countable
countable-dimensional σ-compact space with no infinite strictly
increasing specialization chain. The four group laws come from the
translation model. A discrete pair supplies the optional fifth sign.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CoreSymmetry

theorem Space.countable_dimensional {G : Type*} [Group G] [TopologicalSpace G]
    [ContinuousMul G] [CountableDimensionalSpace G] (w : ℕ → G) :
    CountableDimensionalSpace (Space w) := by
  refine PolishSpaces.countableDimensional_of_countable_cover
    (fun i ↦ range (chart w i)) (cover w) ?_
  exact fun i ↦ Homeomorph.countableDimensionalSpace_of_homeomorph
    (embedding w i).toHomeomorph

/-- A space exhibiting any combination of the five properties. The
relation from x to y means x lies in every open neighbourhood of y. -/
theorem exists_feature (a c t o s : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ T0Space X ∧
      SecondCountableTopology X ∧ SigmaCompactSpace X ∧ CountableDimensionalSpace X ∧
      (¬ ∃ y : ℕ → X, ∀ i, y i ⤳ y (i + 1) ∧ y i ≠ y (i + 1)) ∧
      (AbelianHomeomorphismGroup X ↔ a = true) ∧ (CountableHomeomorphismGroup X ↔ c = true) ∧
      (TorsionHomeomorphismGroup X ↔ t = true) ∧ (CompactOpenHomeoGroup X ↔ o = true) ∧
      ((∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) ↔ s = true) := by
  obtain ⟨G, _, _, _, _, _, _, _, _, ha, hc, ht, ho⟩ := HasModel.all a c t o
  obtain ⟨w, hw⟩ := exists_dense_seq G
  have hdim := Space.countable_dimensional w
  have hA := (Space.abelian_iff hw).trans ha
  have hC := (Space.countable_iff hw).trans hc
  have hT := (Space.torsion_iff hw).trans ht
  have hO := (Space.compactOpen_iff hw).trans ho
  cases s
  · exact ⟨Space w, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
      hdim, Space.no_chain w, hA, hC, hT, hO, iff_of_false (Space.free_point hw) Bool.false_ne_true⟩
  · have hn := Space.not_clopen_singleton (w := w)
    refine ⟨Space w ⊕ Bool, inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, PolishSpaces.sum_countableDimensional_iff.mpr ⟨hdim, ?_⟩,
      PairSum.no_chain (Space.no_chain w), (PairSum.abelian hn).trans hA,
      (PairSum.countable hn).trans hC, (PairSum.torsion hn).trans hT,
      (PairSum.compactOpen hn).trans hO, iff_of_true (PairSum.stabilizers ?_) rfl⟩
    · exact PolishSpaces.zeroDimensional_countableDimensional
    obtain ⟨x, hx⟩ := exists_ne (1 : G)
    exact ⟨Space.translate w x, fun h ↦ hx
      (Space.translate_injective w (h.trans (Space.translate_one w).symm))⟩

end TopologyByExample.CoreSymmetry
