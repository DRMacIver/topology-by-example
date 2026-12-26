/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Branches
public import TopologyByExample.Spaces.GateSpace.Consequences
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A common fixed point of all the homeomorphisms

At the free end of the trunk, the radius is an injective coordinate
with a local maximum. Thus this end is the unique point without two
branches, both before and after puncturing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid


private theorem high {x : Model} (h : 1 / 2 < x.val.2.1) : height x = 1 := by
  rw [← radius_height] at h
  have hr := (radius_mem x).1
  have hh : 0 < height x := pos_of_mul_pos_right ((by norm_num : (0 : ℝ) < 1 / 2).trans h) hr
  refine (height_mem x).2.eq_or_lt.resolve_right fun hl ↦ ?_
  obtain ⟨i, hi⟩ := (raw x).full hh hl
  obtain ⟨ha, hb⟩ := (raw x).large hh hl i (hi.symm ▸ zero_lt_one)
  have h₁ : 1 ≤ (i : ℝ) := by
    have hp : 0 < (i : ℝ) := (projection (raw x).b 0).coe_nonneg.trans_lt ha
    exact_mod_cast (show 1 ≤ i by exact_mod_cast hp)
  have h₂ : 2 ≤ 1 + (i : ℝ) + (projection (raw x).b i : ℝ) := by
    linarith [(projection (raw x).b i).coe_nonneg]
  have h₃ : radius x ≤ 1 / 2 := hb.trans (one_div_le_one_div_of_le (by norm_num) h₂)
  exact (mul_le_of_le_one_right hr (height_mem x).2).trans h₃ |>.not_gt h

private theorem eq_trunk (x : Model) (h : height x = 1) :
    x = trunk projection (radius x) (radius_mem x) :=
  (place_raw x).symm.trans (place_trunk (raw x) h)

/-- The free end of the trunk supports no pair of branches. -/
theorem outer_no_branches : ¬TwoBranches outer := by
  have ho : IsOpen {x : Model | 1 / 2 < x.val.2.1} :=
    isOpen_lt continuous_const continuous_subtypeVal.snd.fst
  have hu := ho.mem_nhds (show outer ∈ _ from show (1 : ℝ) / 2 < 1 * 1 by norm_num)
  apply TwoBranches.impossible (continuous_radius projection).neg hu
  · intro x hx y hy he
    have hr : radius x = radius y := neg_injective he
    exact (eq_trunk x (high hx)).trans
      ((by simp only [hr] : trunk projection (radius x) (radius_mem x) =
        trunk projection (radius y) (radius_mem y)).trans (eq_trunk y (high hy)).symm)
  intro y _
  exact neg_le_neg ((radius_mem y).2.trans_eq outer_radius.symm)

/-- A locally injective continuous surjection fixes the free end and has no
other preimage there. -/
theorem fixed_of_local {f : Model → Model} (hc : Continuous f) (hi : IsLocallyInjective f)
    (hs : Function.Surjective f) : f outer = outer ∧ ∀ y, f y = outer → y = outer :=
  TwoBranches.fixed_of_unique outer_no_branches (fun _ ↦ branches_of_ne_outer) hc hi hs

/-- The same singleton fibre persists after puncturing. -/
theorem puncture_fixed_of_local {f : Puncture → Puncture} (hc : Continuous f)
    (hi : IsLocallyInjective f) (hs : Function.Surjective f) :
    let z : Puncture := ⟨outer, outer_ne_apex⟩
    f z = z ∧ ∀ y, f y = z → y = z := by
  refine TwoBranches.fixed_of_unique ?_ ?_ hc hi hs
  · exact fun h ↦ outer_no_branches (h.map continuous_subtypeVal Subtype.val_injective)
  intro y hy
  have hb : TwoBranches y.val := branches_of_ne_outer (fun he ↦ hy (Subtype.ext he))
  exact hb.restrict (isClosed_singleton.isOpen_compl.mem_nhds y.property)

/-- Every homeomorphism fixes the free end. -/
theorem fixes_outer (e : Model ≃ₜ Model) : e outer = outer :=
  (fixed_of_local e.continuous e.injective.IsLocallyInjective e.surjective).1

/-- Every homeomorphism fixes the free end even after removing the apex. -/
theorem puncture_fixes_outer (e : Puncture ≃ₜ Puncture) :
    e ⟨outer, outer_ne_apex⟩ = ⟨outer, outer_ne_apex⟩ :=
  (puncture_fixed_of_local e.continuous e.injective.IsLocallyInjective e.surjective).1

/-- The gate space has the homeomorphism fixed-point property. -/
theorem model_homeomorphismFixedPoint : HomeomorphismFixedPointProperty Model :=
  ⟨fun e ↦ ⟨outer, fixes_outer e⟩⟩

/-- The punctured gate space has the homeomorphism fixed-point property. -/
theorem puncture_homeomorphismFixedPoint : HomeomorphismFixedPointProperty Puncture :=
  ⟨fun e ↦ ⟨_, puncture_fixes_outer e⟩⟩

end TopologyByExample.Gate
