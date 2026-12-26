/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.Semicontinuity.Hemicontinuity

/-!
# Upper semicontinuity in the Hausdorff sense

Upper semicontinuity for uniform thickenings is preserved by restricting
a convex-valued map to an open ball about a continuous map whenever the
restricted fibre is nonempty. A small move towards a fixed point inside
the ball corrects all the small violations of its radius.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X]

section Metric

variable [MetricSpace E] {F : X → Set E} {x : X}

/-- The upper half of Hausdorff continuity at a point, expressed using
metric thickenings. -/
def HausdorffUpperAt (F : X → Set E) (x : X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ z in 𝓝 x, F z ⊆ thickening ε (F x)

/-- Upper hemicontinuity implies its metric version. -/
theorem hausdorffUpperAt_of_upperHemicontinuousAt (h : UpperHemicontinuousAt F x) :
    HausdorffUpperAt F x :=
  fun _ hε ↦ h.forall_isOpen _ isOpen_thickening (self_subset_thickening hε _)

/-- Passing to a larger radius captures closure of unions of lower inverses
of balls. The set of allowed centers may be arbitrary. -/
theorem HausdorffUpperAt.mem_larger_hits (h : HausdorffUpperAt F x)
    {r s : ℝ} (hrs : r < s) (J : Set E)
    (hx : x ∈ closure (⋃ i ∈ J, {z | (F z ∩ ball i r).Nonempty})) :
    x ∈ ⋃ i ∈ J, {z | (F z ∩ ball i s).Nonempty} := by
  obtain ⟨z, hz, ht⟩ := mem_closure_iff_nhds.mp hx _ (h _ (sub_pos.mpr hrs))
  obtain ⟨i, hi, y, hy, hd⟩ := mem_iUnion₂.mp ht
  obtain ⟨v, hv, hd'⟩ := mem_thickening_iff.mp (hz hy)
  refine mem_iUnion₂.mpr ⟨i, hi, v, hv, mem_ball.mpr ?_⟩
  rw [dist_comm] at hd'
  exact (dist_triangle _ y _).trans_lt
    ((add_lt_add hd' (mem_ball.mp hd)).trans_eq (sub_add_cancel _ _))

end Metric

variable [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A uniform correction into a convex set intersected with a ball,
using a point in that intersection as the center of the correction. -/
theorem exists_ball_correction {A : Set E} (hA : Convex ℝ A)
    {c : E} {r : ℝ} (hne : (A ∩ ball c r).Nonempty) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ w : E, w ∈ thickening δ A → dist w c < r + δ →
      w ∈ thickening ε (A ∩ ball c r) := by
  obtain ⟨y, hy, hyc⟩ := hne
  have hy' := mem_ball.mp hyc
  have hr : 0 < r := dist_nonneg.trans_lt hy'
  let a := min 1 (ε / (4 * r))
  have ha : 0 < a := by unfold a; positivity
  have ha' : 0 ≤ 1 - a := sub_nonneg.mpr (min_le_left _ _)
  have har : a * (4 * r) ≤ ε :=
    (le_div_iff₀ (by positivity)).mp (min_le_right _ _)
  let δ := min (ε / 4) (a * (r - dist y c) / 4)
  have hδ : 0 < δ := lt_min (by positivity) (by have := sub_pos.mpr hy'; positivity)
  have hδε : δ ≤ ε / 4 := min_le_left _ _
  have hδa : δ ≤ a * (r - dist y c) / 4 := min_le_right _ _
  refine ⟨δ, hδ, fun w hw hwc ↦ ?_⟩
  obtain ⟨v, hv, hd⟩ := mem_thickening_iff.mp hw
  have hvc : dist v c ≤ r + 2 * δ := by
    rw [dist_comm] at hd
    linarith only [dist_triangle v w c, hd, hwc]
  have hyw : dist y w ≤ 2 * r + δ := by
    rw [dist_comm] at hwc
    linarith only [dist_triangle y c w, hy', hwc]
  have hsum : 1 - a + a = 1 := sub_add_cancel _ _
  let u := (1 - a) • v + a • y
  have hu (z : E) : dist u z ≤ (1 - a) * dist v z + a * dist y z :=
    (convexOn_univ_dist z).2 (mem_univ v) (mem_univ y) ha' ha.le hsum
  refine mem_thickening_iff.mpr ⟨u, ⟨hA hv hy ha' ha.le hsum, mem_ball.mpr ?_⟩, ?_⟩
  · have hmul := mul_le_mul_of_nonneg_left hvc ha'
    linarith only [hu c, hmul, hδa, hδ, mul_pos ha hδ]
  · rw [dist_comm]
    have hmul := mul_le_mul_of_nonneg_left (dist_comm w v ▸ hd.le : dist v w ≤ δ) ha'
    linarith only [hu w, hmul, mul_le_mul_of_nonneg_left hyw ha.le, har, hδε, hε]

/-- Intersecting a convex field with an open ball about a continuous
map preserves metric upper semicontinuity at points of intersection. -/
theorem HausdorffUpperAt.inter_ball {F : X → Set E} {x : X} (h : HausdorffUpperAt F x)
    (hcv : Convex ℝ (F x)) {g : X → E} (hg : ContinuousAt g x) {r : ℝ}
    (hne : (F x ∩ ball (g x) r).Nonempty) :
    HausdorffUpperAt (fun z ↦ F z ∩ ball (g z) r) x := by
  intro ε hε
  obtain ⟨δ, hδ, hcor⟩ := exists_ball_correction hcv hne hε
  filter_upwards [h δ hδ, hg (ball_mem_nhds (g x) hδ)] with z hz hgz w hw
  exact hcor w (hz hw.1)
    ((dist_triangle _ (g z) _).trans_lt (add_lt_add (mem_ball.mp hw.2) (mem_ball.mp hgz)))

end TopologyByExample.Banach
