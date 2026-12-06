/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_periodic_mod_q: the numbers n* are periodic modulo q

The item is a remark in the main text about the numbers `n*`. For a positive integer `q` and every natural number `n`,
the numbers `n*` and `(n + q)*` are congruent modulo `q`. In particular, if `q` divides `n*`, then `q` divides `(n + q)*`.
The glossary's `nStar : ℕ → ℕ` is the counting function of `n*`, so each claim is stated about `nStar` with `q` a positive
natural number (the book's hypothesis `q > 0`). The two claims are stated as two theorems; the second is the
"in particular" clause. No degenerate-case hypothesis is added.

The proof rests on a recurrence. Splitting a repetition-free list over an `(n + 1)`-element set by its first entry
gives `(n + 1)* = 1 + (n + 1) · n*`: the empty list, or a first entry (`n + 1` choices) followed by a repetition-free
list over the remaining `n` elements. Reducing this recurrence modulo `q` gives `q* ≡ 1`, and an induction on `n`
then transports the congruence from `0` to every shift by `q`. The second claim follows from the first.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Repetition-free lists and the first-entry splitting -/

/-- The cardinality of the repetition-free lists over a finite type is unchanged by a bijection of the type. -/
private theorem card_nodup_congr {α β : Type} [Fintype α] [Fintype β] (e : α ≃ β) :
    Fintype.card {l : List α // l.Nodup} = Fintype.card {l : List β // l.Nodup} := by
  refine Fintype.card_congr
    { toFun := fun l => ⟨l.1.map e, l.2.map e.injective⟩
      invFun := fun l => ⟨l.1.map e.symm, l.2.map e.symm.injective⟩
      left_inv := fun l => Subtype.ext (by simp [List.map_map])
      right_inv := fun l => Subtype.ext (by simp [List.map_map]) }

/-- The elements of a list over `α` different from `a`, as elements of `{x // x ≠ a}`. -/
private def pmapSub {α : Type} {a : α} (t : List α) (H : ∀ x ∈ t, x ≠ a) : List {x : α // x ≠ a} :=
  t.pmap (fun x (hx : x ≠ a) => (⟨x, hx⟩ : {y : α // y ≠ a})) H

/-- A repetition-free list stays repetition-free after `pmapSub`. -/
private theorem nodup_pmapSub {α : Type} {a : α} (t : List α) (H : ∀ x ∈ t, x ≠ a) (ht : t.Nodup) :
    (pmapSub t H).Nodup :=
  List.Nodup.pmap (fun _ _ _ _ hab => congrArg Subtype.val hab) ht

/-- Splitting a repetition-free list by its first entry `a`: the empty list, or `a` together with a
repetition-free list over the elements different from `a`. -/
private def nodupSplit {α : Type} [DecidableEq α] :
    {l : List α // l.Nodup} → Option (Σ a : α, {l : List {x : α // x ≠ a} // l.Nodup})
  | ⟨[], _⟩ => none
  | ⟨a :: t, h⟩ =>
    some ⟨a, ⟨pmapSub t (fun _ hx hxa => (List.nodup_cons.mp h).1 (hxa ▸ hx)),
      nodup_pmapSub t _ (List.nodup_cons.mp h).2⟩⟩

/-- The inverse of `nodupSplit`: prepend the first entry to the tail. -/
private def nodupJoin {α : Type} :
    Option (Σ a : α, {l : List {x : α // x ≠ a} // l.Nodup}) → {l : List α // l.Nodup}
  | none => ⟨[], List.nodup_nil⟩
  | some ⟨a, t⟩ =>
    ⟨a :: t.1.map Subtype.val, List.nodup_cons.mpr
      ⟨fun hmem => by
        obtain ⟨x, _, hx⟩ := List.mem_map.mp hmem
        exact x.2 hx,
       t.2.map Subtype.val_injective⟩⟩

/-- Taking the elements of `pmapSub t H` back to `α` recovers `t`. -/
private theorem map_val_pmapSub {α : Type} {a : α} :
    ∀ (t : List α) (H : ∀ x ∈ t, x ≠ a), (pmapSub t H).map Subtype.val = t
  | [], _ => rfl
  | x :: t, H => by
    have ih := map_val_pmapSub t (fun y hy => H y (List.mem_cons_of_mem _ hy))
    simp only [pmapSub, List.pmap, List.map_cons] at ih ⊢
    rw [ih]

/-- Taking the elements of `s` back to `pmapSub` recovers `s`. -/
private theorem pmapSub_map_val {α : Type} {a : α} :
    ∀ (s : List {x : α // x ≠ a}) (H : ∀ x ∈ s.map Subtype.val, x ≠ a),
      pmapSub (s.map Subtype.val) H = s
  | [], _ => rfl
  | x :: s, H => by
    have ih := pmapSub_map_val s (fun y hy => H y (List.mem_cons_of_mem _ hy))
    simp only [pmapSub, List.map_cons, List.pmap] at ih ⊢
    rw [ih]

private def nodupEquiv {α : Type} [DecidableEq α] :
    {l : List α // l.Nodup} ≃ Option (Σ a : α, {l : List {x : α // x ≠ a} // l.Nodup}) where
  toFun := nodupSplit
  invFun := nodupJoin
  left_inv := by
    rintro ⟨_ | ⟨a, t⟩, h⟩
    · rfl
    · simp only [nodupSplit, nodupJoin, map_val_pmapSub]
  right_inv := by
    rintro (_ | ⟨a, t, ht⟩)
    · rfl
    · simp only [nodupSplit, nodupJoin, pmapSub_map_val]

/-- The cardinality of repetition-free lists over `α`: the empty list, or a first entry `a` followed by
a repetition-free list over the other elements. -/
private theorem card_nodup_split {α : Type} [Fintype α] [DecidableEq α] :
    Fintype.card {l : List α // l.Nodup} =
      1 + ∑ a : α, Fintype.card {l : List {x : α // x ≠ a} // l.Nodup} := by
  rw [Fintype.card_congr nodupEquiv, Fintype.card_option, Fintype.card_sigma]
  omega

/-- The recurrence for the number of repetition-free lists over `Fin (n + 1)`. -/
private theorem card_nodup_fin_succ (n : ℕ) :
    Fintype.card {l : List (Fin (n + 1)) // l.Nodup} =
      1 + (n + 1) * Fintype.card {l : List (Fin n) // l.Nodup} := by
  rw [card_nodup_split]
  congr 1
  have h : ∀ a : Fin (n + 1),
      Fintype.card {l : List {x : Fin (n + 1) // x ≠ a} // l.Nodup} =
        Fintype.card {l : List (Fin n) // l.Nodup} := by
    intro a
    have hcard : Fintype.card {x : Fin (n + 1) // x ≠ a} = n := by
      simp [Fintype.card_subtype_compl]
    exact card_nodup_congr (Fintype.equivFinOfCardEq hcard)
  simp only [h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]

/-- The number `n*` as the cardinality of repetition-free lists over `Fin n`. -/
private theorem nStar_eq_card (n : ℕ) :
    nStar n = Fintype.card {l : List (Fin n) // l.Nodup} := by
  rw [nStar, Nat.card_eq_fintype_card]

/-- The recurrence `(n + 1)* = 1 + (n + 1) · n*`. -/
private theorem nStar_succ (n : ℕ) : nStar (n + 1) = 1 + (n + 1) * nStar n := by
  rw [nStar_eq_card, nStar_eq_card]
  exact card_nodup_fin_succ n

/-- The base value `0* = 1`: the only repetition-free list over the empty type is the empty list. -/
private theorem nStar_zero : nStar 0 = 1 := by
  rw [nStar_eq_card]
  refine Fintype.card_eq_one_iff.mpr ⟨⟨[], List.nodup_nil⟩, ?_⟩
  rintro ⟨l, _⟩
  apply Subtype.ext
  cases l with
  | nil => rfl
  | cons a _ => exact a.elim0

/-- Halbeisen 5.S.n_star_periodic_mod_q. For a positive integer `q` and every `n`, the numbers
`n*` and `(n + q)*` are congruent modulo `q`. -/
theorem nStar_modEq_nStar_add (q : ℕ) (hq : 0 < q) (n : ℕ) :
    Nat.ModEq q (nStar n) (nStar (n + q)) := by
  obtain ⟨m, rfl⟩ : ∃ m, q = m + 1 := ⟨q - 1, by omega⟩
  -- `(m + 1)* ≡ 1` modulo `m + 1`, by the recurrence.
  have hbase : nStar (m + 1) ≡ 1 [MOD m + 1] := by
    rw [nStar_succ]
    unfold Nat.ModEq
    simp [Nat.add_mul_mod_self_left]
  -- Shifting by `q` preserves the congruence, by induction on `n`.
  have key : ∀ k : ℕ, Nat.ModEq (m + 1) (nStar (k + (m + 1))) (nStar k) := by
    intro k
    induction k with
    | zero =>
      rw [zero_add, nStar_zero]
      exact hbase
    | succ k ih =>
      have hc : k + (m + 1) + 1 ≡ k + 1 [MOD m + 1] := by
        rw [show k + (m + 1) + 1 = (k + 1) + (m + 1) by ring]
        exact Nat.add_modEq_right
      have hstep : nStar (k + 1 + (m + 1)) = nStar (k + (m + 1) + 1) := by
        congr 1
        ring
      rw [hstep, nStar_succ, nStar_succ]
      exact (hc.mul ih).add_left 1
  exact (key n).symm

/-- Halbeisen 5.S.n_star_periodic_mod_q (the "in particular" clause). For a positive integer `q`
and every `n`, if `q` divides `n*`, then `q` divides `(n + q)*`. -/
theorem dvd_nStar_add_of_dvd_nStar (q : ℕ) (hq : 0 < q) (n : ℕ) (h : q ∣ nStar n) :
    q ∣ nStar (n + q) := by
  have h1 := nStar_modEq_nStar_add q hq n
  exact Nat.modEq_zero_iff_dvd.mp (h1.symm.trans (Nat.modEq_zero_iff_dvd.mpr h))

end Halbeisen
