/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Characters
public import TopologyByExample.Forcing.RandomAutomorphisms.Events
import TopologyByExample.Forcing.FiniteNorm.Definable
import Mathlib.Data.List.GetD

/-!
# A map of sequences read from translations inside a transitive model

Let `f n` be a set of subsets of `d n`, for each natural number `n`. Let `Φ` be a map on the binary
sequences in a transitive model `N` which respects products and the unit and sends the finite
sequences to finite sequences, all modulo finite sets. Suppose that for each sequence `C` in `N`
and almost all `n` the translation by `C` changes the truth value of `r ∈ f n` by `Φ C n`, for
nine tenths of all `r`. If `d` and `f` belong to `N`, then `Φ` is induced by the function
`index d f` on the natural numbers, which depends only on `d` and `f`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Finset Filter

open scoped symmDiff

/-! ### Finite sequences as finite sets -/

section Finite

variable {k n : ℕ} {A : Set (Finset ℕ)}

/-- The set of the places of the digits one. -/
@[expose] def ones (r : Fin k → ZMod 2) : Finset ℕ :=
  (univ.filter fun i ↦ r i = 1).map Fin.valEmbedding

theorem mem_ones {r : Fin k → ZMod 2} {i : ℕ} : i ∈ ones r ↔ ∃ h : i < k, r ⟨i, h⟩ = 1 := by
  simp only [ones, Finset.mem_map, mem_filter, mem_univ, true_and, Fin.valEmbedding_apply]
  constructor
  · rintro ⟨j, h, rfl⟩
    exact ⟨j.isLt, h⟩
  · exact fun ⟨h, h'⟩ ↦ ⟨⟨i, h⟩, h', rfl⟩

private theorem zmod_cases : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide

private theorem ones_injective : Function.Injective (ones (k := k)) := by
  intro r s h
  funext i
  have h1 : r i = 1 ↔ s i = 1 := by
    have := Finset.ext_iff.mp h i
    simpa [mem_ones] using this
  rcases zmod_cases (r i) with h2 | h2 <;> rcases zmod_cases (s i) with h3 | h3 <;>
    simp_all

private theorem ones_add (r s : Fin k → ZMod 2) : ones (r + s) = ones r ∆ ones s := by
  ext i
  simp only [mem_symmDiff, mem_ones, Pi.add_apply]
  by_cases h : i < k
  · simp only [h, exists_true_left]
    generalize r ⟨i, h⟩ = a
    generalize s ⟨i, h⟩ = b
    revert a b
    decide
  · simp [h]

open scoped Classical in
/-- The indicator of a set of finite sets as a function of finite sequences. -/
@[expose] noncomputable def indicator (k : ℕ) (A : Set (Finset ℕ)) (r : Fin k → ZMod 2) : ZMod 2 :=
  if ones r ∈ A then 1 else 0

open scoped Classical in
/-- The numbers of the sets for which the translation by `s` does not change the membership in `A`
as prescribed by `b`. -/
private noncomputable def bad (k : ℕ) (A : Set (Finset ℕ)) (s : Finset ℕ) (b : Prop) : Finset ℕ :=
  (range (2 ^ k)).filter fun j ↦ ¬ (fs j ∆ (s ∩ range k) ∈ A ↔ ¬ (b ↔ fs j ∈ A))

private theorem mem_bad {s : Finset ℕ} {b : Prop} {j : ℕ} : j ∈ bad k A s b ↔
    j < 2 ^ k ∧ ¬ (fs j ∆ (s ∩ range k) ∈ A ↔ ¬ (b ↔ fs j ∈ A)) := by
  simp only [bad, mem_filter, mem_range]

