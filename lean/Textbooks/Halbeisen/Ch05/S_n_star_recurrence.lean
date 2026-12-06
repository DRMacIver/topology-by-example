/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_recurrence: a recurrence for the count of repetition-free lists

The item records two elementary values of the counting function `n ↦ n*`: the value at zero is one, and for
positive `n` the value at `n` is `n` times the value at `n - 1`, plus one. Each fact becomes one theorem below,
stated about the glossary's `nStar` (the number of repetition-free lists over `Fin n`, as a natural number).

The recurrence is stated for positive `n` only. The book's expression `n - 1` needs `n ≥ 1` to lie in `ω`, so the
hypothesis `0 < n` is the book's own side condition and is not an added hypothesis. The Lean subtraction `n - 1`
is the natural-number subtraction, which agrees with the book's `n - 1` for `n ≥ 1`.

No degenerate-case hypothesis is added, and nothing from the item is deferred. The item omits its proof as
obvious; the proofs here count repetition-free lists by their first entry. A nonempty repetition-free list is
an entry `x` followed by a repetition-free list avoiding `x`, and the lists avoiding `x` over `n` entries are
counted by `(n - 1)*`, which gives the recurrence. The helper lemmas below are private.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Relabelling along an equivalence preserves the count of repetition-free lists. -/
private theorem recur_card_nodup_congr {α β : Type} (e : α ≃ β) :
    Nat.card {l : List α // l.Nodup} = Nat.card {l : List β // l.Nodup} :=
  Nat.card_congr
    { toFun := fun l => ⟨l.1.map e, List.Nodup.map e.injective l.2⟩
      invFun := fun l => ⟨l.1.map e.symm, List.Nodup.map e.symm.injective l.2⟩
      left_inv := fun l => Subtype.ext (by simp [List.map_map])
      right_inv := fun l => Subtype.ext (by simp [List.map_map]) }

/-- The count `nStar` of a finite type's repetition-free lists, read at its cardinality. -/
private theorem recur_nStar_eq_card (α : Type) [Fintype α] :
    nStar (Fintype.card α) = Nat.card {l : List α // l.Nodup} := by
  rw [nStar]
  exact recur_card_nodup_congr (Fintype.equivFin α).symm

/-- Lists avoiding a fixed entry form a finite type, being a subtype of the finite type of
repetition-free lists. -/
private instance recur_finite_avoid {α : Type} [Fintype α] (x : α) :
    Finite {l : List α // l.Nodup ∧ x ∉ l} :=
  Finite.of_injective
    (fun t : {l : List α // l.Nodup ∧ x ∉ l} => (⟨t.1, t.2.1⟩ : {l : List α // l.Nodup}))
    (fun _ _ h => Subtype.ext (congrArg (fun u : {l : List α // l.Nodup} => u.1) h))

/-- A list over `α` that avoids `x` is a list over the subtype of entries different from `x`. -/
private theorem recur_exists_map_val {α : Type} {x : α} :
    ∀ l : List α, x ∉ l → ∃ l' : List {y : α // y ≠ x}, l'.map Subtype.val = l
  | [], _ => ⟨[], rfl⟩
  | a :: t, h => by
    obtain ⟨t', ht'⟩ := recur_exists_map_val t (fun hm => h (List.mem_cons_of_mem a hm))
    have ha : a ≠ x := fun e => h (by simp [e])
    exact ⟨⟨a, ha⟩ :: t', by simp [ht']⟩

/-- Repetition-free lists avoiding `x` are counted by the subtype of the other entries. -/
private theorem recur_card_avoid {α : Type} (x : α) :
    Nat.card {l : List {y : α // y ≠ x} // l.Nodup} =
      Nat.card {l : List α // l.Nodup ∧ x ∉ l} := by
  let f : {l : List {y : α // y ≠ x} // l.Nodup} → {l : List α // l.Nodup ∧ x ∉ l} := fun l =>
    ⟨l.1.map Subtype.val, List.Nodup.map Subtype.val_injective l.2, fun hm => by
      obtain ⟨a, _, ha⟩ := List.mem_map.1 hm
      exact a.2 ha⟩
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨l1, _⟩ ⟨l2, _⟩ h
      exact Subtype.ext (List.map_injective_iff.2 Subtype.val_injective (congrArg Subtype.val h))
    · rintro ⟨l, hn, hx⟩
      obtain ⟨l', hl'⟩ := recur_exists_map_val l hx
      have hn' : (l'.map Subtype.val).Nodup := by rw [hl']; exact hn
      exact ⟨⟨l', List.Nodup.of_map Subtype.val hn'⟩, Subtype.ext hl'⟩
  exact Nat.card_eq_of_bijective f hf

/-- Splitting a repetition-free list by its first entry, with the rest avoiding that entry. -/
private def recur_split (α : Type) :
    {l : List α // l.Nodup} ≃ Option (Σ x : α, {l : List α // l.Nodup ∧ x ∉ l}) where
  toFun l := match l with
    | ⟨[], _⟩ => none
    | ⟨x :: t, h⟩ => some ⟨x, ⟨t, (List.nodup_cons.1 h).2, (List.nodup_cons.1 h).1⟩⟩
  invFun o := match o with
    | none => ⟨[], List.nodup_nil⟩
    | some ⟨x, t⟩ => ⟨x :: t.1, List.nodup_cons.2 ⟨t.2.2, t.2.1⟩⟩
  left_inv := by
    rintro ⟨_ | ⟨x, t⟩, h⟩ <;> rfl
  right_inv := by
    rintro (_ | ⟨x, t⟩) <;> rfl

/-- The count of repetition-free lists over `Fin (n + 1)` is `1 + (n + 1) · n*`. -/
private theorem recur_card_fin_succ (n : ℕ) :
    Nat.card {l : List (Fin (n + 1)) // l.Nodup} = 1 + (n + 1) * nStar n := by
  have key : ∀ x : Fin (n + 1),
      Nat.card {l : List (Fin (n + 1)) // l.Nodup ∧ x ∉ l} = nStar n := by
    intro x
    have hc : Fintype.card {y : Fin (n + 1) // y ≠ x} = n := by
      rw [Fintype.card_subtype, Finset.filter_ne', Finset.card_erase_of_mem (Finset.mem_univ x)]
      simp
    rw [← recur_card_avoid x, ← recur_nStar_eq_card, hc]
  rw [Nat.card_congr (recur_split (Fin (n + 1))), Finite.card_option, Nat.card_sigma]
  simp only [key, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]
  ring

/-- The count `(n + 1)*` satisfies the recurrence at `n + 1`. -/
private theorem recur_nStar_succ (n : ℕ) : nStar (n + 1) = (n + 1) * nStar n + 1 := by
  rw [nStar, recur_card_fin_succ]
  ring

private theorem recur_eq_nil_of_fin_zero : ∀ l : List (Fin 0), l = []
  | [] => rfl
  | a :: _ => a.elim0

/-- Halbeisen 5.S.n_star_recurrence. The count `0*` of repetition-free sequences built from no objects is one. -/
theorem nStar_zero : nStar 0 = 1 := by
  rw [nStar, Nat.card_eq_one_iff_unique]
  exact ⟨⟨fun a b => Subtype.ext ((recur_eq_nil_of_fin_zero a.1).trans
    (recur_eq_nil_of_fin_zero b.1).symm)⟩, ⟨⟨[], List.nodup_nil⟩⟩⟩

/-- Halbeisen 5.S.n_star_recurrence. For positive `n`, the count `n*` equals `n · (n - 1)* + 1`. -/
theorem nStar_recurrence (n : ℕ) (hn : 0 < n) : nStar n = n * nStar (n - 1) + 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Nat.add_sub_cancel, recur_nStar_succ]

end Halbeisen
