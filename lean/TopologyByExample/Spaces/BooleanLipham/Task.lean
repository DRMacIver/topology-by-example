/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Code
public import TopologyByExample.Spaces.BooleanLipham.Fresh

/-!
# The two kinds of task in the recursion

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable {D : Set (Set X)} {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}

/-- Meet a cut or test one output coordinate of a map. -/
abbrev Task (D : Set (Set X)) := Cut Coordinate X ⊕ Code D × Coordinate

/-- The tested value is absent from this projection of the old group
and also from the corresponding projection of the new coset. -/
@[expose] def Absent (H : AddSubgroup (Coordinate → X)) (x : Coordinate → X)
    (i : Coordinate) (b : X) := ∀ y ∈ H, b ≠ y i ∧ b ≠ x i + y i

/-- Requirements on a new generator and the single value it bans. -/
structure Step (f : X → ℝ) (d : ℕ → Coordinate → X) (t : Task D)
    (a : Stage) (H : AddSubgroup (Coordinate → X)) (B : Set X)
    (x : Coordinate → X) (b : X) : Prop where
  /-- No wall hit or violation of an old ban in the new coset. -/
  fresh : ∀ i, Fresh f H B i (x i)
  /-- Every element of this coset honours its own list of requests. -/
  signs : ∀ y ∈ H, ∃ r, Honours f (x + y) a r
  /-- A cut is met by the new or an earlier point. -/
  cut : ∀ C, t = Sum.inl C → (∃ y ∈ H, y ∉ C.left ∪ C.right) ∨ x ∉ C.left ∪ C.right
  /-- Diagonalisation whenever possible. -/
  diagonal : ∀ c i, t = Sum.inr (c,i) → (∀ z : Coordinate → X, (∀ k, Fresh f H B k (z k)) →
      ¬Absent H z i (decode d c z)) ∨ (b = decode d c x ∧ Absent H x i b)

omit [AddCommGroup X] in
theorem tasks (hd : DenseRange d) (hD : D.Countable) :
    ∃ T : Stage → Task D, Surjective T := by
  have h : #(Task D) ≤ #Stage := by
    rw [BernsteinRecursion.cardinal_index, Task, mk_sum, lift_id, lift_id, mk_prod, lift_id,
      lift_id, cardinal_coordinate]
    calc
      _ ≤ 𝔠 + 𝔠 * 𝔠 := by
        have hb := Cut.cardinal_bound hd
        have hc := code_bound hD
        gcongr
      _ = 𝔠 := by rw [continuum_mul_self, continuum_add_self]
  obtain ⟨e⟩ : Nonempty (Task D ↪ Stage) := h
  have : Nonempty (Task D) := ⟨Sum.inr (fun _ ↦ ∅, Classical.choice
    (Cardinal.mk_ne_zero_iff.mp (cardinal_coordinate.trans_ne aleph0_lt_continuum.ne_bot)))⟩
  exact ⟨invFun e, invFun_surjective e.injective⟩

end TopologyByExample.BooleanLipham
