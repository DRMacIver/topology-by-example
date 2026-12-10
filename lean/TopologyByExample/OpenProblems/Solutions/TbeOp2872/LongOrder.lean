/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Algebra.Order.Group.OrderIso

/-!
# A transitive linear order with different cofinality and coinitiality

The lexicographic sum of copies of the rationals along the countable ordinals has countable
initial segments, and each countable subset is bounded above.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2872

private abbrev Long := OmegaOne ×ₗ ℚ

private lemma count_initial (b : Long) : Countable (Iio b) := by
  have := (OmegaOne.countable_Iic (ofLex b).1).to_subtype
  let f (x : Iio b) : (Iic (ofLex b).1) × ℚ :=
    (⟨(ofLex x.val).1, Prod.Lex.monotone_fst_ofLex x.prop.le⟩, (ofLex x.val).2)
  apply Function.Injective.countable (f := f)
  intro x y h
  apply Subtype.ext
  have h₂ := congrArg (fun z : (Iic (ofLex b).1) × ℚ => z.2) h
  exact ofLex.injective (Prod.ext (congrArg (fun z => z.1.val) h) h₂)

private def extendInitial {A : Type*} [LinearOrder A] (b : A) (e : Iio b ≃o Iio b) :
    A ≃o A := by
  classical
  let f := Equiv.Perm.ofSubtype e.toEquiv
  refine StrictMono.orderIsoOfRightInverse f ?_ f.symm f.apply_symm_apply
  intro x y h
  dsimp only [f]
  by_cases hx : x ∈ Iio b
  · rw [Equiv.Perm.ofSubtype_apply_of_mem _ hx]
    by_cases hy : y ∈ Iio b
    · rw [Equiv.Perm.ofSubtype_apply_of_mem _ hy]
      exact e.strictMono h
    · rw [Equiv.Perm.ofSubtype_apply_of_not_mem _ hy]
      exact (e ⟨x, hx⟩).prop.trans_le (not_lt.mp hy)
  · have hy : y ∉ Iio b := fun hy => hx (h.trans hy)
    rw [Equiv.Perm.ofSubtype_apply_of_not_mem _ hx, Equiv.Perm.ofSubtype_apply_of_not_mem _ hy]
    exact h

private lemma long_transitive (x y : Long) : ∃ e : Long ≃o Long, e x = y := by
  classical
  obtain ⟨b, hb⟩ := exists_gt (max x y)
  have hx : x ∈ Iio b := (le_max_left ..).trans_lt hb
  have hy : y ∈ Iio b := (le_max_right ..).trans_lt hb
  have := count_initial b
  have : Nonempty (Iio b) := ⟨⟨x, hx⟩⟩
  let i := (Order.iso_of_countable_dense (Iio b) ℚ).some
  let v := i ⟨y, hy⟩ - i ⟨x, hx⟩
  let e := i.trans ((OrderIso.addRight v).trans i.symm)
  refine ⟨extendInitial b e, ?_⟩
  change Equiv.Perm.ofSubtype e.toEquiv x = y
  rw [Equiv.Perm.ofSubtype_apply_of_mem _ hx]
  have he : e ⟨x, hx⟩ = ⟨y, hy⟩ := by
    apply i.injective
    simp [e, v]
  exact congrArg Subtype.val he

/-- A point-transitive linear order with a countable coinitial subset in which every
countable subset is strictly bounded above. -/
theorem exists_asymmetric_order :
    ∃ (L : Type) (_ : LinearOrder L), Nonempty L ∧
      (∀ x y : L, ∃ e : L ≃o L, e x = y) ∧
      (∃ C : Set L, C.Countable ∧ ∀ x : L, ∃ c ∈ C, c ≤ x) ∧
      ∀ S : Set L, S.Countable → ∃ x : L, ∀ s ∈ S, s < x := by
  refine ⟨Long, inferInstance, inferInstance, long_transitive, ?_, ?_⟩
  · let f (q : ℚ) : Long := toLex (⊥, q)
    refine ⟨range f, countable_range _, fun x => ⟨f (ofLex x).2, mem_range_self _, ?_⟩⟩
    exact Prod.Lex.toLex_le_toLex'.mpr ⟨bot_le, fun _ => le_rfl⟩
  · intro S hS
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hS.image fun x => (ofLex x).1)
    obtain ⟨b, hb⟩ := exists_gt a
    exact ⟨toLex (b, 0), fun s hs => Prod.Lex.lt_iff.mpr <|
      Or.inl ((ha (mem_image_of_mem _ hs)).trans_lt hb)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2872
