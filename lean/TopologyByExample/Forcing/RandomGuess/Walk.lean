/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Forcing.RandomGuess.Tree

/-!
# Walks through a light set

Let the exceptions of a condition for the coding forcing lie in a light set `E` from some level on.
We add to `E` the least missing string of each length. The new set is light, and from every
sufficiently long node one can walk through the condition so that all new terms belong to this set.
At each step we take the least possible term. So the walk is unique and arithmetical in the
condition and the light set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable
open scoped ENNReal

variable {𝒱 𝒩 : Set (Set ℕ)} {ι : Type*} {x : ι → ℕ → Bool} {Y : Set ι} {T : Set Seq}
  {E : Set Str} {r s t t' : Seq} {v w : Str} {m n : ℕ}

/-- The set with the least missing string of each length. -/
def plus (E : Set Str) : Set Str :=
  {v | v ∈ E ∨ ∀ w : Str, w.length = v.length → encode w < encode v → w ∈ E}

/-- The new set contains the old one. -/
theorem subset_plus (E : Set Str) : E ⊆ plus E := fun _ h ↦ .inl h

/-- If one string of a given length is missing, then a missing string is added. -/
theorem exists_plus (hv : v ∉ E) : ∃ w ∈ plus E, w ∉ E ∧ w.length = v.length := by
  classical
  have h : ∃ m, ∃ w, encode w = m ∧ w ∉ E ∧ w.length = v.length := ⟨_, v, rfl, hv, rfl⟩
  obtain ⟨w, h1, h2, h3⟩ := Nat.find_spec h
  refine ⟨w, .inr fun u hu hl ↦ ?_, h2, h3⟩
  by_contra hE
  exact Nat.find_min h (h1 ▸ hl) ⟨u, rfl, hE, hu.trans h3⟩

/-- The new set is arithmetical in the old one. -/
theorem ar_plus {α : Type*} [Primcodable α] (h𝒩 : ArithClosed 𝒩) {E : α → Set Str}
    (hE : Ar 𝒩 fun p : α × Str ↦ p.2 ∈ E p.1) : Ar 𝒩 fun p : α × Str ↦ p.2 ∈ plus (E p.1) := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : α × Str → Prop, Ar 𝒩 Q ∧ ∀ a v, v ∈ E a ↔ Q (a, v) :=
    ⟨_, hE, fun _ _ ↦ Iff.rfl⟩
  simp only [plus, Set.mem_ofPred_eq, h]
  arith h𝒩 [hQ]

/-- The new set is light. -/
theorem weight_plus (hE : weight E ≠ ∞) : weight (plus E) ≠ ∞ := by
  let A (k : ℕ) : Set Str := {v | v ∈ plus E ∧ v ∉ E ∧ v.length = k}
  have hA (k : ℕ) : weight (A k) ≤ 2⁻¹ ^ k := by
    by_cases h : ∃ v, v ∈ A k
    · obtain ⟨v, hv⟩ := h
      have : A k ⊆ {v} := by
        intro w hw
        have h1 := hv.1.resolve_left hv.2.1
        have h2 := hw.1.resolve_left hw.2.1
        rcases lt_trichotomy (encode v) (encode w) with h | h | h
        · exact absurd (h2 v (hv.2.2.trans hw.2.2.symm) h) hv.2.1
        · exact (encode_injective h).symm
        · exact absurd (h1 w (hw.2.2.trans hv.2.2.symm) h) hw.2.1
      exact (weight_mono this).trans (by rw [weight_singleton, hv.2.2])
    · have : A k ⊆ ∅ := fun v hv ↦ h ⟨v, hv⟩
      exact (weight_mono this).trans (by simp [weight])
  have h1 : plus E ⊆ E ∪ ⋃ k, A k := fun v hv ↦ by
    by_cases h : v ∈ E
    · exact .inl h
    · exact .inr (Set.mem_iUnion.mpr ⟨_, hv, h, rfl⟩)
  refine ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨hE, ?_⟩)
    ((weight_mono h1).trans (weight_union_le _ _))
  refine ne_top_of_le_ne_top (b := ∑' k : ℕ, 2⁻¹ ^ k) ?_
    ((weight_iUnion_le _).trans (tsum_le_tsum hA))
  rw [ENNReal.tsum_geometric, ENNReal.one_sub_inv_two]
  simp

/-- The set with the least missing strings is light. -/
theorem Small.plus (h𝒱 : ArithClosed 𝒱) (h : Small 𝒱 E) : Small 𝒱 (plus E) := by
  refine ⟨?_, weight_plus h.2⟩
  have h1 : Ar 𝒱 fun p : ℕ × Str ↦ p.2 ∈ E := h.1.comp h𝒱 .snd
  exact (ar_plus h𝒱 (E := fun _ : ℕ ↦ E) h1).comp h𝒱 (f := fun v ↦ (0, v))
    (Primrec.pair (.const 0) .id)

/-- The term `v` is the least successor of the node `t` in the set. -/
def Next (T : Set Seq) (E : Set Str) (t : Seq) (v : Str) : Prop :=
  t ++ [v] ∈ T ∧ v ∈ plus E ∧ ∀ w : Str, encode w < encode v → ¬ (t ++ [w] ∈ T ∧ w ∈ plus E)

/-- The node `t` is reached from `s` by least successors in the set. -/
def IsWalk (T : Set Seq) (E : Set Str) (s t : Seq) : Prop :=
  s <+: t ∧ ∀ (r : Seq) (v : Str), s <+: r → r ++ [v] <+: t → Next T E r v

/-- Least successors are unique. -/
theorem Next.unique (h : Next T E t v) (h' : Next T E t w) : v = w := by
  rcases lt_trichotomy (encode v) (encode w) with h1 | h1 | h1
  · exact absurd ⟨h.1, h.2.1⟩ (h'.2.2 _ h1)
  · exact encode_injective h1
  · exact absurd ⟨h'.1, h'.2.1⟩ (h.2.2 _ h1)

/-- Long nodes have successors in the set. -/
theorem IsCond.exists_next (h : IsCond 𝒱 x Y T) (hE : Within T E n) (ht : t ∈ T)
    (hn : n ≤ t.length) : ∃ v, Next T E t v := by
  classical
  suffices ∃ v, t ++ [v] ∈ T ∧ v ∈ plus E by
    have h' : ∃ m, ∃ v, encode v = m ∧ t ++ [v] ∈ T ∧ v ∈ plus E :=
      let ⟨v, hv⟩ := this
      ⟨_, v, rfl, hv⟩
    obtain ⟨v, h1, h2, h3⟩ := Nat.find_spec h'
    exact ⟨v, h2, h3, fun w hw hw' ↦ Nat.find_min h' (h1 ▸ hw) ⟨w, rfl, hw'⟩⟩
  obtain ⟨v, hv⟩ : ∃ v, t ++ [v] ∈ T := by
    obtain ⟨u, -, ⟨r, rfl⟩, hb⟩ := h.big t ht
    cases r with
    | nil =>
      obtain ⟨v, -, -, hv, -⟩ := hb
      exact ⟨v, by simpa using hv⟩
    | cons v r =>
      obtain ⟨w, -, -, hw, -⟩ := hb
      refine ⟨v, ?_⟩
      clear hn ht
      have h1 (l : Seq) : t ++ [v] ++ l ∈ T → t ++ [v] ∈ T := by
        induction l using List.reverseRecOn with
        | nil => simp
        | append_singleton l a ih =>
          intro hl
          exact ih (h.tree _ a (by simpa using hl)).1
      exact h1 (r ++ [w]) (by simpa using hw)
  by_cases hb : Big T t
  · by_cases hvE : v ∈ E
    · exact ⟨v, hv, .inl hvE⟩
    · obtain ⟨w, h1, h2, h3⟩ := exists_plus hvE
      refine ⟨w, ?_, h1⟩
      by_contra hw
      exact h2 ((hE t ht hn w).2 hb (h3.trans (h.tree t v hv).2) hw)
  · exact ⟨v, hv, .inl ((hE t ht hn v).1 hb hv)⟩

/-- Walks of a given length exist. -/
theorem IsCond.exists_walk (h : IsCond 𝒱 x Y T) (hE : Within T E n) (hs : s ∈ T)
    (hn : n ≤ s.length) (hm : s.length ≤ m) : ∃ t ∈ T, IsWalk T E s t ∧ t.length = m := by
  induction m, hm using Nat.le_induction with
  | base =>
    refine ⟨s, hs, ⟨List.prefix_rfl, fun r v h1 h2 ↦ ?_⟩, rfl⟩
    have h3 := h1.length_le
    have h4 := h2.length_le
    simp only [List.length_append, List.length_singleton] at h4
    omega
  | succ m hm ih =>
    obtain ⟨t, ht, ⟨h1, h2⟩, rfl⟩ := ih
    obtain ⟨v, hv⟩ := h.exists_next hE ht (by omega)
    refine ⟨t ++ [v], hv.1, ⟨h1.trans (List.prefix_append ..), fun r w h3 h4 ↦ ?_⟩, by simp⟩
    rcases List.prefix_concat_iff.mp h4 with h5 | h5
    · obtain ⟨rfl, h6⟩ := List.append_inj' h5 rfl
      obtain rfl : w = v := by simpa using h6
      exact hv
    · exact h2 r w h3 h5

/-- Walks from the same node are comparable. -/
theorem IsWalk.prefix (h : IsWalk T E s t) (h' : IsWalk T E s t') (hl : t.length ≤ t'.length) :
    t <+: t' := by
  induction t using List.reverseRecOn with
  | nil => exact List.nil_prefix
  | append_singleton r v ih =>
    rcases List.prefix_concat_iff.mp h.1 with h1 | h1
    · exact h1 ▸ h'.1
    · simp only [List.length_append, List.length_singleton] at hl
      have h2 := ih ⟨h1, fun q w h3 h4 ↦ h.2 q w h3 (h4.trans (List.prefix_append ..))⟩ (by omega)
      obtain ⟨_ | ⟨w, l⟩, rfl⟩ := h2
      · simp at hl
      · have h3 : r ++ [w] <+: r ++ w :: l := ⟨l, by simp⟩
        rw [(h.2 r v h1 List.prefix_rfl).unique (h'.2 r w h1 h3)]
        exact h3

/-- Walks of the same length from the same node are equal. -/
theorem IsWalk.unique (h : IsWalk T E s t) (h' : IsWalk T E s t') (hl : t.length = t'.length) :
    t = t' := (h.prefix h' hl.le).eq_of_length hl

/-- The terms of a walk belong to the set. -/
theorem IsWalk.term (h : IsWalk T E s t) (hm : s.length ≤ m) (hv : t[m]? = some v) :
    v ∈ plus E := by
  obtain ⟨hl, rfl⟩ := List.getElem?_eq_some_iff.mp hv
  have h1 : t.take m ++ [t[m]] <+: t := by
    rw [← List.take_succ_eq_append_getElem hl]
    exact List.take_prefix ..
  exact (h.2 _ _ (List.prefix_of_prefix_length_le h.1 (List.take_prefix ..)
    (by simp; omega)) h1).2.1

/-- Walks are arithmetical in the condition and the light set. -/
theorem ar_walk {α : Type*} [Primcodable α] (h𝒩 : ArithClosed 𝒩) {T : α → Set Seq}
    {E : α → Set Str} (hT : Ar 𝒩 fun p : α × Seq ↦ p.2 ∈ T p.1)
    (hE : Ar 𝒩 fun p : α × Str ↦ p.2 ∈ E p.1) :
    Ar 𝒩 fun p : α × Seq × Seq ↦ IsWalk (T p.1) (E p.1) p.2.1 p.2.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : α × Seq → Prop, Ar 𝒩 Q ∧ ∀ a v, v ∈ T a ↔ Q (a, v) :=
    ⟨_, hT, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨P, hP, h'⟩ : ∃ Q : α × Str → Prop, Ar 𝒩 Q ∧ ∀ a v, v ∈ plus (E a) ↔ Q (a, v) :=
    ⟨_, ar_plus h𝒩 hE, fun _ _ ↦ Iff.rfl⟩
  simp only [IsWalk, Next, h, h']
  arith h𝒩 [hQ, hP]

end TopologyByExample.Forcing.RandomGuess
