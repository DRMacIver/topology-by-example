/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Consequences
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.ArtinianAlgebraFixed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A product of rays in every neighbourhood

Read all but the first coordinate of the parameter on the lower level
of a small fixed radius. A cutoff makes this operation continuous at
the trunk and apex. Translation on the product gives fixed-point-free
maps on all neighbourhoods, including their punctured versions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid


private def depth (x : Model) : ℝ := radius x - x.val.2.1

private theorem continuous_depth : Continuous depth :=
  (continuous_radius projection).sub continuous_subtypeVal.snd.fst

private theorem depth_pos {x : Model} (hx : 0 < depth x) :
    x ≠ apex projection ∧ height x < 1 := by
  rw [depth, ← radius_height] at hx
  have h := sub_pos.mp hx
  have hr := lt_of_le_of_lt (mul_nonneg (radius_mem x).1 (height_mem x).1) h
  exact ⟨(radius_pos_iff x).mp hr, (mul_lt_mul_iff_right₀ hr).mp (by simpa using h)⟩

private def read (a : I) (ha : 0 < (a : ℝ)) : C(Model, Parameters) where
  toFun x n := (2 * depth x / a - 1).toNNReal * projection (GateSpace.base x) (n + 1)
  continuous_toFun := by
    refine continuous_pi fun n ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases h : 0 < depth x
    · obtain ⟨hx, hh⟩ := depth_pos h
      exact (continuous_real_toNNReal.comp
        (((continuous_const.mul continuous_depth).div_const _).sub continuous_const)
        ).continuousAt.mul ((continuous_apply (n + 1)).continuousAt.comp
          (projection.continuous.continuousAt.comp (continuousAt_base hx hh)))
    · refine (continuousAt_const (y := (0 : ℝ≥0))).congr_of_eventuallyEq ?_
      filter_upwards [continuous_depth.continuousAt.eventually
        (gt_mem_nhds (show depth x < (a : ℝ) / 2 by linarith))] with y hy
      have hh : 2 * depth y / a - 1 ≤ 0 := by
        rw [sub_nonpos, div_le_iff₀ ha]
        linarith
      simp only [Real.toNNReal_of_nonpos hh, zero_mul]

private def prepend : C(Parameters, Parameters) where
  toFun p
    | 0 => 0
    | n + 1 => p n
  continuous_toFun := continuous_pi fun
    | 0 => continuous_const
    | n + 1 => continuous_apply n

private def level (a : I) (p : Parameters) : Raw projection :=
  { tipRaw projection (sectionMap (prepend p)) with
    r := a
    rad := a.property
    bound := fun _ ↦ by simpa [tipRaw, prepend] using a.property.2
    large := fun h ↦ (lt_irrefl _ h).elim }

private def write (a : I) : C(Parameters, Model) :=
  ⟨fun p ↦ place (level a p), continuous_iff_continuousAt.mpr fun _ ↦
    continuousAt_place (f := level a) continuousAt_const (fun _ ↦ continuousAt_const)
      (fun _ _ ↦ (sectionMap.continuous.comp prepend.continuous).continuousAt)
      (fun _ _ _ _ ↦ continuousAt_const)⟩

private theorem radius_write (a : I) (p : Parameters) : radius (write a p) = a :=
  radius_place _

private theorem read_write (a : I) (ha : 0 < (a : ℝ)) (p : Parameters) :
    read a ha (write a p) = p := by
  have hb : GateSpace.base (write a p) = sectionMap (prepend p) :=
    base_place (level a p) ha zero_lt_one
  have hh : height (write a p) = 0 := height_place (level a p) ha
  have hd : depth (write a p) = a := by
    rw [depth, ← radius_height, hh, mul_zero, sub_zero, radius_write]
  funext n
  change (2 * depth (write a p) / a - 1).toNNReal *
    projection (GateSpace.base (write a p)) (n + 1) = p n
  rw [hd, mul_div_cancel_right₀ _ ha.ne', hb, projection_sectionMap,
    show (2 : ℝ) - 1 = 1 by norm_num, Real.toNNReal_one, one_mul]
  rfl

/-- A neighbourhood, punctured or unpunctured, has the whole product of rays as a retract. -/
theorem rays_retract {U : Set Model} (hu : insert (apex projection) U ∈ 𝓝 (apex projection)) :
    ∃ r : C(U, Parameters), ∃ i : C(Parameters, U), ∀ p, r (i p) = p := by
  obtain ⟨δ, hd, hδ⟩ := nhds_apex projection hu
  let a : I := ⟨min 1 (δ / 2), le_min zero_le_one (by positivity), min_le_left ..⟩
  have ha : 0 < (a : ℝ) := lt_min zero_lt_one (by positivity)
  have hd' : (a : ℝ) < δ := (min_le_right ..).trans_lt (half_lt_self hd)
  have h (p : Parameters) : write a p ∈ U := by
    have hp := radius_write a p
    exact (mem_insert_iff.mp (hδ _ (hp.trans_lt hd'))).resolve_left
      ((radius_pos_iff _).mp (hp.symm ▸ ha))
  exact ⟨(read a ha).comp ⟨Subtype.val, continuous_subtypeVal⟩,
    ⟨fun p ↦ ⟨write a p, h p⟩, (write a).continuous.subtype_mk h⟩, read_write a ha⟩

private theorem rays_not_fixed : ¬FixedPointProperty Parameters := by
  intro h
  obtain ⟨p, hp⟩ := h.out (fun p ↦ p + 1) (continuous_id.add continuous_const)
  exact (lt_add_one (p 0)).ne' (congrFun hp 0)

/-- Even after puncturing, every neighbourhood admits a fixed-point-free self-map. -/
theorem nhds_not_fixed {U : Set Model} (hu : insert (apex projection) U ∈ 𝓝 (apex projection)) :
    ¬FixedPointProperty U := by
  obtain ⟨r, i, hi⟩ := rays_retract hu
  exact fun _ ↦ rays_not_fixed (FixedPointProperty.of_retraction r i hi)

/-- The gate space admits a fixed-point-free continuous map. -/
theorem model_not_fixed : ¬FixedPointProperty Model :=
  fun _ ↦ rays_not_fixed (FixedPointProperty.of_retraction (read 1 zero_lt_one)
    (write 1) (read_write 1 zero_lt_one))

/-- The punctured gate space admits a fixed-point-free continuous map. -/
theorem puncture_not_fixed : ¬FixedPointProperty Puncture := by
  apply nhds_not_fixed (U := {apex projection}ᶜ)
  rw [show insert (apex projection) {apex projection}ᶜ = (univ : Set Model) by
    ext; simp; tauto]
  exact univ_mem

end TopologyByExample.Gate
