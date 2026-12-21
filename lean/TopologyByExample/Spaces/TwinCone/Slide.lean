/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Radial
import Mathlib.Topology.Piecewise

/-!
# Moving points onto the central segments

Keep the central segment fixed and move all other points to the tip.
This works continuously after precomposition with a map from a locally
connected second-countable space. Only the tip can lie on the frontier
of the region on which the two formulas meet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.TwinCone

/-- Multiply the radius by a parameter. -/
def shrink (s : I) (y : Arm) : Arm :=
  ⟨(s * radius y, fun f ↦ (s : ℝ) * y.val.2 f), by
    obtain ⟨⟨x, t⟩, rfl⟩ := onto_q y
    refine ⟨(x, s * t), Prod.ext rfl (funext fun f ↦ ?_)⟩
    exact mul_assoc (s : ℝ) (t : ℝ) (f x)⟩

private theorem continuous_shrink : Continuous (fun p : I × Arm ↦ shrink p.1 p.2) := by
  refine Continuous.subtype_mk ((continuous_fst.mul
    (continuous_radius.comp continuous_snd)).prodMk (continuous_pi fun f ↦ ?_)) _
  exact (continuous_subtypeVal.comp continuous_fst).mul
    ((continuous_apply f).comp (continuous_subtypeVal.comp continuous_snd).snd)

private theorem shrink_q (s : I) (x : Disk) (t : I) : shrink s (q (x, t)) = q (x, s * t) :=
  Subtype.ext (Prod.ext rfl (funext fun f ↦ (mul_assoc (s : ℝ) (t : ℝ) (f x)).symm))

open Classical in
/-- Move off-axis points to the tip, fixing the whole central segment. -/
def slide (t : I) (y : Arm) : Arm :=
  if y ∈ range axis then y else shrink (σ t) y

/-- The base centre is fixed throughout this motion. -/
theorem slide_foot (t : I) : slide t foot = foot := by simp only [slide, ite_eq_left foot_axis]

/-- The motion begins at the original point. -/
theorem slide_start (y : Arm) : slide 0 y = y := by
  obtain ⟨⟨x, t⟩, rfl⟩ := onto_q y
  simp [slide, shrink_q]

/-- At the end every point lies on the central segment. -/
theorem slide_end (y : Arm) : slide 1 y ∈ range axis := by
  obtain ⟨⟨x, t⟩, rfl⟩ := onto_q y
  unfold slide
  split
  · assumption
  · simpa only [unitInterval.symm_one, shrink_q, zero_mul, q_zero] using tip_axis

variable {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z] [LocallyConnectedSpace Z]

private theorem frontier_tip {f : Z → Arm} (hf : Continuous f) {z : Z}
    (hz : z ∈ frontier (f ⁻¹' range axis)) : f z = tip := by
  have h : f z ∈ range axis := by
    exact (show z ∈ f ⁻¹' range axis from (closed_axis.preimage hf).closure_eq ▸ hz.1)
  by_contra he
  obtain ⟨V, hV, hv, hzv, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp (inferInstance :
      LocallyConnectedSpace Z) z _ ((isOpen_ne_fun hf continuous_const).mem_nhds he)
  apply hz.2
  refine mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset (hv.mem_nhds hzv) ?_)
  intro w hw
  have : PreconnectedSpace V := isPreconnected_iff_preconnectedSpace.mp hc.isPreconnected
  exact stays_on_axis (Z := V) (hf.comp continuous_subtypeVal)
    (fun u ↦ hV u.property) (z := ⟨z, hzv⟩) h ⟨w, hw⟩

/-- The formula is continuous on a locally connected second-countable domain. -/
theorem continuous_slide {f : Z → Arm} (hf : Continuous f) {s : Z → I} (hs : Continuous s) :
    Continuous fun z ↦ slide (s z) (f z) := by
  classical
  unfold slide
  apply Continuous.if _ hf (continuous_shrink.comp
    ((unitInterval.continuous_symm.comp hs).prodMk hf))
  intro z hz
  change f z = shrink (σ (s z)) (f z)
  rw [frontier_tip hf hz]
  rw [show tip = q (origin, 0) from rfl, shrink_q, mul_zero]

end TopologyByExample.TwinCone
