/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Simultaneous disjoint thinning

Each of countably many rows is a point-finite family of finite sets.
Select a full-sized subfamily in each row so that all selected sets,
even across rows, are mutually disjoint and avoid a prescribed smaller set.
The proof uses no regularity of the cardinal of the index set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Radial

variable {I : Type} {B D : Set I}

private theorem small_iUnion {T : Type} (hB : ℵ₀ < #B) (hT : #T < #B)
    (F : T → Set I) (hf : ∀ t, (F t).Finite) : #(⋃ t, F t) < #B := by
  refine (mk_iUnion_le F).trans_lt (mul_lt_of_lt hB.le hT ?_)
  exact (ciSup_le' fun t ↦ le_aleph0_iff_set_countable.mpr (hf t).countable).trans_lt hB

private theorem selectOn {T : Type} [LinearOrder T] [WellFoundedLT T]
    (hB : ℵ₀ < #B) (hD : #D < #B) (ht : ∀ p : T, #(Iio p) < #B)
    (E : T → I → Set I) (hrow : ∀ p i, (E p i).Finite)
    (hcol : ∀ p j, {i | j ∈ E p i}.Finite) :
    ∃ f : T → I, (∀ p, f p ∈ B) ∧ (∀ p, Disjoint (E p (f p)) D) ∧
      ∀ p q, p ≠ q → Disjoint (E p (f p)) (E q (f q)) := by
  classical
  have step (p : T) (u : ∀ q, q < p → I) :
      ∃ i ∈ B, Disjoint (E p i) D ∧ ∀ q (hq : q < p), Disjoint (E p i) (E q (u q hq)) := by
    let A := D ∪ ⋃ q : Iio p, E q.val (u q.val q.property)
    have hA : #A < #B := (mk_union_le _ _).trans_lt (add_lt_of_lt hB.le hD
      (small_iUnion hB (ht p) _ fun q ↦ hrow _ _))
    let C := ⋃ j : A, {i | j.val ∈ E p i}
    have hC : #C < #B := small_iUnion hB hA _ fun j ↦ hcol _ _
    obtain ⟨i, hi, h⟩ := not_subset.mp (show ¬ B ⊆ C from
      fun e ↦ (not_lt_of_ge (mk_le_mk_of_subset e)) hC)
    have hd : Disjoint (E p i) A := disjoint_left.mpr fun j hj ha ↦ h
      (mem_iUnion.mpr ⟨⟨j, ha⟩, hj⟩)
    exact ⟨i, hi, hd.mono_right subset_union_left, fun q hq ↦
      disjoint_left.mpr fun _ h₁ h₂ ↦ disjoint_left.mp hd h₁
        (Or.inr (mem_iUnion.mpr ⟨⟨q, hq⟩, h₂⟩))⟩
  choose next hs using step
  let f := wellFounded_lt.fix (C := fun _ : T ↦ I) next
  have hf (p : T) : f p = next p (fun q _ ↦ f q) :=
    wellFounded_lt.fix_eq (C := fun _ : T ↦ I) next p
  have good (p : T) :
      f p ∈ B ∧ Disjoint (E p (f p)) D ∧ ∀ q, q < p → Disjoint (E p (f p)) (E q (f q)) := by
    rw [hf p]
    exact hs p _
  refine ⟨f, fun p ↦ (good p).1, fun p ↦ (good p).2.1, fun p q hpq ↦ ?_⟩
  rcases lt_or_gt_of_ne hpq with h | h
  · exact (good q).2.2 p h |>.symm
  exact (good p).2.2 q h

public theorem select (hB : ℵ₀ < #B) (hD : #D < #B)
    (E : ℕ → I → Set I) (hrow : ∀ n i, (E n i).Finite)
    (hcol : ∀ n j, {i | j ∈ E n i}.Finite) :
    ∃ f : ℕ × B → I, (∀ p, f p ∈ B) ∧ Function.Injective f ∧
      (∀ p, f p ∉ D) ∧ (∀ p, Disjoint (E p.1 (f p)) D) ∧
      ∀ p q, p ≠ q → Disjoint (E p.1 (f p)) (E q.1 (f q)) := by
  classical
  have he : #(ℕ × B) = #B := by
    rw [mk_prod, lift_uzero, lift_uzero, mk_nat, aleph0_mul_eq hB.le]
  obtain ⟨lo, wf, ho⟩ := exists_ord_eq_type_lt (ℕ × B)
  have ht (p : ℕ × B) : #(Iio p) < #B := (mk_Iio_lt p ho).trans_eq he
  let F (p : ℕ × B) (i : I) := insert i (E p.1 i)
  have hF (p : ℕ × B) (j : I) : {i | j ∈ F p i}.Finite := by
    refine ((hcol p.1 j).insert j).subset fun i hi ↦ ?_
    rcases hi with h | h
    · exact .inl h.symm
    exact .inr h
  obtain ⟨f, hb, hd, hf⟩ := selectOn hB hD ht F (fun p i ↦ (hrow _ _).insert i) hF
  refine ⟨f, hb, ?_, ?_, fun p ↦ (hd p).mono_left (subset_insert _ _), ?_⟩
  · intro p q h
    by_contra hpq
    exact disjoint_left.mp (hf p q hpq) (mem_insert _ _) (h ▸ mem_insert _ _)
  · exact fun p h ↦ disjoint_left.mp (hd p) (mem_insert _ _) h
  exact fun p q hpq ↦ (hf p q hpq).mono (subset_insert _ _) (subset_insert _ _)

end TopologyByExample.OpenProblems.Resolved.Radial
