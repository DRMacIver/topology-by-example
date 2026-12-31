/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondBasic

/-!
# Recursive selection with finite coordinate constraints

Each request sees a finite prefix of selected points. It can impose
finitely many additional zero coordinates on all subsequent choices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- Choose each term of a sequence from the finite history preceding it. -/
theorem build {A : Type} (q : ∀ n : ℕ, (Fin n → A) → A → Prop)
    (h : ∀ n f, ∃ a, q n f a) :
    ∃ f : ℕ → A, ∀ n, q n (fun i ↦ f i) (f n) := by
  let f := @WellFounded.fix ℕ (fun _ ↦ A) (· < ·) wellFounded_lt
    (fun n g ↦ (h n (fun i ↦ g i i.isLt)).choose)
  refine ⟨f,fun n ↦ ?_⟩
  have he : f n = (h n (fun i ↦ f i)).choose := by
    unfold f
    rw [WellFounded.fix_eq]
  rw [he]
  exact (h n _).choose_spec

/-- The proposed selection sets meet every basic neighbourhood of zero. -/
def Meets (L : AddSubgroup X) (A : ℕ → Set X) : Prop :=
  ∀ n, ∀ d : Finset J, ∃ x ∈ L, x ∈ A n ∧ EqOn x 0 ↑d

theorem fusion {L : AddSubgroup X} {A : ℕ → Set X} (ha : Meets L A)
    {B : Type} [Nonempty B] [Countable B] (q : B → Set X → Finset J → Prop)
    (hq : ∀ b (S : Set X), S.Finite → S ⊆ L → ∃ d, q b S d) :
    ∃ y : ℕ → X, (∀ i, y i ∈ L ∧ y i ∈ A i) ∧
      ∀ b, ∃ N d, q b (y '' Iio N) d ∧ ∀ i ≥ N, EqOn (y i) 0 ↑d := by
  classical
  obtain ⟨e,he⟩ := exists_surjective_nat B
  let T := L × Finset J
  let p : ∀ i : ℕ, (Fin i → T) → T → Prop := fun i f z ↦
    q (e i) (range (fun j ↦ (f j).1.val)) z.2 ∧ z.1.val ∈ A i ∧
    EqOn z.1.val 0 ↑z.2 ∧ ∀ j, EqOn z.1.val 0 ↑(f j).2
  have hp : ∀ i f, ∃ z, p i f z := by
    intro i f
    obtain ⟨d,hd⟩ := hq (e i) (range (fun j ↦ (f j).1.val)) (finite_range _) (by
      rintro _ ⟨j,rfl⟩
      exact (f j).1.property)
    obtain ⟨x,hx,hu,hz⟩ := ha i (d ∪ Finset.univ.biUnion fun j ↦ (f j).2)
    rw [Finset.coe_union] at hz
    refine ⟨(⟨x,hx⟩,d),hd,hu,hz.mono subset_union_left,fun j ↦ hz.mono ?_⟩
    exact fun _ hj ↦ .inr (Finset.mem_biUnion.mpr ⟨j,Finset.mem_univ _,hj⟩)
  obtain ⟨f,hf⟩ := build p hp
  refine ⟨fun i ↦ (f i).1.val, fun i ↦ ⟨(f i).1.property,(hf i).2.1⟩,?_⟩
  intro b
  obtain ⟨i,rfl⟩ := he b
  refine ⟨i,(f i).2,?_,?_⟩
  · have he' : (fun j ↦ (f j).1.val) '' Iio i =
        range (fun j : Fin i ↦ (f j).1.val) := by
      ext x
      exact ⟨fun ⟨j,hj,hx⟩ ↦ ⟨⟨j,hj⟩,hx⟩,fun ⟨j,hx⟩ ↦ ⟨j,j.isLt,hx⟩⟩
    rw [he']
    exact (hf i).1
  · intro j hj
    rcases hj.eq_or_lt with rfl | h
    · exact (hf _).2.2.1
    · exact (hf j).2.2.2 ⟨i,h⟩

end TopologyByExample.Alpha.DiamondGroup
