/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Simultaneous limit points below ω₃

For ω₂ unbounded sets, arbitrarily far up ω₃ there are common limits.
A strictly increasing ω₁-sequence of such points supplies a limit of
cofinality ω₁. These are the closure facts used in the projection
argument for guessing clubs.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section
open Set Cardinal Order
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTests

/-- The ordinals below ω₃, represented in universe zero. -/
def Big : Type := (succ (succ (aleph 1))).ord.ToType

noncomputable instance : LinearOrder Big :=
  inferInstanceAs (LinearOrder (succ (succ (aleph 1))).ord.ToType)

instance : WellFoundedLT Big :=
  inferInstanceAs (WellFoundedLT (succ (succ (aleph 1))).ord.ToType)

noncomputable instance : OrderBot Big where
  bot := Ordinal.ToType.mk ⟨0, ord_pos.mpr (bot_lt_succ _)⟩
  bot_le x := by
    let m : Set.Iio (succ (succ (aleph 1))).ord ≃o Big := Ordinal.ToType.mk
    exact m.le_symm_apply.1 (show (0 : Ordinal) ≤ (m.symm x : Ordinal) from bot_le)

noncomputable instance : ConditionallyCompleteLinearOrderBot Big :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot Big

namespace Guess

/-- The stages of the descending sequence of clubs. -/
abbrev Stage : Type := (succ (aleph 1)).ord.ToType

private theorem small_bound {A B : Type} [LinearOrder B] (h : #A < Order.cof B)
    (f : A → B) : ∃ b, ∀ a, f a < b := by
  have hn : ¬IsCofinal (range f) := fun hc ↦
    h.not_ge ((Order.cof_le hc).trans mk_range_le)
  obtain ⟨b, hb⟩ := not_isCofinal_iff.mp hn
  exact ⟨b, fun a ↦ hb _ (mem_range_self a)⟩

private theorem omega_one_card : #OmegaOne = aleph 1 := by
  change #(ω₁ : Ordinal.{0}).ToType = aleph 1
  rw [mk_toType, Ordinal.card_omega]

theorem bound_stage (f : OmegaOne → Stage) : ∃ j, ∀ i, f i < j := by
  refine small_bound ?_ f
  rw [omega_one_card, Ordinal.cof_toType, (isRegular_succ (aleph0_le_aleph 1)).cof_ord]
  exact lt_succ _

theorem bound_big {A : Type} (ha : #A ≤ #Stage) (f : A → Big) : ∃ b, ∀ a, f a < b := by
  refine small_bound (ha.trans_lt ?_) f
  change #(succ (aleph 1)).ord.ToType < Order.cof (succ (succ (aleph 1))).ord.ToType
  rw [mk_ord_toType, Ordinal.cof_toType,
    (isRegular_succ ((aleph0_le_aleph 1).trans (le_succ _))).cof_ord]
  exact lt_succ _

instance : NoMaxOrder Big where
  exists_gt a := by
    obtain ⟨b, hb⟩ := bound_big (A := Stage) le_rfl (fun _ ↦ a)
    obtain ⟨j, _⟩ := bound_stage (fun _ ↦
      Ordinal.ToType.mk ⟨0, ord_pos.mpr (bot_lt_succ _)⟩)
    exact ⟨b, hb j⟩

private theorem small_one : #OmegaOne ≤ #Stage := by
  rw [omega_one_card, mk_ord_toType]
  exact le_succ _

/-- A strictly increasing ladder of length ω₁ with limit d. -/
def Ladder (d : Big) (s : OmegaOne → Big) : Prop :=
  StrictMono s ∧ (∀ i, s i < d) ∧ ∀ x < d, ∃ i, x < s i

/-- A is unbounded in ω₃. -/
def High (A : Set Big) : Prop := ∀ a, ∃ b ∈ A, a < b

/-- A accumulates from below at y. -/
def Hit (A : Set Big) (y : Big) : Prop := ∀ x < y, ∃ z ∈ A, x < z ∧ z < y

private theorem next_common (A : Stage → Set Big) (h : ∀ i, High (A i)) (b : Big) :
    ∃ y, b < y ∧ ∀ i, Hit (A i) y := by
  choose a ha hb using fun x i ↦ h i x
  choose g hg using fun x ↦ bound_big le_rfl (a x)
  let v : ℕ → Big := Nat.rec b (fun _ x ↦ g x)
  have inc (n : ℕ) (i : Stage) : a (v n) i < v (n + 1) := hg (v n) i
  have hv : BddAbove (range v) := by
    have hn : #ℕ ≤ #Stage := by
      rw [mk_nat, mk_ord_toType]
      exact (aleph0_le_aleph 1).trans (le_succ _)
    obtain ⟨c, hc⟩ := bound_big hn v
    exact ⟨c, by rintro _ ⟨n, rfl⟩; exact (hc n).le⟩
  have ht (n : ℕ) (i : Stage) : a (v n) i < sSup (range v) :=
    (inc n i).trans_le (le_csSup hv (mem_range_self (n+1)))
  let j : Stage := Ordinal.ToType.mk ⟨0, ord_pos.mpr (bot_lt_succ _)⟩
  refine ⟨_, (hb (v 0) j).trans (ht 0 j), ?_⟩
  intro i x hx
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := exists_lt_of_lt_csSup (range_nonempty v) hx
  exact ⟨_, ha (v n) i, hn.trans (hb _ i), ht n i⟩

theorem common (A : Stage → Set Big) (h : ∀ i, High (A i)) :
    ∃ (d : Big) (s : OmegaOne → Big), Ladder d s ∧ ∀ k i, Hit (A i) (s k) := by
  let step (j : OmegaOne) (F : ∀ i, i < j → Big) : Big :=
    (next_common A h (bound_big ((mk_subtype_le (· < j)).trans small_one)
      (fun i ↦ F i i.property)).choose).choose
  let s := wellFounded_lt.fix (C := fun _ : OmegaOne ↦ Big) step
  have eq (j) : s j = step j (fun i _ ↦ s i) := wellFounded_lt.fix_eq step j
  have inc : StrictMono s := by
    intro i j hij
    rw [eq j]
    exact ((bound_big ((mk_subtype_le (· < j)).trans small_one)
      (fun k ↦ s k)).choose_spec ⟨i, hij⟩).trans (next_common A h _).choose_spec.1
  obtain ⟨b, hb⟩ := bound_big small_one s
  have hs : BddAbove (range s) := ⟨b, by rintro _ ⟨i, rfl⟩; exact (hb i).le⟩
  refine ⟨sSup (range s), s, ⟨inc, ?_, ?_⟩, ?_⟩
  · intro i
    obtain ⟨j, hij⟩ := exists_gt i
    exact (inc hij).trans_le (le_csSup hs (mem_range_self _))
  · intro x hx
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := exists_lt_of_lt_csSup (range_nonempty s) hx
    exact ⟨i, hi⟩
  · intro k i
    rw [eq k]
    exact (next_common A h _).choose_spec.2 i

end Guess
end TopologyByExample.OpenProblems.Resolved.OrdinalTests
