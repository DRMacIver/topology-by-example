/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Cover.Motion
public import TopologyByExample.Theorems.Banach.Selection.Cover.Interpolator
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Open constraints on a convex-valued field over a C-space

Intersect a closed convex field with an open graph. If every resulting
fiber contains a dense nonempty convex subset, then it has enough
local contractions for the selection theorem. A first short segment
enters the convex subset, and a second segment moves to a single
point. Only at the central parameter need we enter the convex subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X]

/-- A compact upper semicontinuous field remains inside an open graph
near every parameter where its entire value is in that graph. -/
theorem eventually_subset_of_open_graph [TopologicalSpace E]
    {K U : X → Set E} (hu : UpperHemicontinuous K) (ho : HasOpenCGraph U)
    {x : X} (hk : IsCompact (K x)) (hs : K x ⊆ U x) :
    ∀ᶠ y in 𝓝 x, K y ⊆ U y := by
  obtain ⟨V, W, hv, hw, hx, hkw, hsub⟩ := generalized_tube_lemma isCompact_singleton hk ho
    (by rintro ⟨_, v⟩ ⟨(rfl : _ = x), hv⟩; exact hs hv)
  filter_upwards [hv.mem_nhds (hx (mem_singleton _)), hu.forall_isOpen x W hw hkw]
    with y hy hy' v h
  exact hsub (show (y, v) ∈ V ×ˢ W from ⟨hy, hy' h⟩)

variable [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace SelectionCone

variable {a : X → E} {b : X × E → E}

/-- A two-segment contraction passing through a prescribed
intermediate point depending continuously on the initial point. -/
def via (ha : Continuous a) (hb : Continuous b) : SelectionCone X E where
  apex := a
  move x v t := AffineMap.lineMap (AffineMap.lineMap v (b (x, v)) (min (2 * t) 1))
    (a x) (max (2 * t - 1) 0)
  continuous_apex := ha
  continuous_move := by
    simp only [AffineMap.lineMap_apply_module]
    fun_prop
  start := by
    intro x v
    simp
  finish := by
    intro x v
    norm_num

/-- To check inclusion of the trace of a two-segment cone it
suffices to check its apex and the two segments separately. -/
theorem trace_via_subset (ha : Continuous a) (hb : Continuous b) {K : X → Set E}
    {x : X} {U : Set E} (hap : a x ∈ U)
    (h₁ : ∀ v ∈ K x, segment ℝ v (b (x, v)) ⊆ U)
    (h₂ : ∀ v ∈ K x, segment ℝ (b (x, v)) (a x) ⊆ U) :
    (via ha hb).trace K x ⊆ U := by
  rintro _ (rfl | ⟨⟨v, t⟩, ⟨hv, hl, hh⟩, rfl⟩)
  · exact hap
  · change 0 ≤ t at hl
    change t ≤ 1 at hh
    dsimp only [via]
    rcases le_total (2 * t) 1 with h | h
    · rw [min_eq_left h, max_eq_right (sub_nonpos.mpr h), AffineMap.lineMap_apply_zero]
      exact h₁ v hv (lineMap_mem_segment ℝ _ _ ⟨mul_nonneg (by norm_num) hl, h⟩)
    · rw [min_eq_right h, max_eq_left (sub_nonneg.mpr h), AffineMap.lineMap_apply_one]
      exact h₂ v hv (lineMap_mem_segment ℝ _ _ ⟨sub_nonneg.mpr h, by linarith⟩)

end SelectionCone

variable [CompleteSpace E] [ParacompactSpace X] [T2Space X] {H U : X → Set E}

/-- A closed convex field under an open constraint admits local
contractions if every constrained fiber has a dense convex subset. -/
theorem hasLocalSelectionCones_of_convex_dense (hu : LowerHemicontinuous H)
    (hcv : ∀ x, Convex ℝ (H x)) (hcl : ∀ x, IsClosed (H x)) (ho : HasOpenCGraph U)
    (hd : ∀ x, ∃ D : Set E, D.Nonempty ∧ Convex ℝ D ∧
      D ⊆ H x ∩ U x ∧ H x ∩ U x ⊆ closure D) :
    HasLocalSelectionCones (fun x ↦ H x ∩ U x) := by
  have hne (y : X) : (H y).Nonempty := by
    obtain ⟨_, hn, _, hs, _⟩ := hd y
    exact hn.mono (hs.trans inter_subset_left)
  intro K hku hkc hks x
  obtain ⟨D, hn, hd', hs, hclos⟩ := hd x
  obtain ⟨v, hv⟩ := hn
  obtain ⟨a, ha, ham, he⟩ := exists_selection_through hu hne hcv hcl (hs hv).1
  have hU : IsOpen (U x) := ho.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨δ, hp, hδ⟩ := (hkc x).exists_thickening_subset_open hU
    ((hks x).trans inter_subset_right)
  obtain ⟨b, hb, hbm, hbd, hball⟩ := exists_selection_interpolator hu hne hcv hcl
    ⟨v, hv⟩ hd' (hs.trans inter_subset_left) (hkc x).isClosed ((hks x).trans hclos) hp
  let c := SelectionCone.via ha hb
  have hsU : c.trace K x ⊆ U x := by
    have hav : a x ∈ D := he.symm ▸ hv
    refine SelectionCone.trace_via_subset ha hb (hs hav).2 (fun w hw ↦ ?_) (fun w _ ↦ ?_)
    · exact ((convex_ball w δ).segment_subset (mem_ball_self hp) (hball w hw)).trans
        ((ball_subset_thickening hw δ).trans hδ)
    · exact (hd'.segment_subset (hbd w) hav).trans (hs.trans inter_subset_right)
  refine ⟨c, ?_⟩
  filter_upwards [eventually_subset_of_open_graph (c.upper_trace hku hkc) ho
    (c.isCompact_trace (hkc x)) hsU] with y hy
  exact subset_inter (SelectionCone.trace_via_subset ha hb (ham y)
    (fun w hw ↦ (hcv y).segment_subset (hks y hw).1 (hbm y w))
    (fun w _ ↦ (hcv y).segment_subset (hbm y w) (ham y))) hy

/-- Continuous selection subject to an open constraint provided the
remaining part of each fiber contains a dense nonempty convex set. -/
theorem HasHaverPropertyC.exists_selection_of_convex_dense (hc : HasHaverPropertyC X)
    (hu : LowerHemicontinuous H) (hcv : ∀ x, Convex ℝ (H x))
    (hcl : ∀ x, IsClosed (H x)) (ho : HasOpenCGraph U)
    (hd : ∀ x, ∃ D : Set E, D.Nonempty ∧ Convex ℝ D ∧
      D ⊆ H x ∩ U x ∧ H x ∩ U x ⊆ closure D) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ H x ∩ U x :=
  (hasLocalSelectionCones_of_convex_dense hu hcv hcl ho hd).exists_selection hc

end TopologyByExample.Banach
