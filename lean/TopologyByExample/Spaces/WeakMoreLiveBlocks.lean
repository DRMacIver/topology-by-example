/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreEmptyComponent

/-!
# Active coordinates on a finite block

Prescribing the activity pattern on a finite block is a clopen condition.
Once the pattern is fixed, the live values and the tail are independent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace LiveBlock

variable {I G : Type} [One G] {L S A : Set I}

variable (G L S A) in
/-- The tuples with exactly the indicated activity on the block. -/
def pattern : Set (Mixed G L) := {x | ∀ i ∈ S, active (x.val i) = baseBit A i}

variable (A) in
/-- Read out the group entries at the prescribed positions. -/
def read (x : Mixed G L) : A → G := fun i ↦ value (x.val i.val)

open Classical in
/-- Write the prescribed entries on a finite block, keeping the tail. -/
def write (hs : S.Finite) (v : A → G) (x : Mixed G L) : Mixed G L :=
  replaceAt x S hs fun i ↦ if h : i ∈ A then Sum.inl (v ⟨i, h⟩) else star

theorem write_live (hs : S.Finite) (v : A → G) (x : Mixed G L) {i : I}
    (hi : i ∈ S) (ha : i ∈ A) :
    (write hs v x).val i = Sum.inl (v ⟨i, ha⟩) := by
  classical
  rw [write, replaceAt_in _ _ _ hi, dite_eq_left ha]

theorem write_inactive (hs : S.Finite) (v : A → G) (x : Mixed G L) {i : I}
    (hi : i ∈ S) (ha : i ∉ A) : (write hs v x).val i = star := by
  classical
  rw [write, replaceAt_in _ _ _ hi, dite_eq_right ha]

theorem write_off (hs : S.Finite) (v : A → G) (x : Mixed G L) {i : I} (hi : i ∉ S) :
    (write hs v x).val i = x.val i := replaceAt_out x hs _ hi

theorem write_mem (hs : S.Finite) (v : A → G) (x : Mixed G L) :
    write hs v x ∈ pattern G L S A := by
  intro i hi
  rw [Bool.eq_iff_iff, baseBit_true]
  by_cases h : i ∈ A
  · rw [write_live hs v x hi h]
    exact iff_of_true rfl h
  rw [write_inactive hs v x hi h]
  exact iff_of_false Bool.false_ne_true h

theorem read_write (hs : S.Finite) (ha : A ⊆ S) (v : A → G) (x : Mixed G L) :
    read A (write hs v x) = v := by
  funext i
  rw [read, write_live hs v x (ha i.property) i.property]
  rfl

theorem write_read (hs : S.Finite) {x : Mixed G L} (hx : x ∈ pattern G L S A)
    {y : Mixed G L} (he : ∀ i ∉ S, y.val i = x.val i) : write hs (read A x) y = x := by
  apply Subtype.ext
  funext i
  by_cases hi : i ∈ S
  · by_cases ha : i ∈ A
    · have h : active (x.val i) = true := (hx i hi).trans ((baseBit_true _ _).mpr ha)
      rw [write_live hs _ _ hi ha]
      exact (show slot true (value (x.val i)) = x.val i by rw [← h, recover])
    rw [write_inactive hs _ _ hi ha]
    exact (inactive ((hx i hi).trans (Bool.eq_false_iff.mpr (by simp [ha])))).symm
  rw [write_off hs _ _ hi, he i hi]

end LiveBlock

end TopologyByExample.WeakProduct.Switch
