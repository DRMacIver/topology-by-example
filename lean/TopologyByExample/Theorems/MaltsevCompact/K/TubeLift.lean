/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Tube
public import TopologyByExample.Theorems.MaltsevCompact.K.FrameRestriction
public import TopologyByExample.Theorems.MaltsevCompact.K.TubeExcision

/-!
# Lifting a class killed on a frame sphere

A class vanishing on the sphere of a frame complement has a Thom class
in the frame directions that extends to the compactified ambient bundle.
We apply excision to the two compact pieces defined by a closed tube and
its closed exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Frame

variable {χ : G →* Circle} {j n : ℕ} (F : Frame X χ j n)

theorem lift_tube [Finite G] {b : K₀ X} (h : pull F.proj b = 0) :
    ∃ a, F.Restricts 1 a b := by
  obtain ⟨q,hq⟩ := Thom.exists_class 1 b j
  have he : pull ((F.projection.comp F.spherePiece.incl).across (cap 1 (Vec j))) q = 0 := by
    have e := hq.pull_base F.proj
    rw [h] at e
    exact e.unique (Thom.of_zero _ _)
  obtain ⟨c,hc⟩ := Cover.tube_excision (U := cap 1 (Vec j)) (o := ∞) (fun _ ↦ rfl)
    F.projection F.spherePiece.incl Subtype.val_injective F.sectionZero rfl F.tube_cover
    F.tube_fibres F.tube_rim hq.at_infinity he
  rw [F.tube_zero] at hc
  have hz : pull (infinity X χ (Vec n)) c = 0 := by
    rw [← F.incl_infinity (mul_one χ).symm, pull_comp, hc]
    exact hq.at_infinity
  obtain ⟨a,ha⟩ := Thom.range hz
  exact ⟨a, Restricts.of_eq (mul_one χ).symm ha (hc.symm ▸ hq)⟩

end Frame

end TopologyByExample.MaltsevCompact.K
