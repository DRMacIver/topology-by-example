/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Set.Card
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Nested layers of a nonnegative function

A nonnegative function on a finite order, supported on a chain, can be
written uniquely as a sum of positive multiples of indicators of nested
nonempty chains. The decomposition comes from removing the minimum positive
height on the support. It is the coordinate calculation for barycentric
subdivision of an order complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.McCord.Realization

/-- A nonempty face of the order complex, ordered by inclusion. -/
@[ext] structure Face (P : Type*) [PartialOrder P] where
  /-- The vertices of the face, forming a nonempty chain. -/
  vertices : Set P
  nonempty : vertices.Nonempty
  comparable : ∀ ⦃i j⦄, i ∈ vertices → j ∈ vertices → i ≤ j ∨ j ≤ i

namespace Face

variable {P : Type*} [PartialOrder P]

instance : PartialOrder (Face P) := PartialOrder.lift vertices fun _ _ ↦ Face.ext

theorem le_iff {A B : Face P} : A ≤ B ↔ A.vertices ⊆ B.vertices := Iff.rfl

open Classical in
instance [Fintype P] : Fintype (Face P) :=
  Fintype.ofInjective vertices fun _ _ ↦ Face.ext

/-- Nonnegative coefficients supported on a nested collection of faces. -/
structure Layers (u : Face P → ℝ) : Prop where
  nonneg : ∀ A, 0 ≤ u A
  nested : ∀ ⦃A B⦄, 0 < u A → 0 < u B → A ≤ B ∨ B ≤ A

variable [Fintype P] {u v : Face P → ℝ}

open Classical in
/-- The sum of the layer thicknesses at each vertex. -/
def height (u : Face P → ℝ) (i : P) : ℝ := ∑ A, if i ∈ A.vertices then u A else 0

theorem Layers.le_height (hu : Layers u) {A : Face P} {i : P} (hi : i ∈ A.vertices) :
    u A ≤ height u i := by
  classical
  unfold height
  exact le_trans (le_of_eq (ite_eq_left hi).symm) (Finset.single_le_sum
    (f := fun B : Face P ↦ if i ∈ B.vertices then u B else 0)
    (fun B _ ↦ by split <;> first | exact hu.nonneg _ | exact le_rfl) (Finset.mem_univ A))

theorem Layers.height_pos (hu : Layers u) (i : P) :
    0 < height u i ↔ ∃ A, 0 < u A ∧ i ∈ A.vertices := by
  constructor
  · intro h
    by_contra! hn
    refine h.not_ge (Finset.sum_nonpos fun A _ ↦ ?_)
    split
    · by_contra! hp
      exact hn A hp ‹_›
    · exact le_rfl
  · rintro ⟨A, ha, hi⟩
    exact ha.trans_le (hu.le_height hi)

omit [Fintype P] in
/-- Some vertex of A witnesses the total thickness of the layers containing A. -/
theorem Layers.witness [Finite P] (hu : Layers u) (A : Face P) :
    ∃ i ∈ A.vertices, ∀ B : Face P, 0 < u B → i ∈ B.vertices → A ≤ B := by
  let := Fintype.ofFinite P
  let s := {B : Face P | 0 < u B ∧ ¬A ≤ B}
  by_cases hs : s.Nonempty
  · obtain ⟨B, ⟨hb, hn⟩, hm⟩ := s.toFinite.exists_maximal hs
    obtain ⟨i, hi, hi'⟩ := Set.not_subset.mp (mt le_iff.mpr hn)
    refine ⟨i, hi, fun C hc hic ↦ ?_⟩
    by_contra h
    have hcb := (hu.nested hc hb).elim id (hm (show C ∈ s from ⟨hc, h⟩))
    exact hi' (le_iff.mp hcb hic)
  · obtain ⟨i, hi⟩ := A.nonempty
    exact ⟨i, hi, fun B hb _ ↦ by_contra fun h ↦ hs ⟨B, hb, h⟩⟩

