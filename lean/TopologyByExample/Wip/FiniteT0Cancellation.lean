/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Hom.Basic
public import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.Pi
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cancellation for finite orders

Count maps out of a finite set with arbitrary prescribed comparisons. Positive tests
multiply under products, so a common nonempty finite factor can be cancelled from
their counts. Subtracting one positive test at a time also handles prescribed failures
of comparisons. Taking all tests on the underlying set of the first order produces an
order embedding into the second, hence an isomorphism by cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset

variable {A B R T : Type*} [PartialOrder A] [PartialOrder B] [PartialOrder R]

private def passes (r : T × T → Prop) (s : Finset (T × T)) (f : T → A) : Prop :=
  (∀ p, r p → f p.1 ≤ f p.2) ∧ ∀ p ∈ s, ¬ f p.1 ≤ f p.2

private noncomputable def count (A : Type*) [PartialOrder A] (r : T × T → Prop)
    (s : Finset (T × T)) :=
  Nat.card {f : T → A // passes r s f}

private theorem count_prod (A R : Type*) [PartialOrder A] [PartialOrder R] (r : T × T → Prop) :
    count (A × R) r ∅ = count A r ∅ * count R r ∅ := by
  unfold count
  rw [← Nat.card_prod]
  apply Nat.card_congr
  exact {
    toFun := fun f ↦
      (⟨fun t ↦ (f.val t).1, fun p hp ↦ (f.property.1 p hp).1, by simp⟩,
       ⟨fun t ↦ (f.val t).2, fun p hp ↦ (f.property.1 p hp).2, by simp⟩)
    invFun := fun f ↦ ⟨fun t ↦ (f.1.val t, f.2.val t),
      fun p hp ↦ ⟨f.1.property.1 p hp, f.2.property.1 p hp⟩, by simp⟩
    left_inv := fun _ ↦ rfl
    right_inv := fun _ ↦ rfl }

private theorem count_iso (e : A ≃o B) (r : T × T → Prop) :
    count A r ∅ = count B r ∅ := by
  apply Nat.card_congr
  exact {
    toFun := fun f ↦ ⟨e ∘ f.val, fun p hp ↦ e.monotone (f.property.1 p hp), by simp⟩
    invFun := fun f ↦ ⟨e.symm ∘ f.val, fun p hp ↦ e.symm.monotone (f.property.1 p hp), by simp⟩
    left_inv := fun _ ↦ Subtype.ext (funext fun _ ↦ e.symm_apply_apply _)
    right_inv := fun _ ↦ Subtype.ext (funext fun _ ↦ e.apply_symm_apply _) }

private theorem count_split [Finite A] [Finite T] [DecidableEq T] (r : T × T → Prop)
    (s : Finset (T × T)) (p : T × T) :
    count A r s = count A (fun q ↦ r q ∨ q = p) s + count A r (insert p s) := by
  classical
  let test := fun f : T → A ↦ f p.1 ≤ f p.2
  let U := {f : T → A // passes r s f}
  have split := Nat.card_congr (Equiv.sumCompl (fun f : U ↦ test f.val)).symm
  rw [Nat.card_sum] at split
  refine split.trans (congrArg₂ (· + ·) ?_ ?_)
  · apply Nat.card_congr
    refine (Equiv.subtypeSubtypeEquivSubtypeInter (passes r s) test).trans
      (Equiv.subtypeEquivRight fun f ↦ ?_)
    constructor
    · rintro ⟨⟨h, hs⟩, t⟩
      exact ⟨fun q hq ↦ hq.elim (h q) (fun eq ↦ eq.symm ▸ t), hs⟩
    · exact fun h ↦ ⟨⟨fun q hq ↦ h.1 q (.inl hq), h.2⟩, h.1 p (.inr rfl)⟩
  · apply Nat.card_congr
    refine (Equiv.subtypeSubtypeEquivSubtypeInter (passes r s) (fun f ↦ ¬ test f)).trans
      (Equiv.subtypeEquivRight fun f ↦ ?_)
    simp only [passes, Finset.forall_mem_insert, test]
    exact ⟨fun h ↦ ⟨h.1.1, h.2, h.1.2⟩, fun h ↦ ⟨⟨h.1, h.2.2⟩, h.2.1⟩⟩

private theorem count_cancel [Finite A] [Finite B] [Finite R] [Nonempty R] [Finite T]
    (e : A × R ≃o B × R) (r : T × T → Prop) (s : Finset (T × T)) :
    count A r s = count B r s := by
  classical
  induction s using Finset.induction_on generalizing r with
  | empty =>
    have t := count_iso e r
    rw [count_prod, count_prod] at t
    obtain ⟨a⟩ : Nonempty R := inferInstance
    have : Nonempty {f : T → R // passes r ∅ f} :=
      ⟨fun _ ↦ a, fun _ _ ↦ le_rfl, by simp⟩
    exact Nat.eq_of_mul_eq_mul_right (show 0 < count R r ∅ from Nat.card_pos) t
  | @insert p s _ ih =>
    have t := ih r
    rw [count_split r s p, count_split (A := B) r s p, ih] at t
    exact Nat.add_left_cancel t

/-- A nonempty finite direct factor cancels from an isomorphism of finite orders.
The remaining orders may be empty or disconnected. -/
theorem finite_order_cancellation [Finite A] [Finite B] [Finite R] [Nonempty R]
    (e : A × R ≃o B × R) : Nonempty (A ≃o B) := by
  classical
  have card := Nat.card_congr e.toEquiv
  rw [Nat.card_prod, Nat.card_prod] at card
  have size := Nat.eq_of_mul_eq_mul_right (Nat.card_pos (α := R)) card
  let := Fintype.ofFinite A
  let r := fun p : A × A ↦ p.1 ≤ p.2
  let s := Finset.univ.filter fun p ↦ ¬ r p
  have : Nonempty {f : A → A // passes r s f} := by
    exact ⟨id, fun _ h ↦ h, fun _ h ↦ (Finset.mem_filter.mp h).2⟩
  have pos : 0 < count B r s := (count_cancel e r s) ▸ (show 0 < count A r s from Nat.card_pos)
  obtain ⟨f, hf⟩ := Nat.card_pos_iff.mp pos |>.1
  have refl (x y) : f x ≤ f y ↔ x ≤ y := by
    refine ⟨fun h ↦ ?_, hf.1 (x, y)⟩
    by_contra n
    exact hf.2 (x, y) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, n⟩) h
  have inj : Function.Injective f := fun x y h ↦
    le_antisymm ((refl x y).mp h.le) ((refl y x).mp h.ge)
  exact ⟨⟨Equiv.ofBijective f ((Nat.bijective_iff_injective_and_card f).mpr ⟨inj, size⟩),
    refl _ _⟩⟩

assert_standard_axioms finite_order_cancellation

end TopologyByExample.FinitePoset
