/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Route
public import TopologyByExample.Theorems.FixedPointSweep.Blend
public import TopologyByExample.Theorems.FixedPointAlexander
import Mathlib.Tactic.Linarith

/-!
# Joining the stationary family to a route

Use an Alexander isotopy with the same displacement bound as
the first map. Join it to the route by composing with the
inverse of the common endpoint, with each path kept constant
while the other one varies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

open scoped unitInterval

namespace Route

variable {m : ℕ} {δ : ℝ} (R : Route m δ)

/-- A family extending the route back to the stationary map. -/
structure Launch where
  /-- Angular motion at each parameter. -/
  f : ℝ → V m ≃ₜ V m
  /-- Joint continuity. -/
  continuous : Continuous fun p : E m ↦ f p.2 p.1
  /-- Joint continuity of the inverses. -/
  inverse : Continuous fun p : E m ↦ (f p.2).symm p.1
  /-- Stationary until parameter minus one. -/
  initial : ∀ s, s ≤ -1 → ∀ x, f s x = x
  /-- The displacement stays small through time zero. -/
  small : ∀ s, s ≤ 0 → ∀ x, dist (f s x) x < δ
  /-- Agreement with the prescribed path from time zero. -/
  follow : ∀ s, 0 ≤ s → ∀ x, f s x = (R.e (x, s)).1
  /-- All motion is spatially confined. -/
  outside : ∀ s x, 1 / 2 ≤ ‖x‖ → f s x = x

theorem launch : Nonempty R.Launch := by
  have h (x) (hx : x ∉ Metric.ball (0 : V m) (1 / 2)) : R.slice 0 x = x :=
    R.slice_fixed _ (by simpa using hx)
  obtain ⟨J, hj, he, hs⟩ := Isotopy.alexander_controlled (by norm_num) h
  let t (s : ℝ) : I := ⟨clip (s + 1), clip_mem _⟩
  have ht : Continuous t := by unfold t; fun_prop
  let f (s) := ((J.map (t s)).trans (R.slice 0).symm).trans (R.slice s)
  have left (s) (h : s ≤ 0) (x) : f s x = J.map (t s) x := by
    obtain ⟨a, ha, hl, _⟩ := R.ends
    unfold f
    rw [show R.slice s = R.slice 0 from Homeomorph.ext fun y ↦ hl y s (h.trans ha.le)]
    exact (R.slice 0).apply_symm_apply _
  refine ⟨⟨f, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · have c := J.continuous.comp
      (show Continuous fun z : E m ↦ (t z.2, z.1) by fun_prop)
    exact (R.e.continuous.comp
      (((R.slice 0).symm.continuous.comp c).prodMk continuous_snd)).fst
  · exact J.continuous_symm.comp ((ht.comp continuous_snd).prodMk
      ((R.slice 0).continuous.comp R.e.symm.continuous.fst))
  · intro s h x
    have e : t s = 0 := Subtype.ext
      (max_eq_left ((min_le_right _ _).trans (show s + 1 ≤ 0 by linarith)))
    rw [left _ (by linarith), e, J.start]
  · intro s h x
    rw [left s h]
    exact hs δ (fun y ↦ R.start y) _ _
  · intro s h x
    have e : t s = 1 := Subtype.ext (show clip (s + 1) = 1 by
      rw [clip, min_eq_left (by linarith), max_eq_right zero_le_one])
    unfold f
    rw [e, he, Homeomorph.trans_apply, Homeomorph.trans_apply,
      Homeomorph.symm_apply_apply, slice_apply]
  · intro s x hx
    have h₁ := hj (t s) x (by simpa using hx)
    have h₂ : (R.slice 0).symm x = x :=
      (R.slice 0).symm_apply_eq.mpr (R.slice_fixed _ hx).symm
    simp only [f, Homeomorph.trans_apply, h₁, h₂, R.slice_fixed _ hx]

end Route

end TopologyByExample.FixedPointIndex.Sweep
