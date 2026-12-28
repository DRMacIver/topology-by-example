/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTipMaps
public import TopologyByExample.Operators.TwoOpenPoints
import all TopologyByExample.Operators.TwoOpenLoops
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Essential loops above the closed tip

The endpoint and all the ordinary ordinals form two distinct lower
colours. The colouring is continuous after precomposition by any
continuous map with second countable domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalTip

open TwoOpenPoints Pseudocircle

private def colour : TwoOpenPoints Space → Pseudocircle
  | old .tip => a₀
  | old (.ord _) => a₁
  | tip false => b₀
  | tip true => b₁

private theorem test {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z]
    {f : Z → TwoOpenPoints Space} (hf : Continuous f) : Continuous (colour ∘ f) := by
  let A := f ⁻¹' {old Space.tip}
  let B := f ⁻¹' (old '' range Space.ord)
  have ha : IsClosed A := by
    have h := isClosedEmbedding_old.isClosedMap _ tip_closed
    rw [image_singleton] at h
    exact h.preimage hf
  have hb : IsClosed B := closed_preimage isClosedEmbedding_old hf
  apply continuous_def.mpr
  intro U hu
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  change colour (f z) ∈ U at hz
  have up := Pseudocircle.isOpen_iff.mp hu
  cases h : f z with
  | tip b =>
    filter_upwards [((isOpen_tip b).preimage hf).mem_nhds h] with w hw
    change colour (f w) ∈ U
    exact (show f z = f w from h.trans (Eq.symm hw)) ▸ hz
  | old a =>
    rw [h] at hz
    cases a with
    | tip =>
      have hzB : z ∉ B := by
        rintro ⟨_, ⟨r, rfl⟩, he⟩
        cases he.trans h
      filter_upwards [hb.isOpen_compl.mem_nhds hzB] with w hw
      change colour (f w) ∈ U
      cases he : f w with
      | tip b =>
        cases b <;> exact up (by simp only [colour]; decide) hz
      | old b =>
        cases b with
        | tip => exact hz
        | ord t => exact (hw ⟨_, mem_range_self t, he.symm⟩).elim
    | ord r =>
      have hzA : z ∉ A := fun he ↦ by cases h.symm.trans he
      filter_upwards [ha.isOpen_compl.mem_nhds hzA] with w hw
      change colour (f w) ∈ U
      cases he : f w with
      | tip b =>
        cases b <;> exact up (by simp only [colour]; decide) hz
      | old b =>
        cases b with
        | tip => exact (hw he).elim
        | ord t => exact hz

private theorem retract (r : Ray) (z : Pseudocircle) :
    colour (corners Space.tip (.ord r) z) = z := by
  cases z <;> rfl

/-- The old copy of the closed tip has arbitrarily small essential loops. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple (TwoOpenPoints Space) := by
  intro h
  obtain ⟨U, hu, hc⟩ := h (old Space.tip)
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨r, hr⟩ := ho.1.2 hx
  obtain ⟨p, hp⟩ := TwoOpenPoints.exists_loop
  have hi (z : Pseudocircle) : corners Space.tip (.ord r) z ∈ U := by
    apply hv
    cases z with
    | a₀ => exact hx
    | a₁ => exact hr
    | b₀ => exact ho.2 _ hx false
    | b₁ => exact ho.2 _ hx true
  obtain ⟨H⟩ := hc (p.map (corners Space.tip (.ord r)).continuous) (fun t ↦ hi (p t))
  exact hp ⟨{
    toFun := colour ∘ H
    continuous_toFun := test H.continuous
    map_zero_left := fun t ↦ (congrArg colour (H.apply_zero t)).trans (retract r _)
    map_one_left := fun t ↦ congrArg colour (H.apply_one t)
    prop' := fun t u hu ↦ (congrArg colour (H.prop' t u hu)).trans (retract r _)
  }⟩

end TopologyByExample.OrdinalTip
