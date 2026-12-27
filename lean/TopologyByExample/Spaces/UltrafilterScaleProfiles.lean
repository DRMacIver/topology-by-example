/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleCriterion

/-!
# Separation axioms, isolated points and perfectness for the two-colour products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Pair

variable (p : Pair)

open OpenProblems.Solutions.ClopenTranslationSwap

variable {I : Type} (c : I → Bool)

theorem zero_dimensional : ZeroDimensionalSpace (p.Product c) := by
  have : ZeroDimensionalSpace (ℕ → Bool) := zeroDimensionalSpace_pi
  have (i : I) : ZeroDimensionalSpace (p.side (c i)).Space := MichaelModification.zero_dimensional
  exact zeroDimensionalSpace_pi

theorem countable_base [Countable I] : FirstCountableTopology (p.Product c) := by
  have (i : I) : FirstCountableTopology (p.side (c i)).Space := first_countable
  infer_instance

theorem submetrizable [Countable I] : SubmetrizableSpace (p.Product c) := by
  let f : p.Product c → I → ℕ → Bool := fun z i ↦ out (z i)
  exact RealExtension.submetrizableSpace_of_continuous_injective (f := f)
    (continuous_pi fun i ↦ continuous_out.comp (continuous_apply i))
    (fun _ _ h ↦ funext fun i ↦ injective_out (congrFun h i))

theorem finite_isolated [Finite I] : HasIsolatedPoint (p.Product c) := by
  have hi : ∀ i, ∃ x : (p.side (c i)).Space, IsOpen {x} :=
    fun i ↦ (p.side (c i)).has_isolated.exists_isOpen_singleton
  choose z hz using hi
  refine ⟨z, ?_⟩
  have he : {z} = ⋂ i : I, (fun w : p.Product c ↦ w i) ⁻¹' {z i} := by
    ext w
    simp only [mem_iInter, mem_preimage, mem_singleton_iff, funext_iff]
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦ (hz i).preimage (continuous_apply i)

theorem perfect [Infinite I] : PerfectSpace (p.Product c) := by
  have (i : I) := (p.side (c i)).nontrivial
  exact perfectSpace_pi_of_infinite

theorem nontrivial_product [Nonempty I] : Nontrivial (p.Product c) := by
  let i := Classical.arbitrary I
  have := (p.side (c i)).nontrivial
  exact (p.onto c i).nontrivial

end Pair

end TopologyByExample.MichaelScale
