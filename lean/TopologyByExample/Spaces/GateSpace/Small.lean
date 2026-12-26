/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Endpoint
public import TopologyByExample.Spaces.GateSpace.Scale
public import TopologyByExample.Theorems.UnstablePointLocal
import Mathlib.Tactic.Linarith

/-!
# Arbitrarily small deformations off the apex

Radially contract both the identity and the endpoint, using the same
cutoff. At the middle time they agree, since either both maps have
been scaled to the apex or the endpoint already fixes the input.
The entire homotopy is supported at radii of at most seven units.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace

open Gate UnstablePoint

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  {π : C(B, Parameters)}

namespace Plan

variable (p : Plan)

/-- The radial factor at time t, equal to one at both endpoints. -/
def factor (r : ℝ) (t : I) : I :=
  ⟨1 - amp t * p.stage 7 r, sub_nonneg.mpr
    ((mul_le_of_le_one_right (amp_bounds t.property).1 (p.stage_mem 7 r).2).trans
      (amp_bounds t.property).2),
    sub_le_self _ (mul_nonneg (amp_bounds t.property).1 (p.stage_mem 7 r).1)⟩

theorem continuous_factor :
    Continuous (fun z : X π × I ↦ p.factor (radius z.1) z.2) :=
  (continuous_const.sub ((continuous_amp.comp (continuous_subtypeVal.comp continuous_snd)).mul
    ((p.continuous_stage 7).comp ((continuous_radius π).comp continuous_fst)))).subtype_mk _

theorem factor_zero (r : ℝ) : p.factor r 0 = 1 := by
  apply Subtype.ext
  simp [factor, amp_zero]

theorem factor_one (r : ℝ) : p.factor r 1 = 1 := by
  apply Subtype.ext
  simp [factor, amp_one]

theorem factor_half {r : ℝ} (hr : r ≤ 6 * p.u) {t : I} (ht : (t : ℝ) = 1 / 2) :
    p.factor r t = 0 := by
  have hs : p.stage 7 r = 1 := p.stage_one (n := 6) (by norm_num; exact hr)
  apply Subtype.ext
  simp only [factor, ht, amp_half, hs, mul_one, sub_self, Icc.coe_zero]

theorem factor_outer {r : ℝ} (hr : 7 * p.u ≤ r) (t : I) : p.factor r t = 1 := by
  have hs : p.stage 7 r = 0 := p.stage_zero (by norm_num; exact hr)
  apply Subtype.ext
  simp [factor, hs]

/-- The homotopy first decreases the radius of the identity, then
increases the radius of the new map. -/
def push (z : X π × I) : X π :=
  if (z.2 : ℝ) ≤ 1 / 2 then scale z.1 (p.factor (radius z.1) z.2)
  else scale (p.endpoint z.1) (p.factor (radius z.1) z.2)

theorem push_zero (x : X π) : p.push (x, 0) = x := by
  simp [push, factor_zero]

theorem push_one (x : X π) : p.push (x, 1) = p.endpoint x := by
  norm_num [push, factor_one]

theorem push_outer {x : X π} (hx : 7 * p.u ≤ radius x) (t : I) : p.push (x, t) = x := by
  have h : 6 * p.u ≤ radius x := by linarith [p.pos]
  simp [push, p.factor_outer hx, p.endpoint_outer h]

theorem push_le {x : X π} (hx : radius x ≤ 7 * p.u) (t : I) :
    radius (p.push (x, t)) ≤ 7 * p.u := by
  unfold push
  split
  · exact (scale_le _ _).trans hx
  · exact (scale_le _ _).trans (p.endpoint_le hx (by linarith [p.pos]))

variable [Nonempty B]

theorem continuous_push : Continuous (p.push (π := π)) := by
  refine Continuous.if_le
    ((continuous_scale π).comp (continuous_fst.prodMk p.continuous_factor))
    ((continuous_scale π).comp ((p.continuous_endpoint.comp continuous_fst).prodMk
      p.continuous_factor)) (continuous_subtypeVal.comp continuous_snd) continuous_const ?_
  rintro ⟨x, t⟩ ht
  change scale x (p.factor (radius x) t) = scale (p.endpoint x) (p.factor (radius x) t)
  rcases le_total (radius x) (6 * p.u) with h | h
  · rw [p.factor_half h ht, scale_zero, scale_zero]
  · rw [p.endpoint_outer h]

end Plan

variable [Nonempty B] (π : C(B, Parameters))

/-- The apex admits deformations supported in each of its neighbourhoods
whose last map omits the apex. -/
theorem supported : SupportedPush (apex π) {1} := by
  intro U hu
  obtain ⟨δ, hd, hδ⟩ := nhds_apex π hu
  obtain ⟨p, hp⟩ := Plan.exists_small hd
  refine ⟨p.push, p.continuous_push, p.push_zero, fun x t ↦ ?_, fun x t ht ↦ ?_⟩
  · rcases le_total (7 * p.u) (radius x) with h | h
    · exact Or.inl (p.push_outer h t)
    · exact Or.inr ⟨hδ x (h.trans_lt hp), hδ _ ((p.push_le h t).trans_lt hp)⟩
  · rw [mem_singleton_iff.mp ht, p.push_one]
    exact p.endpoint_ne x

/-- Arbitrarily small pushes exist for the compatible metric. -/
theorem smallPushes :
    letI := metrizableSpaceMetric (X π)
    SmallPushes (apex π) := by
  let := metrizableSpaceMetric (X π)
  exact smallPushes_iff_supported.mpr (supported π)

end TopologyByExample.GateSpace
