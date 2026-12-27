/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.UnionPass

/-!
# Testing maps on a finite cover

Take corresponding covers of domain and codomain by subcomplexes.
Suppose both are indexed by a meet semilattice in a way taking
meets to intersections. Passage on all pieces below the members
of a finite cover then implies passage on the entire map.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace PassesOn

variable {E B Z : SSet.{0}} {f : E ⟶ B} {L : Type*} [SemilatticeInf L]
  (hz : Moves Z) (A : L → E.Subcomplex) (C : L → B.Subcomplex)
  (ha : ∀ i j, A (i ⊓ j) = A i ⊓ A j) (hc : ∀ i j, C (i ⊓ j) = C i ⊓ C j)
  (s : Finset L) (hp : ∀ i ∈ s, ∀ j, j ≤ i → PassesOn Z f (A j) (C j))

theorem distribute {X : SSet.{0}} (P Q R : X.Subcomplex) :
    P ⊓ (Q ⊔ R) = P ⊓ Q ⊔ P ⊓ R := by
  ext n x
  exact and_or_left

include hz ha hc hp

theorem intersection (q : L) : PassesOn Z f (A q ⊓ s.sup A) (C q ⊓ s.sup C) := by
  classical
  induction s using Finset.induction_on generalizing q with
  | empty =>
    rw [Finset.sup_empty, Finset.sup_empty, inf_bot_eq, inf_bot_eq]
    exact bot
  | @insert i s _ ih =>
    have hs := fun j hj ↦ hp j (Finset.mem_insert_of_mem hj)
    rw [Finset.sup_insert, Finset.sup_insert, distribute, distribute]
    apply union hz
    · rw [← ha, ← hc]
      exact hp i (Finset.mem_insert_self _ _) _ inf_le_right
    · exact ih hs q
    · rw [← inf_assoc, inf_eq_left.mpr inf_le_left, ← inf_assoc (C q ⊓ _),
        inf_eq_left.mpr inf_le_left, ← ha, ← hc]
      exact ih hs (q ⊓ i)

theorem finite : PassesOn Z f (s.sup A) (s.sup C) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.sup_empty, Finset.sup_empty]
    exact bot
  | @insert i s _ ih =>
    have hs := fun j hj ↦ hp j (Finset.mem_insert_of_mem hj)
    rw [Finset.sup_insert, Finset.sup_insert]
    exact union hz (hp i (Finset.mem_insert_self _ _) i le_rfl)
      (ih hs) (intersection hz A C ha hc s hs i)

theorem cover (he : s.sup A = ⊤) (hb : s.sup C = ⊤) : Passes Z f := by
  have h := finite hz A C ha hc s hp
  rw [he, hb] at h
  exact h.top

end PassesOn

end TopologyByExample.CellLike