private theorem card_bad {C : ℕ → ZMod 2} {s : Finset ℕ} (hs : ∀ i < k, i ∈ s ↔ C i = 1)
    (c : ZMod 2) :
    #{r | indicator k A (r + digits k C) ≠ c + indicator k A r} = #(bad k A s (c = 1)) := by
  classical
  have hs' : s ∩ range k = ones (digits k C) := by
    ext i
    simp only [mem_inter, mem_range, mem_ones, digits]
    exact ⟨fun h ↦ ⟨h.2, (hs i h.2).mp h.1⟩, fun ⟨h, h'⟩ ↦ ⟨(hs i h).mpr h', h⟩⟩
  have key (r : Fin k → ZMod 2) : indicator k A (r + digits k C) ≠ c + indicator k A r ↔
      ¬ (ones r ∆ (s ∩ range k) ∈ A ↔ ¬ (c = 1 ↔ ones r ∈ A)) := by
    rw [hs', ← ones_add, indicator, indicator]
    rcases zmod_cases c with rfl | rfl <;> by_cases h1 : ones (r + digits k C) ∈ A <;>
      by_cases h2 : ones r ∈ A <;> simp [h1, h2, CharTwo.add_self_eq_zero]
  refine card_bij (fun r _ ↦ code (ones r)) (fun r hr ↦ ?_) (fun r _ r' _ h ↦ ?_) fun j hj ↦ ?_
  · rw [mem_bad, fs_code]
    refine ⟨(lt_two_pow fun b hb ↦ ?_), (key r).mp (mem_filter.mp hr).2⟩
    rw [fs_code] at hb
    exact (mem_ones.mp hb).1
  · exact ones_injective (by rw [← fs_code (ones r), h, fs_code])
  · obtain ⟨hj1, hj2⟩ := mem_bad.mp hj
    have hlt (i : ℕ) (hi : i ∈ fs j) : i < k := by
      by_contra h
      have h1 := Nat.testBit_lt_two_pow (hj1.trans_le
        (Nat.pow_le_pow_right two_pos (not_lt.mp h)))
      rw [mem_fs, h1] at hi
      exact Bool.false_ne_true hi
    let r : Fin k → ZMod 2 := fun i ↦ if (i : ℕ) ∈ fs j then 1 else 0
    have hr : ones r = fs j := by
      ext i
      rw [mem_ones]
      constructor
      · rintro ⟨h, h'⟩
        by_contra h1
        simp only [r, h1, ite_false, zero_ne_one] at h'
      · exact fun h ↦ ⟨hlt i h, by simp only [r, h, ite_true]⟩
    refine ⟨r, mem_filter.mpr ⟨mem_univ _, (key r).mpr (hr ▸ hj2)⟩, ?_⟩
    rw [hr, code_fs]

private theorem good_iff {C : ℕ → ZMod 2} {s : Finset ℕ} (hs : ∀ i < k, i ∈ s ↔ C i = 1) :
    Good (indicator k A) 1 (digits k C) ↔
      10 * #(bad k A s True) ≤ 2 ^ k ∨ 10 * #(bad k A s False) ≤ 2 ^ k := by
  have h0 := card_bad (A := A) hs 0
  have h1 := card_bad (A := A) hs 1
  simp only [zero_ne_one] at h0 h1
  rw [Good, Fintype.card_fun, ZMod.card, Fintype.card_fin, one_mul]
  constructor
  · rintro ⟨c, hc⟩
    rcases zmod_cases c with rfl | rfl
    · exact .inr (h0 ▸ hc)
    · exact .inl (h1 ▸ hc)
  · rintro (h | h)
    exacts [⟨1, h1 ▸ h⟩, ⟨0, h0 ▸ h⟩]

/-- The sum of the digits over a finite set is a parity. -/
private theorem sum_eq_one_iff {c s : Finset ℕ} {C : ℕ → ZMod 2} (hs : ∀ i ∈ c, i ∈ s ↔ C i = 1) :
    ∑ i ∈ c, C i = 1 ↔ ∃ q, #(c ∩ s) = q + q + 1 := by
  classical
  have h1 : ∑ i ∈ c, C i = ∑ i ∈ c, if i ∈ s then 1 else 0 := sum_congr rfl fun i hi ↦ by
    by_cases h : i ∈ s
    · rw [ite_eq_left h, (hs i hi).mp h]
    · rw [ite_eq_right h]
      exact (zmod_cases (C i)).resolve_right fun h' ↦ h ((hs i hi).mpr h')
  rw [h1, sum_boole, filter_mem_eq_inter]
  have h2 : ((#(c ∩ s) : ℕ) : ZMod 2) = 1 ↔ Odd #(c ∩ s) := ZMod.natCast_eq_one_iff_odd
  rw [h2, Odd]
  exact exists_congr fun q ↦ by rw [two_mul]

end Finite

/-! ### Generic sequences in a transitive model -/

section Meets

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The binary sequences which belong to the model. -/
@[expose] def seqsIn (N : Set ZFSet.{u}) : Set (ℕ → ZMod 2) := {C | Real N {i | C i = 1}}

/-- The finite sequence of length `p.1` with the digits one at the places in `p.2`. -/
private def word (p : ℕ × Finset ℕ) : List (ZMod 2) :=
  (List.range p.1).map fun i ↦ if i ∈ p.2 then 1 else 0

private theorem word_length (p : ℕ × Finset ℕ) : (word p).length = p.1 := by simp [word]

private theorem word_getD {p : ℕ × Finset ℕ} {i : ℕ} (h : i < p.1) :
    (word p).getD i 0 = if i ∈ p.2 then 1 else 0 := by
  rw [List.getD_eq_getElem _ _ (by simpa [word] using h)]
  simp [word]

private theorem starts_word {p : ℕ × Finset ℕ} {C : ℕ → ZMod 2} :
    Starts (word p) C ↔ ∀ i < p.1, i ∈ p.2 ↔ C i = 1 := by
  rw [Starts, word_length]
  refine forall₂_congr fun i hi ↦ ?_
  rw [word_getD hi]
  rcases zmod_cases (C i) with h | h <;> by_cases h' : i ∈ p.2 <;> simp [h, h']

private theorem exists_word_eq (t : List (ZMod 2)) : ∃ p, t = word p := by
  classical
  refine ⟨(t.length, (range t.length).filter fun i ↦ t.getD i 0 = 1), ?_⟩
  refine List.ext_getElem (by rw [word_length]) fun i h1 h2 ↦ ?_
  rw [← List.getD_eq_getElem _ 0 h1, ← List.getD_eq_getElem _ 0 h2, word_getD h1]
  simp only [mem_filter, mem_range, h1, true_and]
  by_cases h : t.getD i 0 = 1
  · rw [ite_eq_left h]
    exact h
  · rw [ite_eq_right h]
    exact (zmod_cases _).resolve_right h

private theorem word_prefix {p q : ℕ × Finset ℕ} (h : word p <+: word q) :
    p.1 ≤ q.1 ∧ ∀ i < p.1, i ∈ p.2 ↔ i ∈ q.2 := by
  have h1 : p.1 ≤ q.1 := by simpa [word_length] using h.length_le
  refine ⟨h1, fun i hi ↦ ?_⟩
  obtain ⟨u, hu⟩ := h
  have h2 : (word p).getD i 0 = (word q).getD i 0 := by
    rw [← hu, List.getD_append _ _ _ _ (by rwa [word_length])]
  rw [word_getD hi, word_getD (hi.trans_le h1)] at h2
  by_cases h3 : i ∈ p.2 <;> by_cases h4 : i ∈ q.2 <;> simp_all

/-- The sequences in a transitive model meet the sequences of dense sets in the model. -/
private theorem meetsDense_seqsIn {U : ℕ → List (ZMod 2) → Prop}
    (hU : Real N {p : ℕ × ℕ × Finset ℕ | U p.1 (word p.2)}) : MeetsDense (seqsIn N) U := by
  intro hd
  let S (n : ℕ) (p : ℕ × Finset ℕ) : Set (ℕ × Finset ℕ) :=
    {q | (p.1 ≤ q.1 ∧ ∀ i, i < p.1 → (i ∈ p.2 ↔ i ∈ q.2)) ∧
      (n, q) ∈ {p : ℕ × ℕ × Finset ℕ | U p.1 (word p.2)}}
  have hS (n : ℕ) (p : ℕ × Finset ℕ) : (S n p).Nonempty := by
    obtain ⟨t, ht, hU⟩ := hd n (word p)
    obtain ⟨q, rfl⟩ := exists_word_eq t
    exact ⟨q, word_prefix ht, hU⟩
  let q (n : ℕ) : ℕ × Finset ℕ := Nat.rec (0, ∅) (fun n p ↦ least (S n p)) n
  have hq (n : ℕ) : q (n + 1) ∈ S n (q n) := least_mem (hS n (q n))
  have hqd {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ q (t ρ)) := by
    refine Term.natRec (s := fun n p _ ↦ least (S n p)) (.const _) (Term.least ?_) ht
    rdef
  have hmono {m n : ℕ} (hmn : m ≤ n) :
      (q m).1 ≤ (q n).1 ∧ ∀ i < (q m).1, i ∈ (q m).2 ↔ i ∈ (q n).2 := by
    induction n, hmn using Nat.le_induction with
    | base => exact ⟨le_rfl, fun _ _ ↦ Iff.rfl⟩
    | succ n _ ih =>
      exact ⟨ih.1.trans (hq n).1.1, fun i hi ↦
        (ih.2 i hi).trans ((hq n).1.2 i (hi.trans_le ih.1))⟩
  let B : Set ℕ := {i | ∃ n, i < (q n).1 ∧ i ∈ (q n).2}
  have hB : Real N B := STerm.real (.setOf (by rdef [hqd]))
  classical
  let C : ℕ → ZMod 2 := fun i ↦ if i ∈ B then 1 else 0
  have hC (i : ℕ) : C i = 1 ↔ i ∈ B := by by_cases h : i ∈ B <;> simp [C, h]
  refine ⟨C, ?_, fun n ↦ ⟨word (q (n + 1)), starts_word.mpr fun i hi ↦ ?_, (hq n).2⟩⟩
  · change Real N {i | C i = 1}
    simpa only [hC, Set.ofPred_mem_eq] using hB
  · rw [hC]
    refine ⟨fun h ↦ ⟨n + 1, hi, h⟩, fun ⟨m, hm, h⟩ ↦ ?_⟩
    rcases le_total (n + 1) m with h1 | h1
    · exact ((hmono h1).2 i hi).mpr h
    · exact ((hmono h1).2 i hm).mp h

end Meets

/-! ### The function -/

section Index

/-- The sums over `c` are the constants belonging to the translations of the set `f`. -/
private def IsChar (k : ℕ) (A : Set (Finset ℕ)) (c : Finset ℕ) : Prop :=
  ∀ s : Finset ℕ, 3 * #(bad k A s (∃ q, #(c ∩ s) = q + q + 1)) < 2 ^ k

/-- A finite set which agrees with a sequence below a bound. -/
private theorem exists_finset_eq (C : ℕ → ZMod 2) (m : ℕ) :
    ∃ s : Finset ℕ, ∀ i < m, i ∈ s ↔ C i = 1 := by
  classical
  exact ⟨(range m).filter fun i ↦ C i = 1, fun i hi ↦ by simp [hi]⟩

private theorem exists_seq_eq (s : Finset ℕ) : ∃ C : ℕ → ZMod 2, ∀ i, i ∈ s ↔ C i = 1 := by
  classical
  exact ⟨fun i ↦ if i ∈ s then 1 else 0, fun i ↦ by by_cases h : i ∈ s <;> simp [h]⟩

private theorem isChar_iff {k : ℕ} {A : Set (Finset ℕ)} {c : Finset ℕ} : IsChar k A c ↔
    ∀ C : ℕ → ZMod 2, 3 * #{r | indicator k A (r + digits k C) ≠ ∑ i ∈ c, C i + indicator k A r} <
      Fintype.card (Fin k → ZMod 2) := by
  rw [Fintype.card_fun, ZMod.card, Fintype.card_fin]
  have key (C : ℕ → ZMod 2) (s : Finset ℕ) (h1 : ∀ i < k, i ∈ s ↔ C i = 1)
      (h2 : ∀ i ∈ c, i ∈ s ↔ C i = 1) :
      #{r | indicator k A (r + digits k C) ≠ ∑ i ∈ c, C i + indicator k A r} =
        #(bad k A s (∃ q, #(c ∩ s) = q + q + 1)) := by
    rw [card_bad h1, sum_eq_one_iff h2]
  constructor
  · intro h C
    obtain ⟨s, hs⟩ := exists_finset_eq C (max k (c.sup id + 1))
    rw [key C s (fun i hi ↦ hs i (lt_max_of_lt_left hi)) fun i hi ↦
      hs i (lt_max_of_lt_right (Nat.lt_succ_of_le (le_sup (f := id) hi)))]
    exact h s
  · intro h s
    obtain ⟨C, hC⟩ := exists_seq_eq s
    rw [← key C s (fun i _ ↦ hC i) fun i _ ↦ hC i]
    exact h C

private theorem eq_of_card {k : ℕ} {g : (Fin k → ZMod 2) → ZMod 2} {v : Fin k → ZMod 2}
    {c c' : ZMod 2} (h : 10 * #{r | g (r + v) ≠ c + g r} ≤ Fintype.card (Fin k → ZMod 2))
    (h' : 3 * #{r | g (r + v) ≠ c' + g r} < Fintype.card (Fin k → ZMod 2)) : c = c' := by
  classical
  have h1 := card_union_le (univ.filter fun r ↦ g (r + v) ≠ c + g r)
    (univ.filter fun r ↦ g (r + v) ≠ c' + g r)
  obtain ⟨r, -, hr⟩ := exists_mem_notMem_of_card_lt_card (s := (univ.filter fun r ↦
    g (r + v) ≠ c + g r) ∪ univ.filter fun r ↦ g (r + v) ≠ c' + g r)
    (t := (univ : Finset (Fin k → ZMod 2))) (by rw [card_univ]; omega)
  simp only [mem_union, mem_filter, mem_univ, true_and, not_or, not_not] at hr
  exact add_right_cancel (hr.1.symm.trans hr.2)

/-- The function on the natural numbers read from the sets `f n`. -/
@[expose] noncomputable def index (d : ℕ → ℕ) (f : ℕ → Set (Finset ℕ)) (n : ℕ) : ℕ :=
  least {i | ∀ C : ℕ → ZMod 2, 3 * #{r | indicator (d n) (f n) (r + digits (d n) C) ≠
    C i + indicator (d n) (f n) r} < Fintype.card (Fin (d n) → ZMod 2)}

private theorem index_eq (d : ℕ → ℕ) (f : ℕ → Set (Finset ℕ)) (n : ℕ) :
    index d f n = least {i | IsChar (d n) (f n) {i}} := by
  simp only [index, isChar_iff, sum_singleton]

variable {N : Set ZFSet.{u}} [TransitiveModel N] {d : ℕ → ℕ} {f : ℕ → Set (Finset ℕ)}
  (hd : Real N {p : ℕ × ℕ | p.2 = d p.1}) (hf : Real N {p : ℕ × Finset ℕ | p.2 ∈ f p.1})

section Definable

variable {n : (ℕ → ZFSet.{u}) → ℕ} {s c : (ℕ → ZFSet.{u}) → Finset ℕ}
  {b : (ℕ → ZFSet.{u}) → Prop}

include hd hf

private theorem card_bad_def (hn : Term N n) (hs : Term N s) (hb : DefinablePred N b) :
    Term N (fun ρ ↦ #(bad (d (n ρ)) (f (n ρ)) (s ρ) (b ρ))) := by
  refine .finCard (.finset ?_)
  have hdn {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ d (n ρ)) := Term.app hd hn
  have hfn {n : (ℕ → ZFSet.{u}) → ℕ} {t : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term N n)
      (ht : Term N t) : DefinablePred N (fun ρ ↦ t ρ ∈ f (n ρ)) :=
    (Term.mem (.prodMk hn ht) (.const hf)).of_iff fun _ _ ↦ Iff.rfl
  have h1 : Term N (fun ρ ↦ fs (de ℕ (ρ 0)) ∆ (s (fun n ↦ ρ (n + 1)) ∩
      range (d (n fun n ↦ ρ (n + 1))))) := by
    refine .finset ?_
    have : DefinablePred N (fun ρ ↦ ¬ (de ℕ (ρ 0) ∈ fs (de ℕ (ρ 1)) ↔
        de ℕ (ρ 0) ∈ s (fun n ↦ ρ (n + 2)) ∧ de ℕ (ρ 0) < d (n fun n ↦ ρ (n + 2)))) := by
      rdef [hdn, hn, hs]
    refine this.of_iff fun ρ _ ↦ ?_
    rw [mem_symmDiff, mem_inter, mem_range]
    tauto
  simp only [mem_bad]
  rdef [hdn, hfn, h1, hn, hb]

private theorem isChar_def (hn : Term N n) (hc : Term N c) :
    DefinablePred N (fun ρ ↦ IsChar (d (n ρ)) (f (n ρ)) (c ρ)) := by
  have hdn {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ d (n ρ)) := Term.app hd hn
  have hi {s c : (ℕ → ZFSet.{u}) → Finset ℕ} (hs : Term N s) (hc : Term N c) :
      Term N (fun ρ ↦ #(c ρ ∩ s ρ)) := .finCard (.finset ((show DefinablePred N (fun ρ ↦
        de ℕ (ρ 0) ∈ c (fun n ↦ ρ (n + 1)) ∧ de ℕ (ρ 0) ∈ s (fun n ↦ ρ (n + 1))) by
          rdef [hs, hc]).of_iff fun _ _ ↦ mem_inter.symm))
  unfold IsChar
  rdef [hdn, hn, hc, hi, card_bad_def hd hf]

private theorem real_notUniform : Real N {p : ℕ × ℕ × Finset ℕ |
    NotUniform d (fun n ↦ indicator (d n) (f n)) p.1 (word p.2)} := by
  have hdn {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ d (n ρ)) := Term.app hd hn
  have h0 {n : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term N n)
      (hs : Term N s) : DefinablePred N (fun ρ ↦
        ¬ (10 * #(bad (d (n ρ)) (f (n ρ)) (s ρ) True) ≤ 2 ^ d (n ρ) ∨
          10 * #(bad (d (n ρ)) (f (n ρ)) (s ρ) False) ≤ 2 ^ d (n ρ))) := by
    rdef [hdn, card_bad_def hd hf, hn, hs]
  have h2 {k l : (ℕ → ZFSet.{u}) → ℕ} {t : (ℕ → ZFSet.{u}) → Finset ℕ} (hk : Term N k)
      (hl : Term N l) (ht : Term N t) : DefinablePred N (fun ρ ↦ ∃ n, k ρ ≤ n ∧ ∀ s : Finset ℕ,
      (∀ i, i < l ρ → (i ∈ t ρ ↔ i ∈ s)) → ¬ (10 * #(bad (d n) (f n) s True) ≤ 2 ^ d n ∨
        10 * #(bad (d n) (f n) s False) ≤ 2 ^ d n)) := by
    rdef [h0, hk, hl, ht]
  have h1 : Real N {p : ℕ × ℕ × Finset ℕ | ∃ n, p.1 ≤ n ∧ ∀ s : Finset ℕ,
      (∀ i, i < p.2.1 → (i ∈ p.2.2 ↔ i ∈ s)) → ¬ (10 * #(bad (d n) (f n) s True) ≤ 2 ^ d n ∨
        10 * #(bad (d n) (f n) s False) ≤ 2 ^ d n)} :=
    have hp : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    STerm.real (.setOf (h2 hp.fst hp.snd.fst hp.snd.snd))
  convert h1 using 3 with p
  refine exists_congr fun n ↦ and_congr_right fun _ ↦ ⟨fun h s hs ↦ ?_, fun h C hC ↦ ?_⟩
  · obtain ⟨C, hC⟩ := exists_seq_eq s
    exact (good_iff fun i _ ↦ hC i).not.mp
      (h C (starts_word.mpr fun i hi ↦ (hs i hi).trans (hC i)))
  · obtain ⟨s, hs⟩ := exists_finset_eq C (max p.2.1 (d n))
    exact (good_iff fun i hi ↦ hs i (lt_max_of_lt_right hi)).not.mpr
      (h s fun i hi ↦ (starts_word.mp hC i hi).trans (hs i (lt_max_of_lt_left hi)).symm)

omit hd hf in
private theorem real_notProduct {c : ℕ → Finset ℕ}
    (hcd : ∀ {n : (ℕ → ZFSet.{u}) → ℕ}, Term N n → Term N (fun ρ ↦ c (n ρ))) :
    Real N {p : ℕ × ℕ × Finset ℕ | NotProduct c p.1 (word p.2)} := by
  classical
  let e (n : ℕ) (s : Finset ℕ) : Finset ℕ := (c n).filter fun i ↦ i + i ∈ s
  let o (n : ℕ) (s : Finset ℕ) : Finset ℕ := (c n).filter fun i ↦ i + i + 1 ∈ s
  let m (n : ℕ) (s : Finset ℕ) : Finset ℕ := (c n).filter fun i ↦ i + i ∈ s ∧ i + i + 1 ∈ s
  have he {n : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term N n)
      (hs : Term N s) : Term N (fun ρ ↦ #(e (n ρ) (s ρ))) := .finCard (.finset (by
    simp only [e, mem_filter]
    rdef [hcd, hn, hs]))
  have ho {n : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term N n)
      (hs : Term N s) : Term N (fun ρ ↦ #(o (n ρ) (s ρ))) := .finCard (.finset (by
    simp only [o, mem_filter]
    rdef [hcd, hn, hs]))
  have hm {n : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term N n)
      (hs : Term N s) : Term N (fun ρ ↦ #(m (n ρ) (s ρ))) := .finCard (.finset (by
    simp only [m, mem_filter]
    rdef [hcd, hn, hs]))
  have h0 {n : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term N n)
      (hs : Term N s) : DefinablePred N (fun ρ ↦ ¬ ((∃ q, #(m (n ρ) (s ρ)) = q + q + 1) ↔
        (∃ q, #(e (n ρ) (s ρ)) = q + q + 1) ∧ ∃ q, #(o (n ρ) (s ρ)) = q + q + 1)) := by
    have hm := hm hn hs
    have he := he hn hs
    have ho := ho hn hs
    clear_value m e o
    rdef [he, ho, hm]
  have h2 {k l : (ℕ → ZFSet.{u}) → ℕ} {t : (ℕ → ZFSet.{u}) → Finset ℕ} (hk : Term N k)
      (hl : Term N l) (ht : Term N t) : DefinablePred N (fun ρ ↦ ∃ n, k ρ ≤ n ∧ ∀ s : Finset ℕ,
      (∀ i, i < l ρ → (i ∈ t ρ ↔ i ∈ s)) → ¬ ((∃ q, #(m n s) = q + q + 1) ↔
        (∃ q, #(e n s) = q + q + 1) ∧ ∃ q, #(o n s) = q + q + 1)) := by
    rdef [h0, hk, hl, ht]
  have h1 : Real N {p : ℕ × ℕ × Finset ℕ | ∃ n, p.1 ≤ n ∧ ∀ s : Finset ℕ,
      (∀ i, i < p.2.1 → (i ∈ p.2.2 ↔ i ∈ s)) → ¬ ((∃ q, #(m n s) = q + q + 1) ↔
        (∃ q, #(e n s) = q + q + 1) ∧ ∃ q, #(o n s) = q + q + 1)} :=
    have hp : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    STerm.real (.setOf (h2 hp.fst hp.snd.fst hp.snd.snd))
  have key {n : ℕ} {s : Finset ℕ} {C : ℕ → ZMod 2}
      (hs : ∀ i ∈ c n, (i + i ∈ s ↔ C (i + i) = 1) ∧ (i + i + 1 ∈ s ↔ C (i + i + 1) = 1)) :
      ∑ i ∈ c n, (evens C * odds C) i ≠ (∑ i ∈ c n, evens C i) * ∑ i ∈ c n, odds C i ↔
        ¬ ((∃ q, #(m n s) = q + q + 1) ↔
          (∃ q, #(e n s) = q + q + 1) ∧ ∃ q, #(o n s) = q + q + 1) := by
    have hsum {S : Finset ℕ} {D : ℕ → ZMod 2} (hS : ∀ i ∈ c n, i ∈ S ↔ D i = 1)
        (hSc : S ⊆ c n) : ∑ i ∈ c n, D i = 1 ↔ ∃ q, #S = q + q + 1 := by
      rw [sum_eq_one_iff hS, inter_eq_right.mpr hSc]
    have hmul1 : ∀ x y : ZMod 2, x * y = 1 ↔ x = 1 ∧ y = 1 := by decide
    have hne : ∀ x y z : ZMod 2, x ≠ y * z ↔ ¬ (x = 1 ↔ y = 1 ∧ z = 1) := by decide
    rw [hne, ← hsum (S := m n s) (fun i hi ↦ ?_) (filter_subset _ _),
      ← hsum (S := e n s) (fun i hi ↦ ?_) (filter_subset _ _),
      ← hsum (S := o n s) (fun i hi ↦ ?_) (filter_subset _ _)]
    · simp only [o, mem_filter, hi, true_and, odds, two_mul, (hs i hi).2]
    · simp only [e, mem_filter, hi, true_and, evens, two_mul, (hs i hi).1]
    · simp only [m, mem_filter, hi, true_and, Pi.mul_apply, hmul1, evens, odds, two_mul,
        (hs i hi).1, (hs i hi).2]
  convert h1 using 3 with p
  refine exists_congr fun n ↦ and_congr_right fun _ ↦ ⟨fun h s hs ↦ ?_, fun h C hC ↦ ?_⟩
  · obtain ⟨C, hC⟩ := exists_seq_eq s
    exact (key fun i _ ↦ ⟨hC _, hC _⟩).mp
      (h C (starts_word.mpr fun i hi ↦ (hs i hi).trans (hC i)))
  · obtain ⟨s, hs⟩ := exists_finset_eq C (max p.2.1 (2 * (c n).sup id + 2))
    have hb (i : ℕ) (hi : i ∈ c n) : i ≤ (c n).sup id := le_sup (f := id) hi
    exact (key fun i hi ↦ ⟨hs _ (lt_max_of_lt_right (by have := hb i hi; omega)),
      hs _ (lt_max_of_lt_right (by have := hb i hi; omega))⟩).mpr
      (h s fun i hi ↦ (starts_word.mp hC i hi).trans (hs i (lt_max_of_lt_left hi)).symm)

/-- The function `index d f` belongs to each transitive model containing `d` and `f`. -/
theorem real_index : Real N {p : ℕ × ℕ | p.2 = index d f p.1} := by
  have hs : Term N (fun ρ : ℕ → ZFSet.{u} ↦ ({de ℕ (ρ 0)} : Finset ℕ)) := by
    have : Term N (fun ρ : ℕ → ZFSet.{u} ↦ insert (de ℕ (ρ 0)) (∅ : Finset ℕ)) := by rdef
    exact this
  have h : Term N (fun ρ : ℕ → ZFSet.{u} ↦ index d f (de (ℕ × ℕ) (ρ 0)).1) := by
    simp only [index_eq]
    refine Term.least (.setOf ?_)
    exact isChar_def hd hf (by rdef) hs
  exact STerm.real (.setOf (by rdef [h]))

end Definable

include hd hf

/-- **A map induced by a function.** A map which respects products and the unit and which gives the
constants belonging to translations is induced by a function on the natural numbers. -/
theorem eventually_eq_index (Φ : (ℕ → ZMod 2) → ℕ → ZMod 2)
    (hΦ : ∀ C ∈ seqsIn N, ∀ᶠ n in atTop, 10 * #{r | indicator (d n) (f n) (r + digits (d n) C) ≠
      Φ C n + indicator (d n) (f n) r} ≤ Fintype.card (Fin (d n) → ZMod 2))
    (hone : ∀ᶠ n in atTop, Φ 1 n = 1) (hsingle : ∀ m, ∀ᶠ n in atTop, Φ (Pi.single m 1) n = 0)
    (hmul : ∀ C ∈ seqsIn N, ∀ D ∈ seqsIn N, ∀ᶠ n in atTop, Φ (C * D) n = Φ C n * Φ D n) :
    ∀ C ∈ seqsIn N, ∀ᶠ n in atTop, Φ C n = C (index d f n) := by
  classical
  have hdn {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ d (n ρ)) := Term.app hd hn
  have hmem {C : ℕ → ZMod 2} {B : Set ℕ} (hB : Real N B) (h : ∀ i, C i = 1 ↔ i ∈ B) :
      C ∈ seqsIn N := by
    change Real N {i | C i = 1}
    simpa only [h, Set.ofPred_mem_eq] using hB
  have hfinite (s : Finset ℕ) : Real N {i | i ∈ s} := STerm.real (.setOf (by rdef))
  -- the finite sets given by the characters
  have hU := real_notUniform hd hf
  obtain ⟨N₀, c₀, hc₀⟩ := exists_characters (meetsDense_seqsIn hU)
    (fun C ⟨k, hk⟩ ↦ by
      obtain ⟨s, hs⟩ := exists_finset_eq C k
      refine hmem (hfinite (s ∩ range k)) fun i ↦ ?_
      rw [Set.mem_ofPred_eq, mem_inter, mem_range]
      constructor
      · intro h
        have : i < k := by
          by_contra h'
          rw [hk i (not_lt.mp h')] at h
          exact zero_ne_one h
        exact ⟨(hs i this).mpr h, this⟩
      · exact fun h ↦ (hs i h.2).mp h.1)
    fun C hC ↦ (hΦ C hC).mono fun n hn ↦ ⟨Φ C n, by rwa [one_mul]⟩
  let c (n : ℕ) : Finset ℕ := least {c | IsChar (d n) (f n) c}
  have hc {n : ℕ} (hn : N₀ ≤ n) : IsChar (d n) (f n) (c n) :=
    least_mem (S := {c | IsChar (d n) (f n) c}) ⟨c₀ n, isChar_iff.mpr (hc₀ n hn)⟩
  have hcd {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ c (n ρ)) :=
    Term.least (.setOf (isChar_def hd hf hn.shift (.ofDef (.var 0))))
  have hΦc : ∀ C ∈ seqsIn N, ∀ᶠ n in atTop, Φ C n = ∑ i ∈ c n, C i := fun C hC ↦ by
    filter_upwards [hΦ C hC, eventually_ge_atTop N₀] with n h1 h2
    exact eq_of_card h1 (isChar_iff.mp (hc h2) C)
  -- they have one element
  have hP := real_notProduct hcd
  have hsub {C : ℕ → ZMod 2} (hC : C ∈ seqsIn N) : Real N {i | C i = 1} := hC
  have hcard := eventually_card_eq_one (meetsDense_seqsIn hP)
    (hmem (B := Set.univ) (STerm.real (.setOf (by
      have : DefinablePred N (fun _ : ℕ → ZFSet.{u} ↦ True) := .prop' _
      exact this))) fun i ↦ by simp)
    (fun m ↦ hmem (hfinite {m}) fun i ↦ by
      rw [Set.mem_ofPred_eq, mem_singleton, Pi.single_apply]
      by_cases h : i = m <;> simp [h])
    (fun C hC ↦ by
      have h1 : Real N {i | i + i ∈ {i | C i = 1}} := by
        have := hsub hC
        exact STerm.real (.setOf (by rdef))
      exact hmem h1 fun i ↦ by simp [evens, two_mul])
    (fun C hC ↦ by
      have h1 : Real N {i | i + i + 1 ∈ {i | C i = 1}} := by
        have := hsub hC
        exact STerm.real (.setOf (by rdef))
      exact hmem h1 fun i ↦ by simp [odds, two_mul])
    (fun C hC D hD ↦ by
      have h1 : Real N ({i | C i = 1} ∩ {i | D i = 1}) :=
        STerm.real (.inter (.const (hsub hC)) (.const (hsub hD)))
      have hmul1 : ∀ x y : ZMod 2, x * y = 1 ↔ x = 1 ∧ y = 1 := by decide
      exact hmem h1 fun i ↦ hmul1 _ _)
    Φ hΦc hone hsingle hmul
  intro C hC
  filter_upwards [hΦ C hC, hcard, eventually_ge_atTop N₀] with n h1 h2 h3
  obtain ⟨i, hi⟩ := card_eq_one.mp h2
  refine eq_of_card h1 ?_
  have h4 : IsChar (d n) (f n) {index d f n} := by
    rw [index_eq]
    exact least_mem (S := {i | IsChar (d n) (f n) {i}}) ⟨i, (hi ▸ hc h3 : IsChar (d n) (f n) {i})⟩
  simpa only [sum_singleton] using isChar_iff.mp h4 C

end Index

end TopologyByExample.RandomAutomorphisms
