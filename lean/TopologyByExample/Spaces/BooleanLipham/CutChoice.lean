/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Other

/-!
# Meeting a missed cut

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable [IsTopologicalAddGroup X] {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}
  {C : Cut Coordinate X} {i : Coordinate}

variable [PolishSpace X] [LocallyConnectedSpace X] [ConnectedSpace X]

/-- A new point in the complement of both sides, satisfying all avoidance
conditions in the coordinates on which the cut depends. -/
theorem cut_choice (w : Wall f) (hm : meagreCoveringNumber = 𝔠)
    (hH : #H < 𝔠) (hB : #B < 𝔠) (hd : DenseRange d) (h : ∀ n, d n ∈ H)
    (hw : WallDense f d m) (hs : ∀ x ∈ H, x ∈ C.left ∨ x ∈ C.right) :
    ∃ x : Coordinate → X, x ∉ C.left ∪ C.right ∧ ∀ j ∈ C.essential, Fresh f H B j (x j) := by
  have he := C.essential_countable hd
  have : Countable C.essential := he.to_subtype
  obtain ⟨i, hi, hmin⟩ := C.minimal m
  have : Countable (rest C i) := (he.mono sdiff_subset).to_subtype
  have hl := west_open C i
  have hr := east_open C i
  have ha : Dense (H : Set (Coordinate → X)) := Dense.mono (range_subset_iff.mpr h) hd
  have hg := dense_good hl hr (dense_sides C i ha hs)
  let K := closure (seam (west C i) (east C i))
  have : Nonempty K := (has_seam C i hi hg).closure.to_subtype
  have : PolishSpace K := isClosed_closure.polishSpace
  let z (j : C.essential) (p : K) := fill i (rest C i) p.val j.val
  have hz (j) : Continuous (z j) :=
    (continuous_apply j.val).comp ((cont_fill _ _).comp continuous_subtypeVal)
  obtain ⟨p,hp⟩ := fresh_family hm w.cont hH hB Subtype.val z hz
    (by
      intro j y hy U hu hu'
      by_cases hji : j.val = i
      · simp only [z, hji, fill_i]
        exact first_off w _ hl hr hg (meets_old w h hw hs hmin hy) hu hu'
      · exact other ⟨j.property, hji⟩ hg hu hu' _
          (isOpen_ne_fun (w.cont.comp (continuous_id.add continuous_const)) continuous_const)
          (dense_off w (y j.val)))
    (by
      intro j t U hu hu'
      by_cases hji : j.val = i
      · simp only [z, hji, fill_i]
        exact first_ne w t hl hr hu hu'
      · exact other ⟨j.property, hji⟩ hg hu hu' _
          isClosed_singleton.isOpen_compl (dense_ne w t))
  exact ⟨fill i (rest C i) p.val, seam_misses hl hr (west_east C i) p.property,
    fun j hj ↦ hp ⟨j, hj⟩⟩

end TopologyByExample.BooleanLipham
