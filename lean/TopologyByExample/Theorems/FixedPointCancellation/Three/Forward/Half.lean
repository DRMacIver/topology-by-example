/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Forward.Double

/-!
# Halving the transverse directions at the other end

Translate the inverse of an axis-fixing doubling isotopy.
The transverse formula is read off on a smaller neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

/-- A transverse contraction near the terminal endpoint, leaving
the whole of the axis fixed throughout the isotopy. -/
theorem transverse_half (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
    {R : ℝ} (hr : 0 < R) :
    ∃ H ∈ Isotopy.supportedIn (closedBall ((1, 0) : ℝ × E) R),
      (∀ t s, H.map t (s, 0) = (s, 0)) ∧
      ∀ᶠ p in 𝓝 (1, 0), H.map 1 p = (p.1, (1 / 2 : ℝ) • p.2) := by
  obtain ⟨L, hl, ha, he⟩ := transverse_double E hr
  let q : ℝ × E := (1, 0)
  let H := L.inverse.conjugate (Homeomorph.addRight q)
  have h (t p) : H.map t p = (L.map t).symm (p - q) + q := by
    rw [sub_eq_add_neg]
    rfl
  refine ⟨H, fun t p hp ↦ ?_, fun t s ↦ ?_, ?_⟩
  · have hn : p - q ∉ closedBall 0 R := by
      rwa [mem_closedBall_zero_iff, ← dist_eq_norm]
    rw [h, (L.map t).symm_apply_eq.mpr (hl t _ hn).symm, sub_add_cancel]
  · have hx : L.map t ((s, 0) - q) = (s, 0) - q := by
      simpa [q] using ha t (s - 1)
    rw [h, (L.map t).symm_apply_eq.mpr hx.symm, sub_add_cancel]
  let c (p : ℝ × E) := (p.1 - 1, (1 / 2 : ℝ) • p.2)
  have hc : Continuous c := by unfold c; fun_prop
  have ht : Tendsto c (𝓝 q) (𝓝 0) := by
    have hq : c q = 0 := by simp [q, c]
    exact hq ▸ hc.tendsto q
  filter_upwards [ht.eventually he] with p hp
  have he' : L.map 1 (c p) = p - q := by
    rw [hp]
    refine Prod.ext rfl ?_
    simp [c, q, smul_smul]
  rw [h, (L.map 1).symm_apply_eq.mpr he'.symm]
  simp [c, q]

end TopologyByExample.FixedPointIndex.Cancellation.Three
