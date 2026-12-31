/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Push.Local
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# A terminal ray of agreement

Move the centre of compactification to the end of the relevant
segment. The local representative agrees on an entire terminal ray
and on a neighbourhood of the initial point of that shorter ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Push

open Crossing

local notation "V" => ℝ × ℝ × ℝ

/-- Realise a bounded homeomorphism fixing a ray by a local isotopy
that agrees at its final time on a slightly longer ray. -/
theorem localize_ray {K : V ≃ₜ V} {M b : ℝ} {U : Set V} (hb : 0 < b)
    (hu : U ∈ 𝓝 (b, 0)) (hd : ∀ x, dist (K x) x ≤ M)
    (ha : ∀ t : ℝ, b ≤ t → K (t, 0) = (t, 0)) :
    ∃ (L : Isotopy V) (c : ℝ), Supported L U ∧ c ∈ Ioo 0 b ∧
      (∀ᶠ x in 𝓝 (c, 0), L.map 1 x = K x) ∧
      ∀ s : ℝ, c ≤ s → L.map 1 (s, 0) = K (s, 0) := by
  let p : V := (b, 0)
  let T := Homeomorph.addRight p
  let F := (T.trans K).trans T.symm
  have hT (s : ℝ) : T (s, 0) = (s + b, 0) := Prod.ext rfl (zero_add _)
  have hT' (s : ℝ) : T.symm (s, 0) = (s - b, 0) := by
    apply T.symm_apply_eq.mpr
    rw [hT, sub_add_cancel]
  have hT₀ : T 0 = p := zero_add _
  have hU : T ⁻¹' U ∈ 𝓝 0 :=
    T.continuous.continuousAt.preimage_mem_nhds (by rwa [hT₀])
  have hF (x) : dist (F x) x ≤ M := by
    change dist (K (x + p) + -p) x ≤ M
    rw [dist_eq_norm, show K (x + p) + -p - x = K (x + p) - (x + p) by abel,
      ← dist_eq_norm]
    exact hd _
  have hr (s : ℝ) (hs : 0 ≤ s) : F (s, 0) = (s, 0) := by
    apply T.symm_apply_eq.mpr
    change K (T (s, 0)) = _
    rw [hT, ha _ (le_add_of_nonneg_left hs)]
  obtain ⟨J, hj, he, he'⟩ := localize_zero hU hF hr
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp he
  obtain ⟨d, hd₀, hu'⟩ := exists_between (lt_min hε hb)
  obtain ⟨hdε, hdb⟩ := lt_min_iff.mp hu'
  have hnear (s : ℝ) (hl : b - d ≤ s) (hh : s ≤ b) : T.symm (s, 0) ∈ ball 0 ε := by
    rw [hT', mem_ball_zero_iff, Prod.norm_def, Real.norm_eq_abs, norm_zero]
    exact max_lt (abs_lt.mpr ⟨by linarith, by linarith⟩) hε
  have agree (x) (hx : J.map 1 (T.symm x) = F (T.symm x)) :
      (J.conjugate T).map 1 x = K x := by
    change T (J.map 1 (T.symm x)) = _
    rw [hx]
    change T (T.symm (K (T (T.symm x)))) = _
    rw [T.apply_symm_apply, T.apply_symm_apply]
  refine ⟨J.conjugate T, b - d, carry hj, ⟨sub_pos.mpr hdb, sub_lt_self _ hd₀⟩,
    ?_, fun s hsc ↦ agree _ ?_⟩
  · filter_upwards [(isOpen_ball.preimage T.symm.continuous).mem_nhds
      (hnear (b - d) le_rfl (sub_le_self _ hd₀.le))] with x hx
    exact agree x (hs hx)
  rcases le_total s b with h | h
  · exact hs (hnear _ hsc h)
  rw [hT', he' _ (sub_nonneg.mpr h), hr _ (sub_nonneg.mpr h)]

end TopologyByExample.FixedPointIndex.Cancellation.Three.Push
