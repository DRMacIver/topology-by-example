/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Apex

/-!
# Continuous coordinates on the radial space

Off the apex we can divide out the radial factor. Away from the trunk
the remaining factor in the parameter coordinates is nonzero as well.
For the unscaled labels we also need positive height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.GateSpace

open Gate

/-- Recover continuity from a continuous multiple whose factor does
not vanish at the point in question. -/
theorem continuousAt_of_mul {Y : Type*} [TopologicalSpace Y] {x : Y} {u f : Y → ℝ}
    (hu : ContinuousAt u x) (hp : 0 < u x)
    (hf : ContinuousAt (fun y ↦ u y * f y) x) : ContinuousAt f x := by
  apply (hf.div hu hp.ne').congr
  filter_upwards [hu.eventually (lt_mem_nhds hp)] with y hy
  exact mul_div_cancel_left₀ _ (ne_of_gt hy)

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] {π : C(B, Parameters)} {x : X π}

theorem continuousAt_height (hx : x ≠ apex π) : ContinuousAt height x := by
  refine continuousAt_of_mul (continuous_radius π).continuousAt ((radius_pos_iff x).mpr hx) ?_
  simp only [radius_height]
  exact continuous_subtypeVal.snd.fst.continuousAt

theorem continuousAt_weight (i : ℕ) (hx : x ≠ apex π) : ContinuousAt (weight i) x := by
  refine continuousAt_of_mul (continuous_radius π).continuousAt ((radius_pos_iff x).mpr hx) ?_
  simp only [radius_weight]
  exact ((continuous_apply i).comp continuous_subtypeVal.snd.snd.snd).continuousAt

theorem continuousAt_base (hx : x ≠ apex π) (hh : height x < 1) : ContinuousAt base x := by
  apply embedding_coordinates.isInducing.continuousAt_iff.mpr
  refine continuousAt_pi.mpr fun j ↦ IsInducing.subtypeVal.continuousAt_iff.mpr ?_
  refine continuousAt_of_mul
    ((continuous_radius π).continuousAt.mul (continuousAt_const.sub (continuousAt_height hx)))
    (mul_pos ((radius_pos_iff x).mpr hx) (sub_pos.mpr hh)) ?_
  change ContinuousAt
    (fun y : X π ↦ radius y * (1 - height y) * (coordinates B (base y) j : ℝ)) x
  simp only [radius_base]
  exact ((continuous_apply j).comp continuous_subtypeVal.snd.snd.fst).continuousAt

theorem continuousAt_label (i : ℕ) (hx : x ≠ apex π) (hh : 0 < height x)
    (hh' : height x < 1) : ContinuousAt (fun y ↦ (raw y).w i) x :=
  continuousAt_of_mul (continuous_amp.continuousAt.comp (continuousAt_height hx))
    (amp_pos.mpr ⟨hh, hh'⟩) (continuousAt_weight i hx)

end TopologyByExample.GateSpace
