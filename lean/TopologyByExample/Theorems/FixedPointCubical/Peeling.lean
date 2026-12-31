/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Matrices
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Card

/-!
# Degree counting for a family of pairs

If every element of a finite set determines two other labels and every
label occurs, having fewer pairs than labels forces a single occurrence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set Function

namespace Squares

variable {E F : Type*} [Finite E] [Finite F]

omit [Finite F] in
theorem peel_pairs (I : E → F → Prop) (two : ∀ e, ∃ a b, ∀ f, I e f ↔ f = a ∨ f = b)
    (hit : ∀ f, ∃ e, I e f) (h : Nat.card E < Nat.card F) :
    ∃ f e, I e f ∧ ∀ d, I d f → d = e := by
  classical
  by_contra hn
  have hsel (f) : ∃ u : Bool → E, Injective u ∧ ∀ b, I (u b) f := by
    obtain ⟨e, he⟩ := hit f
    have hh : ¬∀ d, I d f → d = e := fun hh ↦ hn ⟨f, e, he, hh⟩
    obtain ⟨d, hd, hne⟩ := not_forall.mp hh |>.imp fun _ h ↦ not_imp.mp h
    refine ⟨fun b ↦ if b then d else e, ?_, ?_⟩
    · rintro (_ | _) (_ | _) <;> simp [hne, Ne.symm hne]
    · rintro (_ | _) <;> assumption
  choose u hu hu' using hsel
  choose a b ha using two
  let v (x : F × Bool) := (u x.1 x.2, decide (x.1 = a (u x.1 x.2)))
  have hi : Injective v := by
    rintro ⟨f, i⟩ ⟨g, j⟩ he
    have e : u f i = u g j := congrArg Prod.fst he
    have e' : decide (f = a (u f i)) = decide (g = a (u g j)) := congrArg Prod.snd he
    have ef := (ha _ _).mp (hu' f i)
    have eg := (ha _ _).mp (hu' g j)
    rw [e] at e' ef
    have efg : f = g := by
      by_cases hf : f = a (u g j)
      · have hg : g = a (u g j) := of_decide_eq_true (e'.symm.trans (decide_eq_true hf))
        exact hf.trans hg.symm
      have hg : g ≠ a (u g j) := by simpa [hf] using e'.symm
      exact (ef.resolve_left hf).trans (eg.resolve_left hg).symm
    subst g
    rw [hu f e]
  have h' := Nat.card_le_card_of_injective v hi
  rw [Nat.card_prod, Nat.card_prod] at h'
  exact (not_le.mpr (Nat.mul_lt_mul_of_pos_right h Nat.card_pos)) h'

theorem card_of_missing (v : (E → Bit) → (F → Bit)) (hi : Injective v)
    (hn : ¬Surjective v) : Nat.card E < Nat.card F := by
  let := Fintype.ofFinite (E → Bit)
  let := Fintype.ofFinite (F → Bit)
  have h := Fintype.card_lt_of_injective_not_surjective v hi hn
  rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, Nat.card_fun, Nat.card_fun] at h
  by_contra! h'
  exact h.not_ge (Nat.pow_le_pow_right Nat.card_pos h')

end Squares

end TopologyByExample.FixedPointIndex.Cubical
