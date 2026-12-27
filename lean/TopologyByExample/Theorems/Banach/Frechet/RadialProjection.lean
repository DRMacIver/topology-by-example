/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Projection
public import TopologyByExample.Theorems.Banach.RadialHomeomorph

/-!
# Near-homeomorphisms from open tubes

A choice of centre in each fibre turns the projection into a product
projection if the recentered fibres form a radial family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.Frechet

variable {X E V : Type*} [TopologicalSpace X] [TopologicalSpace V] [TopologicalSpace E]
  [AddCommGroup E] [Module ℝ E] [ContinuousSMul ℝ E]

/-- Fibrewise translation by a continuous section. -/
def translate [IsTopologicalAddGroup E] {s : X → E} (hs : Continuous s) : X × E ≃ₜ X × E where
  toFun p := (p.1, s p.1 + p.2)
  invFun p := (p.1, p.2 - s p.1)
  left_inv := by rintro ⟨x, v⟩; simp
  right_inv := by rintro ⟨x, v⟩; simp
  continuous_toFun := continuous_fst.prodMk ((hs.comp continuous_fst).add continuous_snd)
  continuous_invFun := continuous_fst.prodMk (continuous_snd.sub (hs.comp continuous_fst))

/-- Transfer the near-homeomorphism property to a map with radial fibres
in an arbitrary system of product coordinates. -/
theorem near_of_radial (ex : X ≃ₜ Lines) (ee : E ≃ₜ Lines) (f : V → X)
    (e : X × E ≃ₜ V) (he : ∀ p, f (e p) = p.1)
    {S : Set V} (h : IsRadialFamily (e ⁻¹' S)) :
    IsNearHomeomorphism (fun p : S ↦ f p.val) := by
  let i : X × E ≃ₜ S := h.trivialization.trans (e.subtype fun _ ↦ Iff.rfl)
  have hi (p : X × E) : f (i p).val = p.1 := he (h.trivialization p).val
  intro U ho hd
  obtain ⟨k, hk⟩ := isNearHomeomorphism_fst ex ee U ho hd
  refine ⟨i.symm.trans k, fun p ↦ ?_⟩
  have heq := hi (i.symm p)
  rw [i.apply_symm_apply] at heq
  change (f p.val, k (i.symm p)) ∈ U
  rw [heq]
  exact hk _

end TopologyByExample.Banach.Frechet
