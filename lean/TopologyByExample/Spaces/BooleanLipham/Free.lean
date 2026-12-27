/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Fresh
public import TopologyByExample.Spaces.BooleanLipham.Translate

/-!
# Unrestricted choices outside the essential coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X]
  {f : X → ℝ} {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable (w : Wall f)
include w

theorem Wall.ne_open [IsTopologicalAddGroup X] (t : X) (U : Set X)
    (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ z ∈ U, z ≠ t := by
  obtain ⟨p, hp⟩ := w.hit
  obtain ⟨b, z, hz, hb⟩ := w.off_shift (t + p) hu hn
  refine ⟨z, hz, ?_⟩
  rintro rfl
  cases b <;> simp [Sign, ← add_assoc, w.twice, hp] at hb

theorem Wall.fresh_free [IsTopologicalAddGroup X] [PolishSpace X]
    (hm : meagreCoveringNumber = 𝔠)
    (hH : #H < 𝔠) (hB : #B < 𝔠) (i : Coordinate) (U : Set X)
    (hu : IsOpen U) (hn : U.Nonempty) : ∃ x ∈ U, Fresh f H B i x := by
  have : Nonempty U := hn.to_subtype
  have : PolishSpace U := hu.polishSpace
  obtain ⟨p, hp⟩ := fresh_family hm w.cont hH hB (fun _ : Unit ↦ i)
    (fun _ ↦ (Subtype.val : U → X)) (fun _ ↦ continuous_subtypeVal)
    (by
      intro _ y _ V hv hV
      obtain ⟨b, _, ⟨x, hx, rfl⟩, he⟩ := w.off_shift (y i)
        (hu.isOpenMap_subtypeVal _ hv) (hV.image Subtype.val)
      refine ⟨x, hx, ?_⟩
      cases b
      · exact (show f (x.val + y i) < 0 from he).ne
      · exact (show 0 < f (x.val + y i) from he).ne')
    (by
      intro _ t V hv hV
      obtain ⟨_, ⟨x, hx, rfl⟩, he⟩ := w.ne_open t _
        (hu.isOpenMap_subtypeVal _ hv) (hV.image Subtype.val)
      exact ⟨x, hx, he⟩)
  exact ⟨_, p.property, hp ()⟩

end TopologyByExample.BooleanLipham
