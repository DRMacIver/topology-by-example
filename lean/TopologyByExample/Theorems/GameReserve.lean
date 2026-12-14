/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.BernsteinRecursion

/-!
# Reserving a set of cardinality continuum

Each requirement can be met by keeping a countable set of points out of the
answer. We mark those points and reserve one fresh point at every stage.
The recursion follows the approach of Lucas Wiman in the project's
`OpenProblems.Solutions.OkunevProduct.Partition`, allowing countable marks
for arbitrary requirements.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Cardinal Set

namespace TopologyByExample.BranchGame

open BernsteinRecursion

private structure ChoiceAt (C : Type) where
  marks : Set C
  small : marks.Countable
  point : C

private abbrev Valid {C : Type} (P : Index → Set C → Prop) (a : Index)
    (old : ∀ c, c < a → ChoiceAt C) (d : ChoiceAt C) : Prop :=
  (∀ B : Set C, (∀ c (hc : c < a), (old c hc).point ∈ B) → Disjoint B d.marks → P a B) ∧
  (∀ c (hc : c < a), (old c hc).point ∉ d.marks) ∧ d.point ∉ d.marks ∧
  (∀ c (hc : c < a), d.point ∉ (old c hc).marks) ∧
  ∀ c (hc : c < a), d.point ≠ (old c hc).point

private theorem chooseAt {C : Type} (hC : #C = 𝔠) (P : Index → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B)
    (a : Index) (old : ∀ c, c < a → ChoiceAt C) :
    ∃ d : ChoiceAt C, Valid P a old d := by
  let R := range fun c : Iio a ↦ (old c c.property).point
  have hR : #R < 𝔠 := mk_range_le.trans_lt (cardinal_initial a)
  obtain ⟨T, hT, hd, hp⟩ := step a R hR
  let M := ⋃ c : Iio a, (old c c.property).marks
  have hM : #M < 𝔠 := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum (cardinal_initial a) ?_)
    exact (ciSup_le' fun c : Iio a ↦ (old c c.property).small.le_aleph0).trans_lt
      aleph0_lt_continuum
  have hQ : #(R ∪ M ∪ T : Set C) < 𝔠 := by
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hR hM))
      (hT.le_aleph0.trans_lt aleph0_lt_continuum))
  obtain ⟨x, _, hx⟩ := exists_outside ((mk_univ (α := C)).trans hC) hQ
  refine ⟨⟨T, hT, x⟩, ?_, ?_, fun h ↦ hx (Or.inr h), ?_, ?_⟩
  · intro B hB hBT
    refine hp B ?_ hBT
    rintro _ ⟨c, rfl⟩
    exact hB c c.property
  · intro c hc
    exact Set.disjoint_left.mp hd ⟨⟨c, hc⟩, rfl⟩
  · intro c hc h
    exact hx (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨c, hc⟩, h⟩)))
  · intro c hc h
    exact hx (Or.inl (Or.inl ⟨⟨c, hc⟩, h.symm⟩))

private theorem reserve_index {C : Type} (hC : #C = 𝔠) (P : Index → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B) :
    ∃ B : Set C, #B = 𝔠 ∧ ∀ i, P i B := by
  let build (a : Index) (old : ∀ c, c < a → ChoiceAt C) := (chooseAt hC P step a old).choose
  let d : Index → ChoiceAt C := wellFounded_lt.fix build
  have spec (a : Index) : Valid P a (fun c _ ↦ d c) (d a) := by
    have he : d a = build a (fun c _ ↦ d c) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (chooseAt hC P step a fun c _ ↦ d c).choose_spec
  have inj : Function.Injective (fun a ↦ (d a).point) := by
    intro a c h
    rcases lt_trichotomy a c with hlt | he | hgt
    · exact ((spec c).2.2.2.2 a hlt h.symm).elim
    · exact he
    · exact ((spec a).2.2.2.2 c hgt h).elim
  refine ⟨range (fun a ↦ (d a).point), (mk_range_eq _ inj).trans cardinal_index, ?_⟩
  intro a
  apply (spec a).1 _ (fun c _ ↦ mem_range_self c)
  apply Set.disjoint_left.mpr
  rintro _ ⟨c, rfl⟩
  rcases lt_trichotomy c a with h | rfl | h
  · exact (spec a).2.1 c h
  · exact (spec c).2.2.1
  · exact (spec c).2.2.2.1 a h

/-- Meet at most continuum many requirements by reserving fresh points and
protecting countably many exclusions at each stage. -/
public theorem reserve {C I : Type} (hC : #C = 𝔠) (hI : #I ≤ 𝔠) (P : I → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B) :
    ∃ B : Set C, #B = 𝔠 ∧ ∀ i, P i B := by
  classical
  cases isEmpty_or_nonempty I with
  | inl h => exact ⟨univ, mk_univ.trans hC, fun i ↦ (h.false i).elim⟩
  | inr h =>
    have hi : #I ≤ #Index := by rw [cardinal_index]; exact hI
    obtain ⟨e⟩ := hi
    obtain ⟨B, hB, hp⟩ := reserve_index hC (fun a ↦ P (Function.invFun e a))
      (fun a ↦ step (Function.invFun e a))
    refine ⟨B, hB, fun i ↦ ?_⟩
    obtain ⟨a, rfl⟩ := Function.invFun_surjective e.injective i
    exact hp a

end TopologyByExample.BranchGame
