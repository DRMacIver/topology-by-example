/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Mesh
public import TopologyByExample.Theorems.OrderRealizationSubdivision
import Mathlib.Order.Interval.Finset.Nat

/-!
# The face poset has the same bound on chain lengths

The cardinality of a face strictly increases on strict
inclusions. A chain of faces therefore has no more elements
than the largest permitted size of an original face.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- The poset of nonempty faces. -/
abbrev Faces (P : Type) [PartialOrder P] := Realization.Face P

open Classical in
/-- A face as a finite set of vertices. -/
def vset (A : Faces P) : Finset P := Finset.univ.filter (· ∈ A.vertices)

theorem mem_vset {i : P} {A : Faces P} : i ∈ vset A ↔ i ∈ A.vertices := by
  classical
  simp [vset]

theorem vset_face (A : Faces P) : Flags.Face (vset A) :=
  fun _ hi _ hj ↦ A.comparable (mem_vset.mp hi) (mem_vset.mp hj)

theorem vset_nonempty (A : Faces P) : (vset A).Nonempty := by
  obtain ⟨i, hi⟩ := A.nonempty
  exact ⟨i, mem_vset.mpr hi⟩

theorem vset_le {A B : Faces P} : vset A ⊆ vset B ↔ A ≤ B :=
  ⟨fun h _ hi ↦ mem_vset.mp (h (mem_vset.mpr hi)),
    fun h _ hi ↦ mem_vset.mpr (Realization.Face.le_iff.mp h (mem_vset.mp hi))⟩

theorem vset_size (A : Faces P) : A.size = (vset A).card := by
  classical
  rw [Realization.Face.size, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_one]
  rfl

theorem card_strict : StrictMono (fun A : Faces P ↦ (vset A).card) := by
  intro A B h
  exact Finset.card_lt_card ⟨vset_le.mpr h.le, fun e ↦ h.not_ge (vset_le.mp e)⟩

/-- A uniform bound on the number of vertices in a face. -/
def Rank (P : Type) [PartialOrder P] [Fintype P] (n : ℕ) : Prop :=
  ∀ A : Faces P, (vset A).card ≤ n

theorem rank_card (P : Type) [PartialOrder P] [Fintype P] : Rank P (Fintype.card P) :=
  fun _ ↦ Finset.card_le_univ _

theorem Rank.faces {n : ℕ} (h : Rank P n) : Rank (Faces P) n := by
  intro S
  let f := fun A : Faces P ↦ (vset A).card
  have hi : Set.InjOn f (vset S : Set (Faces P)) := by
    intro A ha B hb he
    rcases (vset_face S) A ha B hb with h | h
    · exact h.eq_or_lt.resolve_right fun e ↦ (card_strict e).ne he
    · exact (h.eq_or_lt.resolve_right fun e ↦ (card_strict e).ne he.symm).symm
  have hs : (vset S).image f ⊆ Finset.Icc 1 n := by
    intro i hi
    obtain ⟨A, _, rfl⟩ := Finset.mem_image.mp hi
    exact Finset.mem_Icc.mpr ⟨Finset.card_pos.mpr (vset_nonempty _), h A⟩
  have hc := Finset.card_le_card hs
  rwa [Finset.card_image_of_injOn hi, Nat.card_Icc, Nat.add_sub_cancel] at hc

end Poly

end TopologyByExample.CellLike
