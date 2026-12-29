/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAlexander
import Mathlib.Topology.UrysohnsLemma

/-!
# Extending a transverse homeomorphism along an axis

The Alexander isotopy fixes the origin in each transverse plane.
Vary its final time along the axis, with a plateau about zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- Realize a change of transverse coordinates on an open slab by
an isotopy supported in a coordinate ball. The axis stays fixed. -/
theorem transverse_taper {r : ℝ} (hr : 0 < r) {k : E ≃ₜ E}
    (hk : ∀ y ∉ ball 0 r, k y = y) (h₀ : k 0 = 0) :
    ∃ J ∈ Isotopy.supportedIn (closedBall (0 : ℝ × E) r),
      (∀ t s, J.map t (s, 0) = (s, 0)) ∧ (∀ p, (J.map 1 p).1 = p.1) ∧
      ∀ᶠ s in 𝓝 0, ∀ y, J.map 1 (s, y) = (s, k y) := by
  obtain ⟨F, hf, he, ha, -⟩ := Isotopy.alexander_controlled_center hr hk
  obtain ⟨g, hg₀, hg₁, hg⟩ := exists_continuous_zero_one_of_isClosed
    (isOpen_ball (x := (0 : ℝ)) (ε := r)).isClosed_compl
    (isClosed_closedBall (x := 0) (ε := r / 2))
    (disjoint_compl_left.mono_right (closedBall_subset_ball (half_lt_self hr)))
  let c (s : ℝ) : I := ⟨g s, hg s⟩
  have hc : Continuous c := g.continuous.subtype_mk _
  let b (p : I × (ℝ × E)) := (p.1 * c p.2.1, p.2.2)
  have hb : Continuous b := by unfold b; fun_prop
  let H (t : I) : ℝ × E ≃ₜ ℝ × E :=
    { toFun := fun p ↦ (p.1, F.map (t * c p.1) p.2)
      invFun := fun p ↦ (p.1, (F.map (t * c p.1)).symm p.2)
      left_inv := fun p ↦ by simp
      right_inv := fun p ↦ by simp
      continuous_toFun := continuous_fst.prodMk
        (F.continuous.comp (hb.comp (continuous_const.prodMk continuous_id)))
      continuous_invFun := continuous_fst.prodMk
        (F.continuous_symm.comp (hb.comp (continuous_const.prodMk continuous_id))) }
  let J : Isotopy (ℝ × E) := ⟨H, fun p ↦ by simp [H, F.start],
    continuous_snd.fst.prodMk (F.continuous.comp hb),
    continuous_snd.fst.prodMk (F.continuous_symm.comp hb)⟩
  refine ⟨J, fun t p hp ↦ ?_, fun t s ↦ Prod.ext rfl (ha h₀ _), fun p ↦ rfl, ?_⟩
  · change (p.1, F.map (t * c p.1) p.2) = p
    by_cases h : p.2 ∈ ball 0 r
    · have h' : p.1 ∉ ball 0 r := by
        intro hm
        apply hp
        rw [mem_closedBall_zero_iff, Prod.norm_def]
        exact (max_lt (mem_ball_zero_iff.mp hm) (mem_ball_zero_iff.mp h)).le
      have hz : c p.1 = 0 := Subtype.ext (hg₀ h')
      rw [hz, mul_zero, F.start]
    exact Prod.ext rfl (hf _ _ h)
  filter_upwards [closedBall_mem_nhds (0 : ℝ) (half_pos hr)] with s hs y
  have hc' : c s = 1 := Subtype.ext (hg₁ hs)
  change (s, F.map (1 * c s) y) = _
  rw [hc', mul_one, he]

end TopologyByExample.FixedPointIndex.Cancellation.Three
