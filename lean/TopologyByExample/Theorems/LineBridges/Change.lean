/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Glue
import Mathlib.Tactic.Group

/-!
# Comparing two extensions on one simply connected piece

The difference between representations with the same crossing
label is a change of coordinates at points outside the root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open CategoryTheory VanKampen AsphericalUnion

namespace TwoSided

variable {X ι G : Type} [TopologicalSpace X] [Group G] (C : TwoSided X ι)

open Labelling

variable {A : FundamentalGroupoid C.root ⥤ SingleObj G}
  {F H : FundamentalGroupoid X ⥤ SingleObj G}

theorem compare (hf : C.Extends A F) (hh : C.Extends A H) (i : ι)
    (hc : label F (C.crossing i) = label H (C.crossing i)) :
    ∃ d : X → G, (∀ x ∈ C.body i ∩ C.root, d x = 1) ∧
      ∀ {x y : X} (p : Path x y), range p ⊆ C.body i →
        label F p = d y * label H p * (d x)⁻¹ := by
  let e : C(C.body i, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have ht := C.anchor_body i false
  obtain ⟨a, ha, ea⟩ := primitive F (C.simple_body i) e ht 1
  obtain ⟨b, hb, eb⟩ := primitive H (C.simple_body i) e ht 1
  have he (c : Bool) : a (C.anchor i c) = b (C.anchor i c) := by
    cases c
    · exact ha.trans hb.symm
    have h := (ea _ (C.crossing_mem i)).symm.trans (hc.trans (eb _ (C.crossing_mem i)))
    simpa only [ha, hb, inv_one, one_mul] using h
  refine ⟨fun x ↦ (a x)⁻¹ * b x, ?_, ?_⟩
  · intro x hx
    rw [C.overlap] at hx
    have hs : ∃ c, x ∈ C.side i c := hx.elim (fun h ↦ ⟨false, h⟩) fun h ↦ ⟨true, h⟩
    obtain ⟨c, hc⟩ := hs
    obtain ⟨p, hp⟩ := (C.simple_side i c).isPathConnected.joinedIn x hc _ (C.anchor_side i c)
    have hi : range p ⊆ C.body i := range_subset_iff.mpr fun t ↦ (C.of_side (hp t)).1
    have hu : range p ⊆ C.root := range_subset_iff.mpr fun t ↦ (C.of_side (hp t)).2
    have hp' : label F p = label H p :=
      (hf (liftPath p hu)).trans (hh (liftPath p hu)).symm
    have h := (ea p hi).symm.trans (hp'.trans (eb p hi))
    rw [he] at h
    exact inv_mul_eq_one.mpr (mul_left_cancel h)
  intro x y p hp
  change label F p = (a y)⁻¹ * b y * label H p * ((a x)⁻¹ * b x)⁻¹
  have ef : label F p = (a y)⁻¹ * a x := ea p hp
  have eh : label H p = (b y)⁻¹ * b x := eb p hp
  rw [ef, eh]
  group

end TwoSided

end TopologyByExample.LineBridges
