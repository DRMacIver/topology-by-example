/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.SharpPrelim

/-!
# The open colouring behind the selector dichotomy

For pairs `p = (g, A)` and `q = (h, B)` in `(ℕ → P(ℕ)) × P(ℕ)` (with the product of Cantor
topologies), `diffSet p q` is the set of `m ∈ A ∩ B` with `g m ≠ h m`. We code "`diffSet p q`
has at least `selN n` elements" by countably many open sets `selV F n k ⊆ F × F` (for any
`F ⊆ (ℕ → P(ℕ)) × P(ℕ)`): the code `k` is a list of triples `(l, k', b)` with distinct `l`,
of length `selN n`, and a pair lies in `selV F n k` when, for each triple, `l` lies in both
second coordinates and `k'` witnesses `g l ≠ h l` in the direction prescribed by `b` (or the
same with `p` and `q` swapped). The sets are open, symmetric and irreflexive, their unions over
`k` decrease in `n`, and a pair lies in some `selV F n k` iff `diffSet` has `selN n` elements.

This is the coding of the proof of Proposition 3.7 of B. De Bondt, I. Farah, A. Vignati,
*Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint), with our own
choice of codes and of the function `selN`; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- The places where two selectors disagree inside their common domain. -/
def diffSet (p q : (ℕ → Set ℕ) × Set ℕ) : Set ℕ := {m | m ∈ p.2 ∧ m ∈ q.2 ∧ p.1 m ≠ q.1 m}

/-- `diffSet` is symmetric. -/
lemma diffSet_comm (p q : (ℕ → Set ℕ) × Set ℕ) : diffSet p q = diffSet q p := by
  ext m
  simp only [diffSet, mem_ofPred_eq]
  exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h2, h1, Ne.symm h3⟩, fun ⟨h1, h2, h3⟩ => ⟨h2, h1, Ne.symm h3⟩⟩

/-- The number of disagreements coded at level `n`. -/
def selN (n : ℕ) : ℕ := n + 2 * 4 ^ n + 2 ^ n + 1

/-- `selN` is monotone. -/
lemma selN_mono {m n : ℕ} (h : m ≤ n) : selN m ≤ selN n := by
  unfold selN
  have h1 : 4 ^ m ≤ 4 ^ n := Nat.pow_le_pow_right (by norm_num) h
  have h2 : 2 ^ m ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) h
  omega

/-- The list of triples coded by `k`. -/
def selList (k : ℕ) : List (ℕ × ℕ × Bool) := (Encodable.decode k).getD []

/-- Decoding the code of a list gives the list back. -/
lemma selList_encode (L : List (ℕ × ℕ × Bool)) : selList (Encodable.encode L) = L := by
  simp [selList, Encodable.encodek]

/-- For every triple `(l, k', b)` of `L`, `l` lies in both domains and `k'` lies in exactly one
of `p.1 l` and `q.1 l`, namely in `p.1 l` iff `b`. -/
def selW (L : List (ℕ × ℕ × Bool)) (p q : (ℕ → Set ℕ) × Set ℕ) : Prop :=
  ∀ e ∈ L, e.1 ∈ p.2 ∧ e.1 ∈ q.2 ∧ (e.2.1 ∈ p.1 e.1 ↔ e.2.2 = true) ∧
    (e.2.1 ∈ q.1 e.1 ↔ e.2.2 = false)

/-- The domains listed in a witness list lie in `diffSet`. -/
lemma mem_diffSet_of_selW {L : List (ℕ × ℕ × Bool)} {p q : (ℕ → Set ℕ) × Set ℕ}
    (h : selW L p q) {e : ℕ × ℕ × Bool} (he : e ∈ L) : e.1 ∈ diffSet p q := by
  obtain ⟨h1, h2, h3, h4⟩ := h e he
  refine ⟨h1, h2, fun heq => ?_⟩
  rw [heq] at h3
  cases e.2.2 <;> simp_all