private theorem le_at (hu : Layers u) (hv : Layers v) (he : height u = height v)
    (A : Face P) (h : ∀ B, A < B → u B = v B) : v A ≤ u A := by
  classical
  by_contra! hn
  obtain ⟨i, hi, hm⟩ := hu.witness A
  have hlt : height u i < height v i := by
    apply Finset.sum_lt_sum
    · intro B _
      by_cases hb : i ∈ B.vertices
      · rw [ite_eq_left hb, ite_eq_left hb]
        rcases (hu.nonneg B).eq_or_lt with hz | hp
        · exact hz ▸ hv.nonneg B
        rcases (hm B hp hb).eq_or_lt with rfl | h'
        · exact hn.le
        · exact le_of_eq (h B h')
      · simp only [ite_eq_right hb, le_rfl]
    · exact ⟨A, Finset.mem_univ _, by simp only [ite_eq_left hi, hn]⟩
  exact hlt.ne (congrFun he i)

/-- Nested layers are determined by their heights. -/
theorem Layers.unique (hu : Layers u) (hv : Layers v) (he : height u = height v) :
    u = v := by
  by_contra hn
  have h : {A | u A ≠ v A}.Nonempty := Function.ne_iff.mp hn
  obtain ⟨A, ha, hm⟩ := (Set.toFinite _).exists_maximal h
  have eq (B : Face P) (hb : A < B) : u B = v B :=
    by_contra fun h' ↦ hb.not_ge (hm h' hb.le)
  exact ha (le_antisymm (le_at hv hu he.symm A fun B hb ↦ (eq B hb).symm)
    (le_at hu hv he A eq))

open Classical in
private theorem adjoin (hu : Layers u) (A : Face P) (r : ℝ) (hr : 0 < r)
    (h : ∀ B, 0 < u B → B ≤ A) :
    ∃ v : Face P → ℝ, Layers v ∧ ∀ i,
      height v i = height u i + (if i ∈ A.vertices then r else 0) := by
  classical
  let v := fun B ↦ u B + if B = A then r else 0
  have hp (B) (hb : 0 < v B) : B = A ∨ 0 < u B := by
    by_cases he : B = A
    · exact Or.inl he
    · exact Or.inr (by simpa only [v, ite_eq_right he, add_zero] using hb)
  refine ⟨v, ⟨fun B ↦ add_nonneg (hu.nonneg _) ?_, fun B C hb hc ↦ ?_⟩, fun i ↦ ?_⟩
  · split <;> first | exact hr.le | exact le_rfl
  · rcases hp B hb with rfl | hb' <;> rcases hp C hc with rfl | hc'
    · exact Or.inl le_rfl
    · exact Or.inr (h _ hc')
    · exact Or.inl (h _ hb')
    · exact hu.nested hb' hc'
  · have e (B : Face P) : (if i ∈ B.vertices then v B else 0) =
        (if i ∈ B.vertices then u B else 0) +
          if B = A then (if i ∈ A.vertices then r else 0) else 0 := by
      by_cases hb : B = A
      · subst B
        by_cases hi : i ∈ A.vertices <;> simp [v, hi]
      · simp [v, hb]
    simp only [height, e, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ,
      ↓reduceIte]

/-- Successively removing the minimum positive height gives a nested decomposition. -/
theorem exists_layers (m : P → ℝ) (hm : ∀ i, 0 ≤ m i)
    (hc : ∀ ⦃i j⦄, 0 < m i → 0 < m j → i ≤ j ∨ j ≤ i) :
    ∃ u : Face P → ℝ, Layers u ∧ height u = m := by
  classical
  by_cases he : {i | 0 < m i}.Nonempty
  · let A : Face P := ⟨_, he, hc⟩
    obtain ⟨j, hj, hl⟩ := Set.exists_min_image A.vertices m (Set.toFinite _) he
    let g (i : P) := m i - if i ∈ A.vertices then m j else 0
    have hg (i) : 0 ≤ g i := sub_nonneg.mpr (by split <;> first | exact hl _ ‹_› | exact hm i)
    have hs : {i | 0 < g i} ⊂ A.vertices := by
      constructor
      · intro i hi
        exact lt_of_lt_of_le (show 0 < g i from hi)
          (sub_le_self _ (by split <;> first | exact hm j | exact le_rfl))
      · intro h
        have h' : 0 < g j := h hj
        simp [g, hj] at h'
    obtain ⟨u, hu, eu⟩ := exists_layers g hg (fun _ _ a b ↦ hc (hs.1 a) (hs.1 b))
    have hb (B) (h : 0 < u B) : B ≤ A := by
      refine le_iff.mpr fun i hi ↦ hs.1 ?_
      change 0 < g i
      rw [← eu]
      exact h.trans_le (hu.le_height hi)
    obtain ⟨v, hv, ev⟩ := adjoin hu A (m j) hj hb
    exact ⟨v, hv, funext fun i ↦ by rw [ev, eu]; exact sub_add_cancel _ _⟩
  · refine ⟨fun _ ↦ 0, ⟨fun _ ↦ le_rfl, fun _ _ h ↦ False.elim (lt_irrefl _ h)⟩, ?_⟩
    funext i
    have hi : m i = 0 := le_antisymm (le_of_not_gt fun h ↦ he ⟨i, h⟩) (hm i)
    simp [height, hi]
termination_by {i | 0 < m i}.ncard
decreasing_by exact Set.ncard_lt_ncard hs

end Face

end TopologyByExample.McCord.Realization
