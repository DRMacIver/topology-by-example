/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Levels
import TopologyByExample.Theorems.FixedPointAxisMotion
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Localising an increasing change of parameter

Clip the increasing homeomorphism between the first coordinate
plus or minus half the distance to the complement of the patch.
Both bounds are themselves strictly increasing on every line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

local notation "V" => ℝ × ℝ × ℝ

open Metric

private def clip (U : Set V) (h : ℝ ≃o ℝ) (p : V) : ℝ :=
  max (p.1 - infDist p Uᶜ / 2) (min (p.1 + infDist p Uᶜ / 2) (h p.1))

private theorem strict_clip (U : Set V) (h : ℝ ≃o ℝ) (q : ℝ × ℝ) :
    StrictMono (fun s ↦ clip U h (s, q)) := by
  intro x y hxy
  have h₁ := infDist_le_infDist_add_dist (s := Uᶜ) (x := (x, q)) (y := (y, q))
  have h₂ := infDist_le_infDist_add_dist (s := Uᶜ) (x := (y, q)) (y := (x, q))
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq,
    abs_of_neg (sub_neg.mpr hxy)] at h₁
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq,
    abs_of_pos (sub_pos.mpr hxy)] at h₂
  exact max_lt_max (by dsimp; linarith)
    (min_lt_min (by dsimp; linarith) (h.strictMono hxy))

private theorem clip_bound {ε : ℝ} (hε : 0 < ε) (U : Set V) {h : ℝ ≃o ℝ}
    (hh : ∀ s, dist (h s) s < ε) (p : V) : |clip U h p - p.1| ≤ ε := by
  have hv := hh p.1
  rw [Real.dist_eq, abs_lt] at hv
  have hd : 0 ≤ infDist p Uᶜ := infDist_nonneg
  rw [abs_le, clip]
  constructor
  · rw [le_sub_iff_add_le]
    exact (le_min (by linarith) (by linarith)).trans (le_max_right _ _)
  rw [sub_le_iff_le_add]
  exact max_le (by linarith) ((min_le_right _ _).trans (by linarith))

private theorem margin {U D : Set V} (ho : IsOpen U) (hn : Uᶜ.Nonempty)
    (hk : IsCompact D) (hs : D ⊆ U) : ∃ ε : ℝ, 0 < ε ∧ ∀ p ∈ D, ε ≤ infDist p Uᶜ / 2 := by
  rcases D.eq_empty_or_nonempty with rfl | h
  · exact ⟨1, one_pos, fun _ hp ↦ hp.elim⟩
  obtain ⟨p, hp, hm⟩ := hk.exists_isMinOn h (continuous_infDist_pt Uᶜ).continuousOn
  have hh := (ho.isClosed_compl.notMem_iff_infDist_pos hn).mp (fun hu ↦ hu (hs hp))
  exact ⟨_, half_pos hh, fun _ hx ↦ div_le_div_of_nonneg_right (hm hx) (by norm_num)⟩

/-- Move the first coordinates of a compact set off a second
nowhere dense set, by a homeomorphism supported in an open patch. -/
theorem move_inside {U D : Set V} {T : Set ℝ} (ho : IsOpen U) (hn : Uᶜ.Nonempty)
    (hk : IsCompact D) (hs : D ⊆ U) (hK : interior (Prod.fst '' D) = ∅)
    (ht : IsClosed T) (hT : interior T = ∅) :
    ∃ (F : V ≃ₜ V) (h : ℝ ≃o ℝ), (∀ x ∉ U, F x = x) ∧
      (∀ x, (F x).2 = x.2) ∧ (∀ x ∈ D, (F x).1 = h x.1) ∧
      Disjoint (h '' (Prod.fst '' D)) T := by
  obtain ⟨ε, hε, hd⟩ := margin ho hn hk hs
  obtain ⟨h, hh, hdis⟩ := move_levels (hk.image continuous_fst) hK ht hT hε
  have hc : Continuous (clip U h) := by
    have hf := continuous_infDist_pt Uᶜ
    unfold clip
    fun_prop
  obtain ⟨J, hJ, hfix⟩ := axis_isotopy hc (strict_clip U h) (clip_bound hε U hh)
  refine ⟨J.map 1, h, fun x hx ↦ hfix _ _ ?_, fun x ↦ by rw [hJ],
    fun x hx ↦ ?_, hdis⟩
  · rw [clip, infDist_zero_of_mem (show x ∈ Uᶜ from hx), zero_div, sub_zero, add_zero,
      max_eq_left (min_le_left _ _)]
  · rw [hJ]
    change clip U h x = _
    have hnear := (hh x.1).trans_le (hd x hx)
    rw [Real.dist_eq, abs_lt] at hnear
    rw [clip, min_eq_right (by linarith : h x.1 ≤ _), max_eq_right (by linarith)]

end TopologyByExample.FixedPointIndex.PanelContact
