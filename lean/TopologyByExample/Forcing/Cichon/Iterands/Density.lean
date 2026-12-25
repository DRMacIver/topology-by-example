/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Iterands.Stem
import Mathlib.Data.Finset.Lattice.Fold

/-!
# Extending a stem in the presence of finitely many guards

After deciding the guards' next entries we can choose a slalom stage containing
all the values, or an integer strictly above all of them. Each extra entry
increases the room for new guards in the localization order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation.Stem

variable {B : Type u} [CompleteBooleanAlgebra B] {i : Fin 4} {s : Set (RealName B)}

namespace Label

/-- Simultaneously decide the values at one coordinate of finitely many names. -/
theorem decide_guards (r : Finset s) (n : ℕ) :
    (⨆ φ : s → ℕ, ⨅ x ∈ r, (x.val n).val (φ x)) = ⊤ := by
  classical
  induction r using Finset.induction_on with
  | empty => exact top_unique (le_iSup_of_le (fun _ => 0) (by simp))
  | @insert x r hx ih =>
    apply top_unique
    rw [← top_inf_eq ⊤]
    conv_lhs => lhs; rw [← (x.val n).total]
    conv_lhs => rhs; rw [← ih]
    rw [iSup_inf_eq]
    refine iSup_le fun j => ?_
    rw [inf_iSup_eq]
    refine iSup_le fun φ => le_iSup_of_le (Function.update φ x j) ?_
    refine le_iInf₂ fun y hy => ?_
    rcases Finset.mem_insert.mp hy with rfl | h
    · rw [Function.update_self]
      exact inf_le_left
    · rw [Function.update_of_ne (show y ≠ x by rintro rfl; exact hx h)]
      exact inf_le_of_right_le (iInf₂_le y h)

theorem can_extend (a : Label i s) (φ : s → ℕ) :
    ∃ j, ∀ x ∈ a.guards, accepts i a.stem.length (φ x) j := by
  by_cases hi : i = 0
  · have hcard : (a.guards.image φ).card ≤ a.stem.length + 1 :=
      Finset.card_image_le.trans ((a.width hi).trans (Nat.le_succ _))
    obtain ⟨j, hj⟩ := slalom_onto _ ⟨a.guards.image φ, hcard⟩
    refine ⟨j, fun x hx => ?_⟩
    rw [accepts, ite_eq_left hi, hj]
    exact Finset.mem_image_of_mem φ hx
  · refine ⟨a.guards.sup φ + 1, fun x hx => ?_⟩
    have h : φ x < a.guards.sup φ + 1 := Nat.lt_succ_of_le (Finset.le_sup hx)
    rw [accepts, ite_eq_right hi]
    split
    · exact h.le
    · exact h.ne

/-- Append one entry, keeping every guard. -/
def append (a : Label i s) (j : ℕ) : Label i s where
  stem := a.stem ++ [j]
  guards := a.guards
  width hi := (a.width hi).trans (List.prefix_append _ _).length_le

theorem append_length (a : Label i s) (j : ℕ) :
    (a.append j).stem.length = a.stem.length + 1 := by
  simp only [append, List.length_append, List.length_singleton]

theorem append_entry (a : Label i s) (j : ℕ) :
    (a.append j).entry a.stem.length = j := by
  have hn : a.stem.length < (a.append j).stem.length := by rw [append_length]; omega
  rw [entry, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hn, Option.getD_some]
  simp only [append, List.getElem_append_right le_rfl, Nat.sub_self, List.getElem_cons_zero]

theorem dense_append (a : Label i s) : (⨆ j, (a.append j).compare a) = ⊤ := by
  apply top_unique
  rw [← decide_guards a.guards a.stem.length]
  refine iSup_le fun φ => ?_
  obtain ⟨j, hj⟩ := a.can_extend φ
  refine le_iSup_of_le j (le_compare ⟨List.prefix_append _ _, Finset.Subset.refl _⟩ ?_)
  intro n hn hn' x hx
  rw [append_length] at hn'
  obtain rfl : n = a.stem.length := by omega
  rw [append_entry]
  exact le_iSup₂_of_le (φ x) (hj x hx) (iInf₂_le x hx)

theorem dense_long (a : Label i s) (n : ℕ) :
    (⨆ b : Label i s, ⨆ _ : b.guards = a.guards ∧ n ≤ b.stem.length, b.compare a) = ⊤ := by
  induction n with
  | zero => exact top_unique (le_iSup₂_of_le a ⟨rfl, Nat.zero_le _⟩
      ((step i s).refl a).ge)
  | succ n ih =>
    apply top_unique
    rw [← ih]
    refine iSup₂_le fun b hb => ?_
    rw [← top_inf_eq (b.compare a), ← b.dense_append, iSup_inf_eq]
    exact iSup_le fun j => le_iSup₂_of_le (b.append j)
      ⟨hb.1, (b.append_length j).symm ▸ Nat.succ_le_succ hb.2⟩ (trans _ _ _)

/-- A ground class of labels meeting every cone with truth value one. -/
def Dense (D : Label i s → Prop) : Prop := ∀ a, (⨆ b, ⨆ _ : D b, b.compare a) = ⊤

theorem dense_of_long {D : Label i s → Prop}
    (h : ∀ a : Label i s, ∃ n : ℕ, ∀ b : Label i s,
      b.guards = a.guards → n ≤ b.stem.length → ∃ c, D c ∧ c.compare b = ⊤) : Dense D := by
  intro a
  obtain ⟨n, hn⟩ := h a
  apply top_unique
  rw [← a.dense_long n]
  refine iSup₂_le fun b hb => ?_
  obtain ⟨c, hc, hcb⟩ := hn b hb.1 hb.2
  refine le_iSup₂_of_le c hc ?_
  rw [← top_inf_eq (b.compare a), ← hcb]
  exact trans _ _ _

theorem dense_length (i : Fin 4) (s : Set (RealName B)) (n : ℕ) :
    Dense (fun a : Label i s => n < a.stem.length) :=
  dense_of_long fun _ => ⟨n + 1, fun b _ hb => ⟨b, hb, (step i s).refl b⟩⟩

theorem dense_guard (i : Fin 4) (x : s) : Dense (fun a : Label i s => x ∈ a.guards) := by
  classical
  refine dense_of_long fun a => ⟨a.guards.card + 1, fun b hb hn => ?_⟩
  have h : (insert x b.guards).card ≤ b.stem.length := by
    rw [hb]
    exact (Finset.card_insert_le _ _).trans hn
  exact ⟨⟨b.stem, insert x b.guards, fun _ => h⟩, Finset.mem_insert_self _ _,
    compare_of_same_stem rfl (Finset.subset_insert _ _)⟩

end Label

end TopologyByExample.Forcing.Preparation.Stem
