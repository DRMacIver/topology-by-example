/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Adjust
import Mathlib.Tactic.Linarith

/-!
# Pulling a prescribed height back to the source

Uniform continuity of the original inverse suffices. The preliminary
change of the ambient map is so small that its inverse contributes
less than the available tolerance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

variable {K O : Set (E m)} {H : E m ≃ₜ E m}

/-- A small ambient change and a target in source coordinates, stationary
near finitely many crossings, whose corrected height avoids zero elsewhere. -/
theorem edge_target (hH : Inside H univ) (hk : IsCompact K)
    (hz : ∀ x ∈ K, x.2 = 0) {i : Fin m} {e : ℝ → E m} (he : Continuous e)
    (hki : ∀ x ∈ K, e (x.1 i) = x) (ho : IsOpen O) (hko : MapsTo H K O)
    {ε r : ℝ} (hε : 0 < ε) (hr : 0 < r) :
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      ∃ S ⊆ K, S.Finite ∧ (∀ x ∈ S, AffineAt (H.trans L) x) ∧
        ∃ f : E m → E m, ContinuousOn f K ∧ (∀ x ∈ K, dist (f x) x ≤ r) ∧
          (∀ x ∈ S, ∀ᶠ y in 𝓝[K] x, f y = y) ∧
          ∀ x ∈ K, (L (H (f x))).2 = 0 → x ∈ S := by
  obtain ⟨η, hη, hu⟩ := Metric.uniformContinuous_iff.mp hH.symm.uniform r hr
  obtain ⟨δ, hδ, hδ'⟩ := exists_between (lt_min hε (show 0 < η / 6 by positivity))
  obtain ⟨L, hl, hd, S, hs, hs', ha, p, hp, hp', heq, hne⟩ :=
    guided_adjustment hH hk hz he hki ho hko hδ
  let t (x : E m) := ((L (H x)).1, p x)
  let f (x : E m) := H.symm (L.symm (t x))
  have ht : ContinuousOn t K :=
    (L.continuous.comp H.continuous).fst.continuousOn.prodMk hp
  refine ⟨L, hl, fun y ↦ (hd y).trans (lt_min_iff.mp hδ').1,
    S, hs, hs', ha, f, (H.symm.continuous.comp L.symm.continuous).comp_continuousOn ht,
    fun x hx ↦ ?_, fun x hx ↦ ?_, fun x hx h ↦ hne x hx ?_⟩
  · have h₁ : dist (t x) (L (H x)) ≤ 4 * δ := by
      unfold t
      rw [Prod.dist_eq]
      refine max_le ((dist_self _).trans_le (by positivity)) ?_
      rw [Real.dist_eq]
      exact hp' x hx
    have h₂ := hd (L.symm (t x))
    rw [L.apply_symm_apply, dist_comm] at h₂
    have h : dist (L.symm (t x)) (H x) < η := by
      linarith only [h₁, h₂, hd (H x), (lt_min_iff.mp hδ').2,
        dist_triangle (L.symm (t x)) (t x) (H x),
        dist_triangle (t x) (L (H x)) (H x)]
    simpa only [f, H.symm_apply_apply] using (hu h).le
  · filter_upwards [heq x hx] with y hy
    unfold f t
    rw [hy, Prod.mk.eta, L.symm_apply_apply, H.symm_apply_apply]
  · unfold f at h
    rw [H.apply_symm_apply, L.apply_symm_apply] at h
    exact h

end TopologyByExample.FixedPointIndex.Sweep
