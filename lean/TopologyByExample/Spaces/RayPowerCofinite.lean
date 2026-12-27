/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerLex
public import Mathlib.Data.Set.Card

/-!
# Cofinite subspaces obstruct α-left orderings

Every proper principal initial segment in the restricted order is finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Function

variable {X I : Type} [TopologicalSpace X]

theorem of_cofinite {f : I → X} (hi : Injective f)
    (hco : ∀ U, IsOpen U → (f ⁻¹' U).Nonempty → (f ⁻¹' U)ᶜ.Finite)
    (h : HasLeftOrder X) : Countable I := by
  obtain ⟨ord, hc⟩ := h
  let _ := LinearOrder.lift' f hi
  have hm : StrictMono (fun i : I ↦ (Iic i).encard) := by
    intro i j hij
    have hf : (Iic i).Finite := by
      have he : Iic i = (f ⁻¹' {x | x ≤ f i}ᶜ)ᶜ := by
        ext y
        simp only [mem_Iic, mem_compl_iff, mem_preimage, mem_ofPred_eq, not_not]
        rfl
      rw [he]
      exact hco _ (hc _).isOpen_compl ⟨j, not_le.mpr (show f i < f j from hij)⟩
    exact hf.encard_lt_encard
      ⟨Iic_subset_Iic.mpr hij.le, fun hsub ↦ hij.not_ge (hsub self_mem_Iic)⟩
  exact hm.injective.countable

end TopologyByExample.RayPowers