/-- The open sets `V n k` of the selector colouring, on a subspace `F`. -/
def selV (F : Set ((ℕ → Set ℕ) × Set ℕ)) (n k : ℕ) : Set (F × F) :=
  {pq | (selList k).length = selN n ∧ ((selList k).map Prod.fst).Nodup ∧
    (selW (selList k) pq.1.val pq.2.val ∨ selW (selList k) pq.2.val pq.1.val)}

variable (F : Set ((ℕ → Set ℕ) × Set ℕ))

/-- The domains in a coded list form a subset of `diffSet` of size `selN n`. -/
lemma selV_finset {n k : ℕ} {pq : F × F} (h : pq ∈ selV F n k) :
    (↑((selList k).map Prod.fst).toFinset : Set ℕ) ⊆ diffSet pq.1.val pq.2.val ∧
      ((selList k).map Prod.fst).toFinset.card = selN n := by
  classical
  obtain ⟨hlen, hnd, hW⟩ := h
  refine ⟨fun l hl => ?_, ?_⟩
  · simp only [Finset.mem_coe, List.mem_toFinset, List.mem_map] at hl
    obtain ⟨e, he, rfl⟩ := hl
    rcases hW with hW | hW
    · exact mem_diffSet_of_selW hW he
    · rw [diffSet_comm]
      exact mem_diffSet_of_selW hW he
  · rw [List.toFinset_card_of_nodup hnd, List.length_map, hlen]

/-- A subset of `diffSet` of size at least `selN n` yields a code at level `n`. -/
lemma exists_selV {n : ℕ} {p q : F} (S : Finset ℕ) (hS : (↑S : Set ℕ) ⊆ diffSet p.val q.val)
    (hcard : selN n ≤ S.card) : ∃ k, (p, q) ∈ selV F n k := by
  classical
  obtain ⟨T, hTS, hT⟩ := Finset.exists_subset_card_eq hcard
  let wit : ℕ → ℕ := fun l =>
    if h : ∃ k', ¬ (k' ∈ p.val.1 l ↔ k' ∈ q.val.1 l) then h.choose else 0
  have hwit : ∀ l ∈ diffSet p.val q.val, ¬ (wit l ∈ p.val.1 l ↔ wit l ∈ q.val.1 l) := by
    intro l hl
    have hex : ∃ k', ¬ (k' ∈ p.val.1 l ↔ k' ∈ q.val.1 l) := by
      by_contra hc
      push Not at hc
      exact hl.2.2 (Set.ext hc)
    simp only [wit, dite_eq_left_of_eq_true (eq_true hex)]
    exact hex.choose_spec
  let L : List (ℕ × ℕ × Bool) := T.toList.map fun l => (l, wit l, decide (wit l ∈ p.val.1 l))
  refine ⟨Encodable.encode L, ?_⟩
  simp only [selV, mem_ofPred_eq, selList_encode]
  refine ⟨by simp [L, hT], by simpa [L, List.map_map, Function.comp_def] using T.nodup_toList,
    Or.inl ?_⟩
  intro e he
  simp only [L, List.mem_map, Finset.mem_toList] at he
  obtain ⟨l, hl, rfl⟩ := he
  have hld := hS (Finset.mem_coe.2 (hTS hl))
  have hw := hwit l hld
  refine ⟨hld.1, hld.2.1, by simp, ?_⟩
  simp only [decide_eq_false_iff_not]
  tauto

/-- A pair lies in some `selV F n k` iff `diffSet` has a subset of size `selN n`. -/
lemma exists_selV_iff {n : ℕ} {p q : F} : (∃ k, (p, q) ∈ selV F n k) ↔
    ∃ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet p.val q.val ∧ selN n ≤ S.card := by
  constructor
  · rintro ⟨k, hk⟩
    obtain ⟨h1, h2⟩ := selV_finset F hk
    exact ⟨_, h1, h2.ge⟩
  · rintro ⟨S, hS, hc⟩
    exact exists_selV F S hS hc

section Topology

variable {Z : Type*} [TopologicalSpace Z]

