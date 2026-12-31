/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSquareAvoidance
public import TopologyByExample.Theorems.FixedPointChartArc
public import TopologyByExample.Theorems.FixedPointSourcePatch
import TopologyByExample.Theorems.FixedPointControl
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Relative avoidance of a straight arc by a square

Install a small coordinate perturbation near the compact set of
contacts. Keep the prescribed closed part of the domain unchanged.
The change can be confined to the original arc chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- A map of the square can avoid the segment on A while staying fixed
on B, provided it already avoids the segment on their intersection.
All points mapping to the chart still map to it after the change. -/
theorem relative_square_off_arc (hm : 4 ≤ m) {v : V} {i : Fin m} (hv : v i = 0)
    (hn : ‖v‖ < 1) {e : V → X} (he : IsOpenEmbedding e)
    {A B : Set (I × I)} (ha : IsClosed A) (hb : IsClosed B)
    {f : I × I → X} (hf : Continuous f)
    (h : ∀ x ∈ A ∩ B, f x ∉ range (chartArc e v)) :
    ∃ g : I × I → X, Continuous g ∧ EqOn g f B ∧
      (∀ x ∈ A, g x ∉ range (chartArc e v)) ∧ ∀ x, f x ∈ range e → g x ∈ range e := by
  let L := range (chartArc e v)
  have hL : IsCompact L := isCompact_range (chartArc.continuous he v)
  let W := (f ⁻¹' (e '' ball 0 1)) ∩ Bᶜ
  have ho : IsOpen W := ((he.isOpenMap _ isOpen_ball).preimage hf).inter hb.isOpen_compl
  have hs : A ∩ f ⁻¹' L ⊆ W := fun x hx ↦
    ⟨chartArc.subset_cube e hn hx.2, fun hx' ↦ h x ⟨hx.1, hx'⟩ hx.2⟩
  obtain ⟨T, ht, hsub, hcl⟩ := normal_exists_closure_subset
    (ha.inter (hL.isClosed.preimage hf)) ho hs
  have haway : f '' (A ∩ Tᶜ) ⊆ Lᶜ := by
    rintro _ ⟨x, hx, rfl⟩ hf'
    exact hx.2 (hsub ⟨hx.1, hf'⟩)
  have hk := (ha.inter ht.isClosed_compl).isCompact.image hf
  obtain ⟨δ, hδ, hd⟩ := hk.exists_cthickening_subset_open hL.isClosed.isOpen_compl haway
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 1)
  obtain ⟨η, hη, hu⟩ := ambient_control he hδ
  obtain ⟨p, hp, hp', hpL⟩ := approximate_square_off_line hm hv (w.continuous.comp hf) hη
  have hm' : MapsTo f W (e '' closedBall 0 1) :=
    fun _ hx ↦ image_mono ball_subset_closedBall hx.1
  obtain ⟨g, hg, hfix, hnew, hnear⟩ := patch_in_source he w.continuous hw hf hp
    isClosed_closure ho hcl hm'
  refine ⟨g, hg, fun x hx ↦ hfix x (fun h ↦ h.2 hx), fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hT : x ∈ T
    · rw [hnew _ (subset_closure hT)]
      rintro ⟨t, ht⟩
      exact hpL x t (he.injective ht.symm)
    have hd' : dist (g x) (f x) < δ := by
      by_cases hW : x ∈ W
      · obtain ⟨y, hy, hf'⟩ := hm' hW
        obtain ⟨z, hz, hz'⟩ := hnear x hW
        have hlt : dist z (w (f x)) < η := hz'.trans_lt (hp' x)
        rw [← hf', hw y hy, dist_eq_norm] at hlt
        rw [hz, ← hf']
        exact hu _ _ (mem_closedBall_zero_iff.mp hy) hlt
      rw [hfix x hW, dist_self]
      exact hδ
    exact hd (mem_cthickening_of_dist_le _ _ _ _
      (mem_image_of_mem _ (show x ∈ A ∩ Tᶜ from ⟨hx, hT⟩)) hd'.le)
  · by_cases hW : x ∈ W
    · obtain ⟨z, hz, -⟩ := hnear x hW
      exact ⟨z, hz.symm⟩
    rwa [hfix x hW]

end TopologyByExample.FixedPointIndex
