/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Norm

/-!
# Summation over an invariant set

A function with vanishing sums on the cosets of a finite subspace has
zero sum on any finite union of these cosets. This gives monotonicity of
the kernels without choosing representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Window

variable {W T : Window} {f : Full}

theorem sum_zero_on_invariant (hf : W.norm f = 0) (s : Finset V)
    (hs : ∀ x ∈ s, ∀ w ∈ W.val, x + w ∈ s) : ∑ x ∈ s, f x = 0 := by
  classical
  induction s using Finset.strongInductionOn with | _ s ih
  obtain rfl | ⟨a, ha⟩ := s.eq_empty_or_nonempty
  · exact Finset.sum_empty
  let t := W.property.toFinset.image (a + ·)
  have ht : t ⊆ s := by
    intro x hx
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hx
    exact hs a ha w (W.property.mem_toFinset.mp hw)
  have he : a ∈ t :=
    Finset.mem_image.mpr ⟨0, W.property.mem_toFinset.mpr W.val.zero_mem, add_zero a⟩
  have hlt : s \ t ⊂ s :=
    ⟨Finset.sdiff_subset, fun h ↦ (Finset.mem_sdiff.mp (h ha)).2 he⟩
  have ht' : ∑ x ∈ t, f x = 0 := by
    rw [Finset.sum_image (add_right_injective a).injOn]
    exact congrFun hf a
  rw [← Finset.sum_sdiff ht, ht', add_zero]
  apply ih _ hlt
  intro x hx w hw
  obtain ⟨hx, hn⟩ := Finset.mem_sdiff.mp hx
  refine Finset.mem_sdiff.mpr ⟨hs x hx w hw, fun h ↦ hn ?_⟩
  obtain ⟨u, hu, hu'⟩ := Finset.mem_image.mp h
  refine Finset.mem_image.mpr ⟨u + w, W.property.mem_toFinset.mpr
    (W.val.add_mem (W.property.mem_toFinset.mp hu) hw), ?_⟩
  rw [← add_assoc, hu', add_assoc, ZModModule.add_self, add_zero]

theorem norm_mono (h : W.val ≤ T.val) (hf : W.norm f = 0) : T.norm f = 0 := by
  funext a
  have ha : W.norm (fun x ↦ f (a + x)) = 0 := by
    funext b
    simp only [norm_apply, ← add_assoc]
    exact congrFun hf (a + b)
  refine sum_zero_on_invariant ha _ fun x hx w hw ↦ T.property.mem_toFinset.mpr ?_
  exact T.val.add_mem (T.property.mem_toFinset.mp hx) (h hw)

end Window

end TopologyByExample.ConnectedCuts.Boolean
