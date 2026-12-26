/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Avoid

/-!
# A simultaneous choice for a new coset

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X]
  {f : X → ℝ} {H : AddSubgroup (Coordinate → X)} {B : Set X}

/-- Adding this coordinate preserves the old trace and avoids the banned
values on the entire new coset. -/
@[expose] def Fresh (f : X → ℝ) (H : AddSubgroup (Coordinate → X))
    (B : Set X) (i : Coordinate) (z : X) :=
  ∀ y ∈ H, f (z + y i) ≠ 0 ∧ z + y i ∉ B

variable {M J : Type} [TopologicalSpace M] [PolishSpace M] [Nonempty M]
  [IsTopologicalAddGroup X] [T1Space X]

/-- Choose one point satisfying the two avoidance conditions simultaneously
at each member of a countable list of coordinates. -/
theorem fresh_family (hm : meagreCoveringNumber = 𝔠) (hf : Continuous f)
    (hH : #H < 𝔠) (hB : #B < 𝔠) [Countable J] (i : J → Coordinate)
    (z : J → M → X) (hz : ∀ j, Continuous (z j))
    (ha : ∀ j, ∀ y ∈ H, ∀ U : Set M, IsOpen U → U.Nonempty →
      ∃ p ∈ U, f (z j p + y (i j)) ≠ 0)
    (ht : ∀ j, ∀ t : X, ∀ U : Set M, IsOpen U → U.Nonempty → ∃ p ∈ U, z j p ≠ t) :
    ∃ p : M, ∀ j, Fresh f H B (i j) (z j p) := by
  have hi : #(J × H × Option B) < 𝔠 := by
    simp only [mk_prod, lift_id, mk_option]
    exact mul_lt_of_lt aleph0_lt_continuum.le (mk_le_aleph0.trans_lt aleph0_lt_continuum)
      (mul_lt_of_lt aleph0_lt_continuum.le hH (add_lt_of_lt aleph0_lt_continuum.le hB
        (one_lt_aleph0.trans aleph0_lt_continuum)))
  let F : J × H × Option B → Set M
    | (j, y, none) => {p | f (z j p + y.val (i j)) ≠ 0}
    | (j, y, some b) => {p | z j p ≠ b.val - y.val (i j)}
  have ho (k) : IsOpen (F k) := by
    rcases k with ⟨j, y, _ | b⟩
    · exact isOpen_ne_fun (hf.comp ((hz j).add continuous_const)) continuous_const
    · exact (isClosed_singleton.preimage (hz j)).isOpen_compl
  have hd (k) (U : Set M) (hu : IsOpen U) (hn : U.Nonempty) : (U ∩ F k).Nonempty := by
    rcases k with ⟨j, y, _ | b⟩
    · exact ha j y.val y.property U hu hn
    · exact ht j _ U hu hn
  obtain ⟨p, hp⟩ := avoid_dense hm hi F ho hd
  refine ⟨p, fun j y hy ↦ ⟨hp (j, ⟨y, hy⟩, none), ?_⟩⟩
  intro h
  exact hp (j, ⟨y, hy⟩, some ⟨_, h⟩) (add_sub_cancel_right _ _).symm

end TopologyByExample.BooleanLipham
