/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMovingPreimages
import Mathlib.Tactic.TypeStar

/-!
# Local continuous choices of noncritical preimages

The parameter and target can each vary continuously over an
arbitrary space. A branch is prescribed by the choice of a single
regular preimage. Analytic continuation over a small disc is only
needed for a square root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {p g : X → ℂ} {a : X} {z : ℂ} {U : Set X}

/-- Locally lift a continuous target through a varying quadratic map,
with any prescribed noncritical value over the base point. -/
theorem exists_continuous_quadratic_preimage (hu : U ∈ 𝓝 a)
    (hp : ContinuousOn p U) (hg : ContinuousOn g U)
    (hz : z ≠ 0) (he : quadraticMap (p a) z = g a) :
    ∃ V ∈ 𝓝 a, V ⊆ U ∧ ∃ h : X → ℂ, ContinuousOn h V ∧ h a = z ∧
      ∀ b ∈ V, quadraticMap (p b) (h b) = g b := by
  have he' : quadraticMap 0 z = id ((g - p) a) := by
    change z ^ 2 + 0 = g a - p a
    rw [add_zero, eq_sub_iff_add_eq]
    exact he
  obtain ⟨W, hw, -, k, hk, ha, heq⟩ :=
    exists_moving_quadratic_preimage (p := fun _ ↦ 0) univ_mem
      (differentiableOn_const _) differentiableOn_id hz he'
  refine ⟨U ∩ (g - p) ⁻¹' W, inter_mem hu
    (((hg.sub hp).continuousAt hu).preimage_mem_nhds hw), inter_subset_left,
    k ∘ (g - p), hk.continuousOn.comp ((hg.sub hp).mono inter_subset_left)
      (fun _ h ↦ h.2), ha, fun b hb ↦ ?_⟩
  have ht : k ((g - p) b) ^ 2 + 0 = g b - p b := heq _ hb.2
  rw [add_zero, eq_sub_iff_add_eq] at ht
  exact ht

/-- A finite orbit segment avoiding the critical point can be
continued locally backwards from its moving endpoint. -/
theorem exists_continuous_quadratic_preimage_iterate (hu : U ∈ 𝓝 a)
    (hp : ContinuousOn p U) (hg : ContinuousOn g U) {n : ℕ}
    (hz : ∀ i < n, (quadraticMap (p a))^[i] z ≠ 0)
    (he : (quadraticMap (p a))^[n] z = g a) :
    ∃ V ∈ 𝓝 a, V ⊆ U ∧ ∃ h : X → ℂ, ContinuousOn h V ∧ h a = z ∧
      ∀ b ∈ V, (quadraticMap (p b))^[n] (h b) = g b := by
  induction n generalizing z with
  | zero => exact ⟨U, hu, Subset.rfl, g, hg, he.symm, fun _ _ ↦ rfl⟩
  | succ n ih =>
    rw [iterate_succ_apply] at he
    obtain ⟨W, hw, hs, k, hk, h₀, h₁⟩ := ih (fun i hi ↦ by
      rw [← iterate_succ_apply]; exact hz _ (Nat.succ_lt_succ hi)) he
    obtain ⟨V, hv, ht, h, hh, ha, he⟩ := exists_continuous_quadratic_preimage hw
      (hp.mono hs) hk (hz 0 (Nat.zero_lt_succ n)) h₀.symm
    refine ⟨V, hv, ht.trans hs, h, hh, ha, fun b hb ↦ ?_⟩
    rw [iterate_succ_apply, he b hb, h₁ b (ht hb)]

end TopologyByExample
