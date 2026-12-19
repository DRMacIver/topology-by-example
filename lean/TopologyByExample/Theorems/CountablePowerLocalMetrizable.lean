/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Tactic.TypeStar

/-!
# Metrizable neighbourhoods in countable powers

Every nonempty open set contains an entire copy of the factor in a free coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Any nonempty open subset of a countable power contains a copy of the factor. -/
theorem exists_embedding_into_open_pi_nat {U : Set (ℕ → X)}
    (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ f : X → (ℕ → X), IsEmbedding f ∧ ∀ x, f x ∈ U := by
  obtain ⟨a, ha⟩ := hu
  obtain ⟨I, s, hs, hsub⟩ := isOpen_pi_iff.mp ho a ha
  obtain ⟨n, hn⟩ := I.finite_toSet.exists_notMem
  let f : X → ℕ → X := Function.update a n
  have he : (fun z : ℕ → X ↦ z n) ∘ f = id := by ext; simp [f]
  refine ⟨f, ⟨?_, Function.LeftInverse.injective (g := fun z ↦ z n) (congrFun he)⟩,
    fun x ↦ hsub fun i hi ↦ ?_⟩
  · have hc : Continuous f := continuous_const.update n continuous_id
    refine IsInducing.of_comp hc (continuous_apply n) ?_
    rw [he]
    exact IsInducing.id
  · have hne : i ≠ n := fun h ↦ hn (h ▸ hi)
    simpa only [f, Function.update_of_ne hne] using (hs i hi).2

/-- Local metrizability of the countable power forces metrizability of its factor. -/
theorem metrizable_of_locallyMetrizable_pi_nat (h : LocallyMetrizableSpace (ℕ → X)) :
    MetrizableSpace X := by
  cases isEmpty_or_nonempty X with
  | inl he => infer_instance
  | inr hn =>
    obtain ⟨x⟩ := hn
    obtain ⟨U, hu, hm⟩ := h.out (fun _ ↦ x)
    obtain ⟨f, hf, hsub⟩ := exists_embedding_into_open_pi_nat isOpen_interior
      ⟨_, mem_interior_iff_mem_nhds.mpr hu⟩
    let g : X → U := fun z ↦ ⟨f z, interior_subset (hsub z)⟩
    have hg : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp hf
    exact hg.metrizableSpace

end TopologyByExample
