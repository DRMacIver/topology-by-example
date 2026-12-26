/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Rescale
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# Radial coordinates in a family of unit balls

The outer endpoint of the segment through a point varies continuously
away from the centre. The same radial coordinates will be used both for
control estimates and for a homeomorphism changing the radius.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

open NormedSpace

/-- Parameters of the radial segments of a family of disks. -/
abbrev Tip (X E : Type*) [NormedAddCommGroup E] := X × ↥(sphere (0 : E) 1)

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Move out along the segment to the tip, with the specified radius. -/
def ray (w : Tip X E) (s : I) : X × Disk E :=
  (w.1, ⟨(s : ℝ) • w.2.val, mem_closedBall_zero_iff.mpr (by
    rw [norm_smul, Real.norm_of_nonneg s.property.1, mem_sphere_zero_iff_norm.mp w.2.property,
      mul_one]
    exact s.property.2)⟩)

omit [TopologicalSpace X] in
theorem norm_ray (w : Tip X E) (s : I) : ‖(ray w s).2.val‖ = s := by
  change ‖(s : ℝ) • w.2.val‖ = _
  rw [norm_smul, Real.norm_of_nonneg s.property.1, mem_sphere_zero_iff_norm.mp w.2.property,
    mul_one]

omit [TopologicalSpace X] in
theorem ray_zero (w : Tip X E) : ray w 0 = (w.1, centre E) :=
  Prod.ext rfl (Subtype.ext (zero_smul ℝ _))

theorem continuous_ray : Continuous (fun q : Tip X E × I ↦ ray q.1 q.2) := by
  unfold ray
  fun_prop

omit [NormedSpace ℝ E] in
/-- The radial coordinate on the product of a space with a disk. -/
def radius (p : X × Disk E) : I := ⟨‖p.2.val‖, norm_mem _⟩

omit [NormedSpace ℝ E] in
theorem continuous_radius : Continuous (radius (X := X) (E := E)) :=
  (continuous_subtypeVal.comp continuous_snd).norm.subtype_mk _

omit [TopologicalSpace X] in
@[simp] theorem radius_ray (w : Tip X E) (s : I) : radius (ray w s) = s :=
  Subtype.ext (norm_ray w s)

variable [Nontrivial E]

open Classical in
/-- The direction at the centre may be chosen arbitrarily. -/
def tip (p : X × Disk E) : Tip X E :=
  (p.1, if h : p.2.val = 0 then (sphere_nonempty.mpr zero_le_one).coe_sort.some
    else ⟨normalize p.2.val, mem_sphere_zero_iff_norm.mpr (norm_normalize h)⟩)

omit [TopologicalSpace X] in
theorem tip_val {p : X × Disk E} (h : p.2.val ≠ 0) :
    (tip p).2.val = normalize p.2.val := by
  simp [tip, h]

omit [TopologicalSpace X] in
theorem ray_tip (p : X × Disk E) : ray (tip p) (radius p) = p := by
  refine Prod.ext rfl (Subtype.ext ?_)
  change ‖p.2.val‖ • (tip p).2.val = p.2.val
  by_cases h : p.2.val = 0
  · simp [h]
  rw [tip_val h, norm_smul_normalize]

omit [TopologicalSpace X] in
theorem tip_ray (w : Tip X E) {s : I} (h : 0 < (s : ℝ)) : tip (ray w s) = w := by
  have hn : (ray w s).2.val ≠ 0 := norm_pos_iff.mp (by rwa [norm_ray])
  refine Prod.ext rfl (Subtype.ext ?_)
  rw [tip_val hn]
  exact (normalize_smul_of_pos h w.2.val).trans
    (normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp w.2.property))

theorem continuousAt_tip {p : X × Disk E} (h : p.2.val ≠ 0) : ContinuousAt tip p := by
  have hc : Continuous (fun q : X × Disk E ↦ q.2.val) :=
    continuous_subtypeVal.comp continuous_snd
  have hh : ContinuousAt (fun q : X × Disk E ↦ normalize q.2.val) p :=
    (hc.norm.continuousAt.inv₀ (norm_ne_zero_iff.mpr h)).smul hc.continuousAt
  have ht : ContinuousAt (fun q : X × Disk E ↦ (tip q).2.val) p :=
    hh.congr (by
      filter_upwards [hc.continuousAt.eventually_ne h] with q hq
      exact (tip_val hq).symm)
  exact continuous_fst.continuousAt.prodMk_nhds (tendsto_subtype_rng.mpr ht)

end TopologyByExample.Banach.Shrinking
