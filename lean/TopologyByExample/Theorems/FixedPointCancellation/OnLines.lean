/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
public import TopologyByExample.Theorems.FixedPointCancellation.Relative
import TopologyByExample.Theorems.FixedPointScaleLines
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# Relative approximation on edges of a cylinder

A small displacement of a graph in the angular sweep can be realized
with ambient support and stationary germs prescribed in advance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

/-- Relative approximation with the displacement bound chosen before the map. -/
theorem relative_lines (hm : 3 ≤ m) {K O : Set (E m)} (hk : IsCompact K)
    (hl : OnLines K) (ho : IsOpen O) (hsub : K ⊆ O) {r : ℝ} (hr : 0 < r) :
    ∃ a > 0, ∀ (f : E m → E m), ContinuousOn f K → (∀ x ∈ K, dist (f x) x ≤ a) →
      ∀ S ⊆ K, S.Finite → (∀ x ∈ S, ∀ᶠ y in 𝓝[K] x, f y = y) →
      ∀ ε > 0, ∃ g : E m ≃ₜ E m, (∀ x ∉ O, g x = x) ∧
        (∀ x, dist (g x) x < r) ∧ (∀ x ∈ S, ∀ᶠ y in 𝓝 x, g y = y) ∧
        (∀ x ∈ K, f x = x → g x = x) ∧ ∀ x ∈ K, dist (g x) (f x) < ε := by
  obtain ⟨δ, hδ, hδ'⟩ := hk.exists_cthickening_subset_open ho hsub
  let d := 2 * ((m + 1 : ℕ) : ℝ)
  have hd : 0 < d := by unfold d; positivity
  obtain ⟨a, ha, ha'⟩ := exists_between (lt_min (div_pos hδ (by norm_num : (0:ℝ) < 8))
    (div_pos hr hd))
  have haδ : 8 * a < δ := by linarith only [(lt_min_iff.mp ha').1]
  have har : 2 * (((m + 1 : ℕ) : ℝ) * a) < r := by
    rw [← mul_assoc, mul_comm]
    exact (lt_div_iff₀ hd).mp (lt_min_iff.mp ha').2
  refine ⟨a, ha, fun f hf hdist S hs hs' hp ε hε ↦ ?_⟩
  let e := (heightEquiv m).symm
  let F : V (m+1) → V (m+1) := e ∘ f ∘ e.symm
  have hm' : MapsTo e.symm (e '' K) K := by
    rintro _ ⟨x, hx, rfl⟩
    simpa using hx
  have hF : ContinuousOn F (e '' K) :=
    e.continuous.comp_continuousOn (hf.comp e.symm.continuous.continuousOn hm')
  have hF' (x) (hx : x ∈ e '' K) : dist (F x) x ≤ a := by
    obtain ⟨y, hy, rfl⟩ := hx
    simpa [F, e.isometry.dist_eq] using hdist y hy
  have hF'' (x) (hx : x ∈ e '' S) : ∀ᶠ y in 𝓝[e '' K] x, F y = y := by
    obtain ⟨y, hy, rfl⟩ := hx
    have ht := (e.symm.continuous.continuousWithinAt
      (x := e y)).tendsto_nhdsWithin hm'
    rw [e.symm_apply_apply] at ht
    filter_upwards [ht.eventually (hp y hy)] with z hz
    exact (congrArg e hz).trans (e.apply_symm_apply _)
  obtain ⟨G, hg, hg', hstat, hfix, hclose⟩ := Cancellation.relative (by omega : 4 ≤ m+1)
    (hl.linear_image e.toLinearEquiv.toLinearMap) (hk.image e.continuous) hF
    (hs'.image e) (image_mono hs) hF'' ha hF' hε
  let g := (e.toHomeomorph.trans G).trans e.symm.toHomeomorph
  have he (x) : e (g x) = G (e x) := e.apply_symm_apply _
  refine ⟨g, fun x hx ↦ ?_, fun x ↦ ?_, fun x hx ↦ ?_, fun x hx h ↦ ?_, fun x hx ↦ ?_⟩
  · apply e.injective
    rw [he]
    apply hg'
    rintro _ ⟨y, hy, rfl⟩
    change 8 * a ≤ dist (e x) (e y)
    rw [e.isometry.dist_eq]
    exact haδ.le.trans (le_of_not_gt fun h ↦
      hx (hδ' (mem_cthickening_of_dist_le _ _ _ _ hy h.le)))
  · rw [← e.isometry.dist_eq, he]
    exact (hg _).trans_lt har
  · filter_upwards [e.continuous.continuousAt.eventually
      (hstat (e x) (mem_image_of_mem _ hx))] with y hy
    exact e.injective ((he y).trans hy)
  · exact e.injective ((he x).trans (hfix _ (mem_image_of_mem _ hx) (by simp [F, h])))
  rw [← e.isometry.dist_eq, he]
  have heF : F (e x) = e (f x) := by simp [F]
  rw [← heF]
  exact hclose _ (mem_image_of_mem _ hx)

end TopologyByExample.FixedPointIndex.Sweep