/-- Membership of a fixed number, compared with a fixed truth value, is an open condition. -/
lemma isOpen_setOf_mem_iff (f : Z → Set ℕ) (hf : Continuous f) (k : ℕ) (b c : Bool) :
    IsOpen {z | (k ∈ f z ↔ b = c)} := by
  by_cases hbc : b = c
  · simpa [hbc] using (isOpen_mem k).preimage hf
  · simpa [hbc] using (isOpen_not_mem k).preimage hf

/-- Being witnessed by a fixed list is an open condition. -/
lemma isOpen_setOf_selW (g h : Z → (ℕ → Set ℕ) × Set ℕ) (hg : Continuous g)
    (hh : Continuous h) (L : List (ℕ × ℕ × Bool)) : IsOpen {z | selW L (g z) (h z)} := by
  induction L with
  | nil => simp [selW]
  | cons e L ih =>
    have he : IsOpen {z | e.1 ∈ (g z).2 ∧ e.1 ∈ (h z).2 ∧ (e.2.1 ∈ (g z).1 e.1 ↔ e.2.2 = true) ∧
        (e.2.1 ∈ (h z).1 e.1 ↔ e.2.2 = false)} := by
      simp only [ofPred_and]
      refine ((isOpen_mem e.1).preimage (by fun_prop)).inter
        (((isOpen_mem e.1).preimage (by fun_prop)).inter
        ((isOpen_setOf_mem_iff _ (by fun_prop) _ _ _).inter
        (isOpen_setOf_mem_iff _ (by fun_prop) _ _ _)))
    convert he.inter ih using 1
    ext z
    simp [selW]

end Topology

/-- The sets `selV F n k` are open. -/
lemma isOpen_selV (n k : ℕ) : IsOpen (selV F n k) := by
  by_cases hc : (selList k).length = selN n ∧ ((selList k).map Prod.fst).Nodup
  · have h1 := isOpen_setOf_selW (fun pq : F × F => pq.1.val) (fun pq : F × F => pq.2.val)
      (by fun_prop) (by fun_prop) (selList k)
    have h2 := isOpen_setOf_selW (fun pq : F × F => pq.2.val) (fun pq : F × F => pq.1.val)
      (by fun_prop) (by fun_prop) (selList k)
    convert h1.union h2 using 1
    ext pq
    simp [selV, hc.1, hc.2]
  · convert isOpen_empty (X := F × F) using 1
    ext pq
    simp only [selV, mem_ofPred_eq, mem_empty_iff_false, iff_false]
    exact fun h => hc ⟨h.1, h.2.1⟩

/-- The sets `selV F n k` are symmetric. -/
lemma selV_symm (n k : ℕ) (x y : F) (h : (x, y) ∈ selV F n k) : (y, x) ∈ selV F n k :=
  ⟨h.1, h.2.1, h.2.2.symm⟩

/-- The sets `selV F n k` are irreflexive. -/
lemma selV_irrefl (n k : ℕ) (x : F) : (x, x) ∉ selV F n k := by
  rintro ⟨hlen, -, hW⟩
  have hpos : 0 < (selList k).length := by rw [hlen]; exact Nat.succ_pos _
  obtain ⟨e, he⟩ := List.exists_mem_of_length_pos hpos
  have hW' : selW (selList k) x.val x.val := hW.elim id id
  obtain ⟨-, -, h3, h4⟩ := hW' e he
  cases e.2.2 <;> simp_all

/-- The unions `⋃ k, selV F n k` decrease in `n`. -/
lemma selV_antitone (j : ℕ) : (⋃ k, selV F (j + 1) k) ⊆ ⋃ k, selV F j k := by
  rintro ⟨p, q⟩ h
  obtain ⟨S, hS, hc⟩ := (exists_selV_iff F).1 (mem_iUnion.1 h)
  exact mem_iUnion.2 ((exists_selV_iff F).2 ⟨S, hS, (selN_mono (Nat.le_succ j)).trans hc⟩)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
