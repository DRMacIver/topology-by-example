/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Fibre
public import TopologyByExample.Spaces.GateSpace.Transition
public import TopologyByExample.Theorems.TwoBranches
import Mathlib.Tactic.Linarith

/-!
# Curves through the points of the gate space

Every point except the free end of the trunk supports two branches.
Away from the trunk and apex use a line in the fibre. At the apex
pair the trunk with a lower radius. In the interior of the trunk
use the two directions along the trunk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid


private def vary (x : Raw projection) (b : B) (h : projection b = projection x.b) :
    Raw projection where
  r := x.r
  h := x.h
  b := b
  w := x.w
  rad := x.rad
  ht := x.ht
  wt := x.wt
  bound ht := h.symm ▸ x.bound ht
  full := x.full
  large hp ht i hi := by rw [h]; exact x.large hp ht i hi
  pair hp ht i j hij hi hj := by rw [h]; exact x.pair hp ht i j hij hi hj

private theorem vary_self (x : Raw projection) : vary x x.b rfl = x := rfl

private theorem branches_off_trunk (x : Model) (hr : 0 < radius x) (hh : height x < 1) :
    TwoBranches x := by
  obtain ⟨f, hf, hi, hp⟩ := exists_line (raw x).b
  let m (t : ℝ) := vary (raw x) (f t) (hp t)
  let g (t : ℝ) := place (m t)
  have hc : Continuous g := continuous_iff_continuousAt.mpr fun _ ↦
    continuousAt_place (f := m) continuousAt_const (fun _ ↦ continuousAt_const)
      (fun _ _ ↦ f.continuous.continuousAt) (fun _ _ _ _ ↦ continuousAt_const)
  have hb (t : ℝ) : GateSpace.base (g t) = f t := base_place (m t) hr hh
  have hj : Function.Injective g := by
    intro s t he
    apply hi
    rw [← hb, ← hb, he]
  have hg : g 0 = x := by
    have h : m 0 = raw x := by
      unfold m
      generalize hp 0 = h
      revert h
      rw [hf]
      exact fun _ ↦ vary_self _
    rw [show g 0 = place (m 0) from rfl, h, place_raw]
  exact hg ▸ TwoBranches.of_line hc hj

private def spine : C(I, Model) :=
  ⟨fun t ↦ trunk projection t t.property, continuous_iff_continuousAt.mpr fun _ ↦
    continuousAt_place (f := fun t : I ↦ trunkRaw projection (Classical.arbitrary B)
        t t.property) continuous_subtypeVal.continuousAt (fun _ ↦ continuousAt_const)
      (fun _ _ ↦ continuousAt_const) (fun _ _ _ _ ↦ continuousAt_const)⟩

private theorem spine_radius (t : I) : radius (spine t) = t :=
  radius_place _

private def lowerRadius (t : I) : Raw projection :=
  { tipRaw projection (sectionMap 0) with
    r := t
    rad := t.property
    bound := fun _ ↦ by simpa [tipRaw] using t.property.2
    large := fun h ↦ (lt_irrefl _ h).elim }

/-- The trunk and a lower radius meet only at the apex. -/
theorem apex_branches : TwoBranches (apex projection) := by
  let f : C(I, Model) :=
    ⟨fun t ↦ place (lowerRadius t), continuous_iff_continuousAt.mpr fun _ ↦
      continuousAt_place (f := lowerRadius) continuous_subtypeVal.continuousAt
        (fun _ ↦ continuousAt_const) (fun _ _ ↦ continuousAt_const)
        (fun _ _ _ _ ↦ continuousAt_const)⟩
  have hf (t : I) : radius (f t) = t := radius_place _
  refine ⟨spine, f, rfl, (radius_eq_zero_iff _).mp (hf _), fun s t he ↦ ?_⟩
  have hs := congrArg (fun z : Model ↦ z.val.2.1) he
  change (s : ℝ) * 1 = t * (0 : ℝ) at hs
  rw [mul_one, mul_zero] at hs
  have hst : (t : ℝ) = s := (hf t).symm.trans (he ▸ spine_radius s)
  exact ⟨Subtype.ext hs, Subtype.ext (hst.trans hs)⟩

private theorem interior_spine (r : I) (h₀ : (0 : ℝ) < r) (h₁ : (r : ℝ) < 1) :
    TwoBranches (spine r) := by
  let f (a : I) : C(I, Model) := spine.comp ⟨_, Icc.continuous_convexComb r a⟩
  have hf (a : I) : f a 0 = spine r := congrArg spine (Icc.convexComb_zero r a)
  refine ⟨f 0, f 1, hf _, hf _, fun s t he ↦ ?_⟩
  have hr := congrArg radius he
  change radius (spine (Icc.convexComb r 0 s)) = radius (spine (Icc.convexComb r 1 t)) at hr
  rw [spine_radius, spine_radius, Icc.coe_convexComb, Icc.coe_convexComb,
    Set.Icc.coe_zero, Set.Icc.coe_one] at hr
  have hs : 0 ≤ (s : ℝ) * r := mul_nonneg s.property.1 h₀.le
  have ht : 0 ≤ (t : ℝ) * (1 - r) := mul_nonneg t.property.1 (sub_nonneg.mpr h₁.le)
  have h : (s : ℝ) * r + (t : ℝ) * (1 - r) = 0 := by linarith
  obtain ⟨hs', ht'⟩ := (add_eq_zero_iff_of_nonneg hs ht).mp h
  exact ⟨Subtype.ext ((mul_eq_zero.mp hs').resolve_right h₀.ne'),
    Subtype.ext ((mul_eq_zero.mp ht').resolve_right (sub_pos.mpr h₁).ne')⟩

/-- The outer end of the trunk. -/
@[expose] def outer : Model := trunk projection 1 (right_mem_Icc.mpr zero_le_one)

@[simp] theorem outer_radius : radius outer = 1 := radius_place _

theorem outer_ne_apex : outer ≠ apex projection :=
  (radius_pos_iff outer).mp (outer_radius.symm ▸ zero_lt_one)

/-- All other points have two branches. -/
theorem branches_of_ne_outer {x : Model} (h : x ≠ outer) : TwoBranches x := by
  rcases eq_or_ne x (apex projection) with rfl | ha
  · exact apex_branches
  have hr := (radius_pos_iff x).mpr ha
  rcases (height_mem x).2.lt_or_eq with hh | hh
  · exact branches_off_trunk x hr hh
  let a : I := ⟨radius x, radius_mem x⟩
  have he : x = spine a := (place_raw x).symm.trans (place_trunk (raw x) hh)
  have hl : radius x < 1 := (radius_mem x).2.lt_of_ne fun hu ↦
    h (he.trans (congrArg spine (show a = 1 from Subtype.ext hu)))
  rw [he]
  exact interior_spine a hr hl

end TopologyByExample.Gate
