/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Tent
import TopologyByExample.Theorems.FixedPointAxisMotion
import TopologyByExample.Theorems.BrownMonotoneEngulfing
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Accelerating the motion along a chart axis

Push a chosen parameter past a specified value without moving any
point backwards. The supporting tube can be arbitrarily narrow
about a compact subinterval of the open unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Crossing BrownMonotone Metric

namespace Tent

private theorem speed {c v : ℝ} (hc : 0 < c) (hv : c < v) (hv' : v < 1) :
    ∃ h : ℝ → ℝ, Continuous h ∧ StrictMono h ∧ (∀ s, s ≤ h s) ∧
      ∃ u w, 0 < u ∧ w < 1 ∧ u < w ∧ h c = v ∧ ∀ s ∉ Icc u w, h s = s := by
  obtain ⟨u, hu, huc⟩ := exists_between hc
  obtain ⟨w, hvw, hw⟩ := exists_between hv'
  let g := bendOrderIso u c v w huc (hv.trans hvw) (huc.trans hv) hvw
  refine ⟨fun t ↦ max t (g t), continuous_id.max g.continuous,
    fun _ _ h ↦ max_lt_max h (g.strictMono h), fun _ ↦ le_max_left _ _,
    u, w, hu, hw, huc.trans (hv.trans hvw), ?_, ?_⟩
  · change max c (g c) = v
    rw [show g c = v from bendOrderIso_apply_middle _ _ _ _ _ _ _ _, max_eq_right hv.le]
  intro t ht
  have hg : g t = t := by
    rcases not_and_or.mp ht with h | h
    · exact bendOrderIso_apply_le _ _ _ _ _ _ _ _ (not_le.mp h).le
    exact bendOrderIso_apply_ge _ _ _ _ _ _ _ _ (not_le.mp h).le
  exact (congrArg (max t) hg).trans (max_self _)

/-- Move a middle parameter forwards, with all displacements
nonnegative in the first coordinate. -/
theorem slide {c v : ℝ} {U : Set Space} (hc : 0 < c) (hv : c < v) (hv' : v < 1)
    (ho : IsOpen U) (ha : ∀ s ∈ Ioo (0 : ℝ) 1, (s, 0) ∈ U) :
    ∃ R : Isotopy Space, Supported R U ∧ (∀ x, x.1 ≤ (R.map 1 x).1) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∃ t ∈ Icc (0 : ℝ) 1,
        R.map 1 (s, 0) = (t, 0) ∧ s ≤ t ∧ (c ≤ s → v ≤ t) := by
  obtain ⟨h, hh, hm, hs, u, w, hu, hw, huw, he, hout⟩ := speed hc hv hv'
  have hsub : Icc u w ×ˢ ({0} : Set (ℝ × ℝ)) ⊆ U := by
    rintro ⟨s, y⟩ ⟨ht, hy⟩
    obtain rfl : y = 0 := hy
    exact ha s ⟨hu.trans_le ht.1, ht.2.trans_lt hw⟩
  obtain ⟨A, B, -, hB, hA, hz, hin⟩ :=
    generalized_tube_lemma isCompact_Icc isCompact_singleton ho hsub
  obtain ⟨r, hr, hbr⟩ := nhds_basis_closedBall.mem_iff.mp (hB.mem_nhds (hz rfl))
  obtain ⟨θ, h₀, h₁, hθ⟩ := exists_continuous_zero_one_of_isClosed
    (isOpen_ball (x := (0 : ℝ × ℝ)) (ε := r)).isClosed_compl isClosed_singleton
    (disjoint_singleton_right.mpr (not_not.mpr (mem_ball_self hr)))
  let g (p : Space) := p.1 + θ p.2 * (h p.1 - p.1)
  have hg : Continuous g := by unfold g; fun_prop
  have hm' (y) : StrictMono fun s ↦ g (s, y) :=
    strictMono_blend strictMono_id hm ⟨θ y, hθ y⟩
  have he' : h 1 = 1 := hout _ fun ht ↦ hw.not_ge ht.2
  have hb (p) : |g p - p.1| ≤ 1 := by
    unfold g
    rw [add_sub_cancel_left, abs_mul, abs_of_nonneg (hθ _).1,
      abs_of_nonneg (sub_nonneg.mpr (hs _))]
    refine (mul_le_of_le_one_left (sub_nonneg.mpr (hs _)) (hθ _).2).trans ?_
    by_cases hp : p.1 ∈ Icc u w
    · exact (sub_le_self _ (hu.le.trans hp.1)).trans
        ((hm.monotone (hp.2.trans hw.le)).trans_eq he')
    rw [hout _ hp, sub_self]
    exact zero_le_one
  obtain ⟨R, hR, hfix⟩ := axis_isotopy hg hm' hb
  refine ⟨R, ⟨_, isCompact_Icc.prod (isCompact_closedBall _ _),
    (prod_mono hA hbr).trans hin, fun t p hp ↦ hfix t p ?_⟩, fun x ↦ ?_, ?_⟩
  · by_cases h : p.2 ∈ ball 0 r
    · have hn : p.1 ∉ Icc u w := fun h' ↦ hp ⟨h', ball_subset_closedBall h⟩
      simp [g, hout _ hn]
    simp [g, h₀ (show p.2 ∈ (ball 0 r)ᶜ from h)]
  · rw [hR]
    exact le_add_of_nonneg_right (mul_nonneg (hθ _).1 (sub_nonneg.mpr (hs _)))
  intro s ht
  refine ⟨h s, ⟨ht.1.trans (hs s), (hm.monotone ht.2).trans_eq he'⟩, ?_, hs s,
    fun h ↦ he.symm.trans_le (hm.monotone h)⟩
  rw [hR]
  simp [g, h₁ (show (0 : ℝ × ℝ) ∈ ({0} : Set (ℝ × ℝ)) from rfl)]

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
