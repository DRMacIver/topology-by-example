/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LexicographicRationals.Basic
public import TopologyByExample.Theorems.SparseTwin006

/-!
# Escaping finite replies in the length ω₁ Menger game

At each stage ONE offers all lower rays with a prescribed prefix together
with the exterior of the corresponding cylinder. Each reply determines
only finitely many thresholds for the next digit. Taking their supremum
keeps the resulting string out of every chosen open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.LexicographicRationals

open SelectionPrinciples

private def boundary (x : Space) (a : Index) (t : ℚ≥0) : Space :=
  toLex fun i ↦ if i < a then x i else if i = a then t else 0

private theorem boundary_eq (x : Space) (a : Index) (t : ℚ≥0) :
    boundary x a t a = t := by simp [boundary]

private theorem boundary_mem (x : Space) (a : Index) (t : ℚ≥0) :
    boundary x a t ∈ cylinder x a :=
  fun i hi ↦ by simp [boundary, hi]

private theorem closed_cylinder (x : Space) (a : Index) : IsClosed (cylinder x a) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
  have hne : y ≠ x := fun he ↦ hy (by rw [he]; exact fun _ _ ↦ rfl)
  rcases hne.lt_or_gt with ⟨i, hi, hlt⟩ | ⟨i, hi, hlt⟩
  · have hia : i < a := lt_of_not_ge fun h ↦ hy fun j hj ↦ hi j (hj.trans_le h)
    obtain ⟨t, ht, ht'⟩ := exists_between hlt
    let z := boundary x i t
    have hyz : y < z := ⟨i, fun j hj ↦ (hi _ hj).trans (boundary_mem x i t _ hj).symm,
      ht.trans_eq (boundary_eq _ _ _).symm⟩
    refine Filter.mem_of_superset (isOpen_Iio.mem_nhds hyz) fun w hw hw' ↦ ?_
    have hzw : z < w := ⟨i, fun j hj ↦ (boundary_mem x i t j hj).trans
      (hw' _ (lt_trans hj hia)).symm, (boundary_eq _ _ _).trans_lt
        (ht'.trans_eq (hw' _ hia).symm)⟩
    exact hzw.not_ge (le_of_lt hw)
  · have hia : i < a := lt_of_not_ge fun h ↦ hy fun j hj ↦ (hi j (hj.trans_le h)).symm
    obtain ⟨t, ht, ht'⟩ := exists_between hlt
    let z := boundary x i t
    have hzy : z < y := ⟨i, fun j hj ↦ (boundary_mem x i t j hj).trans (hi _ hj),
      (boundary_eq _ _ _).trans_lt ht'⟩
    refine Filter.mem_of_superset (isOpen_Ioi.mem_nhds hzy) fun w hw hw' ↦ ?_
    have hwz : w < z := ⟨i, fun j hj ↦ (hw' _ (lt_trans hj hia)).trans
      (boundary_mem x i t _ hj).symm,
      (hw' _ hia).trans_lt (ht.trans_eq (boundary_eq _ _ _).symm)⟩
    exact hwz.not_ge (le_of_lt hw)

private def offer (x : Space) (a : Index) (t : ℚ≥0) :=
  Iio (boundary x a t) ∪ (cylinder x a)ᶜ

private theorem least (x : Space) (a : Index) (t : ℚ≥0) :
    IsLeast (offer x a t)ᶜ (boundary x a t) :=
  ⟨fun h ↦ h.elim (lt_irrefl (boundary x a t)) (fun h ↦ h (boundary_mem x a t)),
    fun _ h ↦ le_of_not_gt fun h' ↦ h (Or.inl h')⟩

private theorem cover (x : Space) (a : Index) :
    range (offer x a) ∈ openCovers Space := by
  refine ⟨⟨range_nonempty _, fun y ↦ ?_, ?_⟩, ?_⟩
  · obtain ⟨t, ht⟩ := exists_gt (y a)
    refine ⟨_, mem_range_self t, or_iff_not_imp_right.mpr fun hn ↦ ?_⟩
    have hy : y ∈ cylinder x a := not_not.mp hn
    exact ⟨a, fun i hi ↦ (hy _ hi).trans (boundary_mem x a t i hi).symm,
      ht.trans_eq (boundary_eq _ _ _).symm⟩
  · rintro ⟨t, he⟩
    exact (least x a t).1 (he.symm ▸ mem_univ _)
  · rintro _ ⟨t, rfl⟩
    exact isOpen_Iio.union (closed_cylinder x a).isOpen_compl

private theorem misses {x y : Space} {a : Index} {t : ℚ≥0}
    (hy : y ∈ cylinder x a) (ht : t ≤ y a) : y ∉ offer x a t := by
  rintro (⟨i, _, hi⟩ | h)
  · rcases lt_trichotomy i a with hia | rfl | hai
    · exact hi.ne ((hy i hia).trans (boundary_mem x a t i hia).symm)
    · exact hi.not_ge ((boundary_eq _ _ _).trans_le ht)
    · simp [boundary, hai.not_gt, hai.ne'] at hi
  exact h hy

private def threshold (a : Index) (U : Set Space) : ℚ≥0 := by
  classical
  exact if h : ∃ y, IsLeast Uᶜ y then h.choose a else 0

private theorem threshold_eq (x : Space) (a : Index) (t : ℚ≥0) :
    threshold a (offer x a t) = t := by
  classical
  have he : ∃ y, IsLeast (offer x a t)ᶜ y := ⟨_, least x a t⟩
  unfold threshold
  rw [dite_eq_left he, he.choose_spec.unique (least x a t), boundary_eq]

private def digit (a : Index) (F : Finset (Set Space)) : ℚ≥0 := F.sup (threshold a)

private def branch (a : Index) (h : Iio a → Finset (Set Space)) : Space :=
  toLex fun i ↦ if hi : i < a then digit i (h ⟨i, hi⟩) else 0

/-- The first player wins the length ω₁ game even when the second player can
select finitely many members in each inning. -/
theorem first_wins :
    ∃ σ : (a : Index) → (Iio a → Finset (Set Space)) → Set (Set Space),
      (∀ a h, σ a h ∈ openCovers Space) ∧
      ∀ F : Index → Finset (Set Space),
        (∀ a, ∀ U ∈ F a, U ∈ σ a (fun i ↦ F i.val)) →
        ⋃ a, ⋃ U ∈ F a, U ≠ univ := by
  refine ⟨fun a h ↦ range (offer (branch a h) a), fun a h ↦ cover _ _, fun F hF he ↦ ?_⟩
  let y : Space := toLex fun a ↦ digit a (F a)
  obtain ⟨a, ha⟩ := mem_iUnion.mp (he.symm ▸ mem_univ y)
  obtain ⟨U, hu, hy⟩ := mem_iUnion₂.mp ha
  let x := branch a (fun i ↦ F i.val)
  obtain ⟨t, rfl⟩ := hF a U hu
  have hxy : y ∈ cylinder x a := fun i hi ↦ by simp [x, y, branch, hi]
  have hbound : threshold a (offer x a t) ≤ y a := Finset.le_sup hu
  rw [threshold_eq] at hbound
  exact misses hxy hbound hy

end TopologyByExample.LexicographicRationals
