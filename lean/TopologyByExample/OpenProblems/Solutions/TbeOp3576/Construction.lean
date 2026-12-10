/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib

/-!
# A Urysohn sphere: a complete separable space with the extension property

We build a countable metric space `QU` with rational distances at most `1` in which every finite
rational Katětov request with positive values is realised, by a diagonal construction over an
enumeration of all requests. Its completion `UU` is complete, separable, of diameter at most `1`,
and every Katětov function on a finite subset of `UU` with values in `[0, 1]` is realised by a
point of `UU` (`hasExt_UU`); the point is obtained as a limit of approximate realisations from
`QU`, each step halving the error. This is Urysohn's construction of the universal space, in the
form of Katětov's extension property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3576

open Finset TopologicalSpace

/-! ### Part A: a countable rational metric space of diameter `≤ 1` realising every rational
Katětov request with positive values. -/


/-- The `n`-th request: a list of (point, value) pairs. -/
noncomputable def req (n : ℕ) : List (ℕ × ℚ) :=
  (Encodable.decode (α := List (ℕ × ℚ)) n.unpair.1).getD []

/-- `min 1 (min over the list of value + M point j)`. -/
def extVal (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) : ℚ :=
  L.foldr (fun p acc ↦ min acc (p.2 + M p.1 j)) 1

lemma extVal_le_one (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) : extVal M L j ≤ 1 := by
  induction L with
  | nil => simp [extVal]
  | cons p L ih => simp only [extVal, List.foldr_cons] at *; exact (min_le_left _ _).trans ih

lemma extVal_le (M : ℕ → ℕ → ℚ) {L : List (ℕ × ℚ)} {p : ℕ × ℚ} (hp : p ∈ L) (j : ℕ) :
    extVal M L j ≤ p.2 + M p.1 j := by
  induction L with
  | nil => simp at hp
  | cons r L ih =>
    simp only [extVal, List.foldr_cons] at *
    rcases List.mem_cons.1 hp with rfl | hp
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (ih hp)

lemma extVal_cases (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) :
    extVal M L j = 1 ∨ ∃ p ∈ L, extVal M L j = p.2 + M p.1 j := by
  induction L with
  | nil => simp [extVal]
  | cons r L ih =>
    simp only [extVal, List.foldr_cons] at *
    rcases min_choice (List.foldr (fun p acc ↦ min acc (p.2 + M p.1 j)) 1 L)
      (r.2 + M r.1 j) with h | h <;> rw [h]
    · rcases ih with h' | ⟨p, hp, h'⟩
      · exact Or.inl h'
      · exact Or.inr ⟨p, List.mem_cons_of_mem _ hp, h'⟩
    · exact Or.inr ⟨r, List.mem_cons_self .., rfl⟩

/-- A request is valid at stage `n` for the matrix `M`. -/
def Valid (n : ℕ) (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) : Prop :=
  L ≠ [] ∧ (∀ p ∈ L, p.1 < n ∧ 0 < p.2 ∧ p.2 ≤ 1) ∧
    ∀ p ∈ L, ∀ p' ∈ L, |p.2 - p'.2| ≤ M p.1 p'.1 ∧ M p.1 p'.1 ≤ p.2 + p'.2

open Classical in
/-- Distances from the new point `n` to the earlier points. -/
noncomputable def newRow (n : ℕ) (M : ℕ → ℕ → ℚ) (j : ℕ) : ℚ :=
  if Valid n M (req n) then extVal M (req n) j else 1

/-- The distance matrix after `n` points. -/
noncomputable def mat : ℕ → ℕ → ℕ → ℚ
  | 0 => fun _ _ ↦ 0
  | n + 1 => fun i j ↦
      if i < n ∧ j < n then mat n i j
      else if i = j then 0
      else if i = n then newRow n (mat n) j
      else newRow n (mat n) i

/-- Good finite rational metric on `[0, n)`, of diameter at most `1`. -/
def IsGood (n : ℕ) (M : ℕ → ℕ → ℚ) : Prop :=
  (∀ i < n, M i i = 0) ∧ (∀ i < n, ∀ j < n, M i j = M j i) ∧
  (∀ i < n, ∀ j < n, ∀ k < n, M i k ≤ M i j + M j k) ∧
  (∀ i < n, ∀ j < n, i ≠ j → 0 < M i j) ∧ (∀ i < n, ∀ j < n, M i j ≤ 1)

lemma IsGood.nonneg {n : ℕ} {M : ℕ → ℕ → ℚ} (h : IsGood n M) {i j : ℕ} (hi : i < n)
    (hj : j < n) : 0 ≤ M i j := by
  have := h.2.2.1 i hi j hj i hi
  rw [h.1 i hi, h.2.1 j hj i hi] at this
  linarith

/-- The new row is a Katětov function on `[0, n)`. -/
lemma newRow_katetov {n : ℕ} {M : ℕ → ℕ → ℚ} (h : IsGood n M) {i j : ℕ} (hi : i < n)
    (hj : j < n) :
    newRow n M i ≤ newRow n M j + M j i ∧ M i j ≤ newRow n M i + newRow n M j ∧
      0 < newRow n M i ∧ newRow n M i ≤ 1 := by
  unfold newRow
  split_ifs with hv
  · obtain ⟨-, hL, hK⟩ := hv
    refine ⟨?_, ?_, ?_, extVal_le_one _ _ _⟩
    · rcases extVal_cases M (req n) j with h1 | ⟨p, hp, h1⟩
      · rw [h1]; linarith [extVal_le_one M (req n) i, h.nonneg hj hi]
      · rw [h1]
        have := extVal_le M hp i
        have := h.2.2.1 p.1 (hL p hp).1 j hj i hi
        linarith
    · rcases extVal_cases M (req n) i with h1 | ⟨p, hp, h1⟩
      · rw [h1]
        have : 0 ≤ extVal M (req n) j := by
          rcases extVal_cases M (req n) j with h2 | ⟨p', hp', h2⟩
          · rw [h2]; norm_num
          · rw [h2]; linarith [(hL p' hp').2.1, h.nonneg (hL p' hp').1 hj]
        linarith [h.2.2.2.2 i hi j hj]
      · rcases extVal_cases M (req n) j with h2 | ⟨p', hp', h2⟩
        · rw [h1, h2]
          linarith [h.2.2.2.2 i hi j hj, (hL p hp).2.1, h.nonneg (hL p hp).1 hi]
        · rw [h1, h2]
          have h3 := (hK p hp p' hp').2
          have h4 := h.2.2.1 i hi p.1 (hL p hp).1 p'.1 (hL p' hp').1
          have h5 := h.2.2.1 i hi p'.1 (hL p' hp').1 j hj
          rw [h.2.1 i hi p.1 (hL p hp).1] at h4
          linarith
    · rcases extVal_cases M (req n) i with h1 | ⟨p, hp, h1⟩
      · rw [h1]; norm_num
      · rw [h1]; linarith [(hL p hp).2.1, h.nonneg (hL p hp).1 hi]
  · refine ⟨by linarith [h.nonneg hj hi], by linarith [h.2.2.2.2 i hi j hj], by norm_num, le_rfl⟩

lemma mat_succ_of_lt {n i j : ℕ} (hi : i < n) (hj : j < n) : mat (n + 1) i j = mat n i j := by
  simp [mat, hi, hj]

lemma mat_succ_self (n : ℕ) : mat (n + 1) n n = 0 := by simp [mat]

lemma mat_succ_left {n j : ℕ} (hj : j < n) : mat (n + 1) n j = newRow n (mat n) j := by
  simp [mat, hj.ne']

lemma mat_succ_right {n i : ℕ} (hi : i < n) : mat (n + 1) i n = newRow n (mat n) i := by
  simp [mat, hi.ne]

lemma isGood_mat (n : ℕ) : IsGood n (mat n) := by
  induction n with
  | zero => exact ⟨by simp, by simp, by simp, by simp, by simp⟩
  | succ n ih =>
    -- value table
    have V : ∀ i ≤ n, ∀ j ≤ n, mat (n + 1) i j =
        if i < n ∧ j < n then mat n i j else if i = j then 0
        else if i = n then newRow n (mat n) j else newRow n (mat n) i := fun _ _ _ _ ↦ rfl
    have hK := fun {i j : ℕ} (hi : i < n) (hj : j < n) ↦ newRow_katetov ih hi hj
    refine ⟨fun i hi ↦ ?_, fun i hi j hj ↦ ?_, fun i hi j hj k hk ↦ ?_, fun i hi j hj hij ↦ ?_,
      fun i hi j hj ↦ ?_⟩
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl
      · rw [mat_succ_of_lt hi hi, ih.1 i hi]
      · exact mat_succ_self _
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj, mat_succ_of_lt hj hi, ih.2.1 i hi j hj]
      · rw [mat_succ_right hi, mat_succ_left hi]
      · rw [mat_succ_right hj, mat_succ_left hj]
      · rfl
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl <;>
      rcases (Nat.lt_succ_iff.1 hk).lt_or_eq with hk | rfl
      · rw [mat_succ_of_lt hi hk, mat_succ_of_lt hi hj, mat_succ_of_lt hj hk]
        exact ih.2.2.1 i hi j hj k hk
      · rw [mat_succ_right hi, mat_succ_of_lt hi hj, mat_succ_right hj]
        have := (hK hi hj).1; rw [ih.2.1 j hj i hi] at this; linarith
      · rw [mat_succ_of_lt hi hk, mat_succ_right hi, mat_succ_left hk]
        exact (hK hi hk).2.1
      · rw [mat_succ_right hi, mat_succ_self]; linarith
      · rw [mat_succ_left hk, mat_succ_left hj, mat_succ_of_lt hj hk]
        exact (hK hk hj).1
      · rw [mat_succ_self, mat_succ_left hj, mat_succ_right hj]
        linarith [(hK hj hj).2.2.1]
      · rw [mat_succ_self, mat_succ_left hk]; linarith
      · rw [mat_succ_self]; norm_num
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj]; exact ih.2.2.2.1 i hi j hj hij
      · rw [mat_succ_right hi]; exact (hK hi hi).2.2.1
      · rw [mat_succ_left hj]; exact (hK hj hj).2.2.1
      · exact absurd rfl hij
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj]; exact ih.2.2.2.2 i hi j hj
      · rw [mat_succ_right hi]; exact (hK hi hi).2.2.2
      · rw [mat_succ_left hj]; exact (hK hj hj).2.2.2
      · rw [mat_succ_self]; norm_num

/-- The final rational distance. -/
noncomputable def dQ (i j : ℕ) : ℚ := mat (max i j + 1) i j

lemma mat_eq_dQ {n i j : ℕ} (hi : i < n) (hj : j < n) : mat n i j = dQ i j := by
  induction n, (show max i j + 1 ≤ n by omega) using Nat.le_induction with
  | base => rfl
  | succ n hn ih => rw [mat_succ_of_lt (by omega) (by omega), ih (by omega) (by omega)]

attribute [irreducible] dQ mat

lemma dQ_good : (∀ i, dQ i i = 0) ∧ (∀ i j, dQ i j = dQ j i) ∧
    (∀ i j k, dQ i k ≤ dQ i j + dQ j k) ∧ (∀ i j, i ≠ j → 0 < dQ i j) ∧ (∀ i j, dQ i j ≤ 1) := by
  have key : ∀ i j k, ∀ n, i < n → j < n → k < n →
      mat n i j = dQ i j ∧ mat n i k = dQ i k ∧ mat n j k = dQ j k ∧ mat n j i = dQ j i :=
    fun i j k n hi hj hk ↦ ⟨mat_eq_dQ hi hj, mat_eq_dQ hi hk, mat_eq_dQ hj hk, mat_eq_dQ hj hi⟩
  refine ⟨fun i ↦ ?_, fun i j ↦ ?_, fun i j k ↦ ?_, fun i j hij ↦ ?_, fun i j ↦ ?_⟩
  · rw [← mat_eq_dQ (n := i + 1) (by omega) (by omega)]; exact (isGood_mat _).1 i (by omega)
  · obtain ⟨h1, -, -, h2⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1, ← h2]; exact (isGood_mat _).2.1 i (by omega) j (by omega)
  · obtain ⟨h1, h2, h3, -⟩ := key i j k (i + j + k + 1) (by omega) (by omega) (by omega)
    rw [← h1, ← h2, ← h3]; exact (isGood_mat _).2.2.1 i (by omega) j (by omega) k (by omega)
  · obtain ⟨h1, -, -, -⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1]; exact (isGood_mat _).2.2.2.1 i (by omega) j (by omega) hij
  · obtain ⟨h1, -, -, -⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1]; exact (isGood_mat _).2.2.2.2 i (by omega) j (by omega)

/-- A valid request is realised at its stage. -/
lemma realise {n : ℕ} (hv : Valid n (mat n) (req n)) {p : ℕ × ℚ} (hp : p ∈ req n) :
    dQ n p.1 = p.2 := by
  obtain ⟨-, hL, hK⟩ := hv
  have hv' : Valid n (mat n) (req n) := ⟨by rintro h; simp [h] at hp, hL, hK⟩
  rw [← mat_eq_dQ (n := n + 1) (by omega) (by have := (hL p hp).1; omega),
    mat_succ_left (hL p hp).1, newRow]
  simp only [hv', ↓reduceIte]
  apply le_antisymm
  · have := extVal_le (mat n) hp p.1
    rw [(isGood_mat n).1 _ (hL p hp).1] at this
    simpa using this
  · rcases extVal_cases (mat n) (req n) p.1 with h | ⟨p', hp', h⟩
    · rw [h]; exact (hL p hp).2.2
    · rw [h]
      have := (hK p' hp' p hp).1
      rw [abs_le] at this
      linarith [this.1]

/-- Every rational Katětov request with positive values at most `1` is realised. -/
theorem exists_realise (L : List (ℕ × ℚ)) (hne : L ≠ []) (hval : ∀ p ∈ L, 0 < p.2 ∧ p.2 ≤ 1)
    (hK : ∀ p ∈ L, ∀ p' ∈ L, |p.2 - p'.2| ≤ dQ p.1 p'.1 ∧ dQ p.1 p'.1 ≤ p.2 + p'.2) :
    ∃ n, ∀ p ∈ L, dQ n p.1 = p.2 := by
  set B := L.foldr (fun p acc ↦ max acc (p.1 + 1)) 0
  have hB : ∀ p ∈ L, p.1 < B := by
    intro p hp
    simp only [B]
    clear hK hval hne
    induction L with
    | nil => simp at hp
    | cons r L ih =>
      simp only [List.foldr_cons]
      rcases List.mem_cons.1 hp with rfl | hp
      · exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
      · exact lt_of_lt_of_le (ih hp) (le_max_left _ _)
  set n := Nat.pair (Encodable.encode L) B
  have hreq : req n = L := by simp [req, n, Nat.unpair_pair]
  have hBn : B ≤ n := Nat.right_le_pair _ _
  refine ⟨n, fun p hp ↦ ?_⟩
  have hv : Valid n (mat n) (req n) := by
    rw [hreq]
    refine ⟨hne, fun p hp ↦ ⟨by have := hB p hp; omega, hval p hp⟩, fun p hp p' hp' ↦ ?_⟩
    rw [mat_eq_dQ (by have := hB p hp; omega) (by have := hB p' hp'; omega)]
    exact hK p hp p' hp'
  have := realise hv (p := p) (by rw [hreq]; exact hp)
  exact this


/-! ### Part B: the countable metric space and its completion. -/

/-- The countable rational space. -/
def QU : Type := ℕ

noncomputable instance : MetricSpace QU where
  dist i j := (dQ i j : ℝ)
  dist_self i :=
    (congrArg (fun x : ℚ ↦ (x : ℝ)) (dQ_good.1 (show ℕ from i))).trans Rat.cast_zero
  dist_comm i j := congrArg (fun x : ℚ ↦ (x : ℝ)) (dQ_good.2.1 (show ℕ from i) j)
  dist_triangle i j k := by
    exact_mod_cast dQ_good.2.2.1 i j k
  eq_of_dist_eq_zero {i j} h := by
    change ((dQ (i : ℕ) j : ℚ) : ℝ) = 0 at h
    by_contra hij
    have := dQ_good.2.2.2.1 (i : ℕ) j hij
    exact absurd h (by exact_mod_cast this.ne')

instance : Countable QU := inferInstanceAs (Countable ℕ)

lemma dist_QU (i j : QU) : dist i j = (dQ i j : ℝ) := rfl

/-- Real Katětov functions on finite subsets of `QU` are approximately realised. -/
lemma approx_realise (G : Finset ℕ) (g : ℕ → ℝ)
    (hg : ∀ a ∈ G, ∀ b ∈ G, |g a - g b| ≤ dQ a b ∧ (dQ a b : ℝ) ≤ g a + g b)
    (h01 : ∀ a ∈ G, 0 ≤ g a ∧ g a ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ a ∈ G, |(dQ n a : ℝ) - g a| ≤ ε := by
  obtain ⟨m, hm0, hm⟩ : ∃ m : ℝ, 0 < m ∧ ∀ a ∈ G, ∀ b ∈ G, a ≠ b → m ≤ dQ a b := by
    obtain ⟨m, hm0, hm⟩ : ∃ m : ℚ, 0 < m ∧ ∀ p ∈ G.offDiag, m ≤ dQ p.1 p.2 := by
      by_cases h : G.offDiag.Nonempty
      · obtain ⟨p, hp, hpmin⟩ := G.offDiag.exists_min_image (fun p ↦ dQ p.1 p.2) h
        exact ⟨dQ p.1 p.2, dQ_good.2.2.2.1 _ _ (mem_offDiag.1 hp).2.2, hpmin⟩
      · exact ⟨1, one_pos, fun p hp ↦ absurd ⟨p, hp⟩ h⟩
    exact ⟨m, by exact_mod_cast hm0, fun a ha b hb hab ↦ by
      exact_mod_cast hm (a, b) (mem_offDiag.2 ⟨ha, hb, hab⟩)⟩
  set l := min (ε / 2) 1 with hl
  have hl0 : 0 < l := lt_min (by linarith) one_pos
  have hl1 : l ≤ 1 := min_le_right _ _
  have hlε : l ≤ ε / 2 := min_le_left _ _
  set η := l * min m (1 / 2) / 8 with hη
  have hmin0 : 0 < min m (1 / 2) := lt_min hm0 (by norm_num)
  have hη0 : 0 < η := by positivity
  have hηm : η ≤ l * m / 8 := by
    rw [hη]; gcongr; exact min_le_left _ _
  have hηl : η ≤ l / 16 := by
    rw [hη]; have := min_le_right m (1 / 2 : ℝ); nlinarith
  set gl : ℕ → ℝ := fun a ↦ (1 - l) * g a + l * (3 / 4)
  have hr : ∀ a, ∃ r : ℚ, gl a - η < r ∧ (r : ℝ) < gl a := fun a ↦
    exists_rat_btwn (by linarith)
  choose r hr using hr
  set L : List (ℕ × ℚ) := G.toList.map fun a ↦ (a, r a)
  have hrpos : ∀ a ∈ G, (0 : ℝ) < r a := by
    intro a ha
    have h1 := hr a
    have h2 := h01 a ha
    have : gl a - η > 0 := by simp only [gl]; nlinarith
    linarith [h1.1]
  by_cases hG : G = ∅
  · exact ⟨0, by simp [hG]⟩
  have hd1 : ∀ a b, (dQ a b : ℝ) ≤ 1 := fun a b ↦ by exact_mod_cast dQ_good.2.2.2.2 a b
  have hd0 : ∀ a b, (0 : ℝ) ≤ dQ a b := fun a b ↦ by
    have := dQ_good.2.2.1 a b a; rw [dQ_good.1, dQ_good.2.1 b a] at this
    exact_mod_cast (by linarith : (0 : ℚ) ≤ dQ a b)
  have hmemL : ∀ p ∈ L, p.1 ∈ G ∧ p.2 = r p.1 := by
    intro p hp
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hp
    exact ⟨Finset.mem_toList.1 ha, rfl⟩
  obtain ⟨n, hn⟩ := exists_realise L (by
      intro h
      apply hG
      simpa [L] using h)
    (fun p hp ↦ by
      obtain ⟨ha, hpr⟩ := hmemL p hp
      rw [hpr]
      have h1 := hr p.1
      have h2 := h01 p.1 ha
      constructor
      · have : (0 : ℝ) < r p.1 := by
          have : gl p.1 - η > 0 := by simp only [gl]; nlinarith
          linarith [h1.1]
        exact_mod_cast this
      · have : (r p.1 : ℝ) ≤ 1 := by
          have : gl p.1 ≤ 1 := by simp only [gl]; nlinarith
          linarith [h1.2]
        exact_mod_cast this)
    (fun p hp p' hp' ↦ by
      obtain ⟨ha, hpr⟩ := hmemL p hp
      obtain ⟨hb, hpr'⟩ := hmemL p' hp'
      rw [hpr, hpr']
      have h1 := hr p.1
      have h2 := hr p'.1
      have hk := hg p.1 ha p'.1 hb
      have hga := h01 p.1 ha
      have hgb := h01 p'.1 hb
      by_cases hab : p.1 = p'.1
      · rw [hab, dQ_good.1]
        refine ⟨by simp, ?_⟩
        exact_mod_cast (by linarith [hrpos _ hb] : (0 : ℝ) ≤ r p'.1 + r p'.1)
      have hmab := hm p.1 ha p'.1 hb hab
      constructor
      · have : |(r p.1 : ℝ) - r p'.1| ≤ dQ p.1 p'.1 := by
          rw [abs_le] at hk ⊢
          simp only [gl] at h1 h2
          constructor <;> nlinarith [hk.1.1, hk.1.2]
        exact_mod_cast this
      · have : (dQ p.1 p'.1 : ℝ) ≤ r p.1 + r p'.1 := by
          simp only [gl] at h1 h2
          nlinarith [hk.2, hd1 p.1 p'.1]
        exact_mod_cast this)
  refine ⟨n, fun a ha ↦ ?_⟩
  have hp : (a, r a) ∈ L := List.mem_map.2 ⟨a, Finset.mem_toList.2 ha, rfl⟩
  have := hn _ hp
  simp only at this
  rw [this]
  have h1 := hr a
  have h2 := h01 a ha
  simp only [gl] at h1
  rw [abs_le]
  constructor <;> nlinarith

/-- The completion: a candidate bounded Urysohn space. -/
abbrev UU : Type := UniformSpace.Completion QU

lemma dist_coe (i j : QU) : dist (i : UU) (j : UU) = (dQ i j : ℝ) :=
  UniformSpace.Completion.dist_eq i j

/-- The point of `UU` with index `n`. -/
noncomputable abbrev cU (n : ℕ) : UU := UniformSpace.Completion.coe' (show QU from n)

lemma dist_cU (i j : ℕ) : dist (cU i) (cU j) = (dQ i j : ℝ) :=
  UniformSpace.Completion.dist_eq (show QU from i) (show QU from j)

lemma dist_le_one_UU (x y : UU) : dist x y ≤ 1 := by
  induction x, y using UniformSpace.Completion.induction_on₂ with
  | hp => exact isClosed_le (continuous_fst.dist continuous_snd) continuous_const
  | ih i j => rw [dist_coe]; exact_mod_cast dQ_good.2.2.2.2 i j


/-! ### Part C: Katětov extensions and the extension property of the completion. -/

section Kext

variable {X : Type*} [MetricSpace X]

/-- Katětov data on a finite set. -/
def IsKat (F : Finset X) (h : X → ℝ) : Prop :=
  (∀ a ∈ F, ∀ b ∈ F, |h a - h b| ≤ dist a b ∧ dist a b ≤ h a + h b) ∧ ∀ a ∈ F, 0 ≤ h a ∧ h a ≤ 1

/-- The largest Katětov extension, capped at `1`. -/
noncomputable def kext (F : Finset X) (hF : F.Nonempty) (h : X → ℝ) (x : X) : ℝ :=
  min 1 (F.inf' hF fun a ↦ h a + dist a x)

variable {F : Finset X} {hF : F.Nonempty} {h : X → ℝ}

lemma kext_eq (hK : IsKat F h) {a : X} (ha : a ∈ F) : kext F hF h a = h a := by
  unfold kext
  apply le_antisymm
  · refine min_le_of_right_le ?_
    refine (inf'_le _ ha).trans ?_
    simp
  · refine le_min (hK.2 a ha).2 (le_inf' _ _ fun b hb ↦ ?_)
    have := (hK.1 a ha b hb).1
    rw [abs_le] at this
    rw [dist_comm]
    linarith [this.2]

lemma kext_nonneg (hK : IsKat F h) (x : X) : 0 ≤ kext F hF h x := by
  unfold kext
  refine le_min zero_le_one (le_inf' _ _ fun b hb ↦ ?_)
  linarith [(hK.2 b hb).1, dist_nonneg (x := b) (y := x)]

lemma kext_le_one (x : X) : kext F hF h x ≤ 1 := min_le_left _ _

lemma kext_lip (x y : X) : kext F hF h x ≤ kext F hF h y + dist x y := by
  unfold kext
  have : (F.inf' hF fun a ↦ h a + dist a x) ≤ (F.inf' hF fun a ↦ h a + dist a y) + dist x y := by
    rw [← sub_le_iff_le_add]
    refine le_inf' _ _ fun b hb ↦ ?_
    rw [sub_le_iff_le_add]
    refine (inf'_le _ hb).trans ?_
    linarith [dist_triangle b y x, dist_comm x y]
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a y) with e | e <;> rw [e]
  · linarith [min_le_left 1 (F.inf' hF fun a ↦ h a + dist a x), dist_nonneg (x := x) (y := y)]
  · exact (min_le_right _ _).trans this

lemma kext_sum (hK : IsKat F h) (hdiam : ∀ x y : X, dist x y ≤ 1) (x y : X) :
    dist x y ≤ kext F hF h x + kext F hF h y := by
  have hx0 := kext_nonneg (hF := hF) hK x
  have hy0 := kext_nonneg (hF := hF) hK y
  unfold kext at *
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a x) with e | e
  · rw [e]; linarith [hdiam x y]
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a y) with e' | e'
  · rw [e']; linarith [hdiam x y]
  rw [e, e']
  obtain ⟨a, ha, hae⟩ := F.exists_mem_eq_inf' hF fun a ↦ h a + dist a x
  obtain ⟨b, hb, hbe⟩ := F.exists_mem_eq_inf' hF fun a ↦ h a + dist a y
  rw [hae, hbe]
  have := (hK.1 a ha b hb).2
  linarith [dist_triangle x a y, dist_triangle a b y, dist_comm a x]

end Kext

/-- The extension property for real Katětov data on finite subsets. -/
def HasExt (X : Type*) [MetricSpace X] : Prop :=
  ∀ (F : Finset X) (f : X → ℝ), IsKat F f → ∃ z : X, ∀ a ∈ F, dist z a = f a

lemma step_UU {F : Finset UU} (hF : F.Nonempty) {f : UU → ℝ} (hK : IsKat F f) {ε : ℝ}
    (hε : 0 < ε) (z : ℕ) (hz : ∀ a ∈ F, |dist (cU z) a - f a| ≤ ε) :
    ∃ z' : ℕ, (∀ a ∈ F, |dist (cU z') a - f a| ≤ ε / 2) ∧ dist (cU z) (cU z') ≤ 2 * ε := by
  classical
  set zU : UU := cU z with hzU
  set ε' := F.sup' hF fun a ↦ |f a - dist zU a| with hε'
  have hε'le : ε' ≤ ε := sup'_le _ _ fun a ha ↦ by rw [abs_sub_comm]; exact hz a ha
  have hε'0 : 0 ≤ ε' := (abs_nonneg _).trans (le_sup' (fun a ↦ |f a - dist zU a|) hF.choose_spec)
  have hε'1 : ε' ≤ 1 := sup'_le _ _ fun a ha ↦ by
    rw [abs_le]; constructor <;> linarith [(hK.2 a ha).1, (hK.2 a ha).2, dist_le_one_UU zU a,
      dist_nonneg (x := zU) (y := a)]
  -- the pair conditions between `zU` and points of `F`
  have hpair : ∀ a ∈ F, |ε' - f a| ≤ dist zU a ∧ dist zU a ≤ ε' + f a := by
    intro a ha
    have hle : |f a - dist zU a| ≤ ε' := le_sup' (fun a ↦ |f a - dist zU a|) ha
    rw [abs_le] at hle
    obtain ⟨b, hb, hbe⟩ := F.exists_mem_eq_sup' hF fun a ↦ |f a - dist zU a|
    have hkb := hK.1 a ha b hb
    rw [abs_le] at hkb
    refine ⟨abs_le.2 ⟨by linarith, ?_⟩, by linarith⟩
    rw [hε', hbe]
    rcases abs_cases (f b - dist zU b) with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e]
    · linarith [dist_triangle a zU b, dist_comm a zU, hkb.1.2]
    · linarith [dist_triangle zU a b, hkb.2]
  set H : Finset UU := insert zU F
  have hH : H.Nonempty := insert_nonempty _ _
  set h : UU → ℝ := fun x ↦ if x = zU then ε' else f x
  have hmemF : ∀ x ∈ H, x ≠ zU → x ∈ F := fun x hx hxz ↦ (mem_insert.1 hx).resolve_left hxz
  have hKH : IsKat H h := by
    refine ⟨fun a ha b hb ↦ ?_, fun a ha ↦ ?_⟩
    · by_cases haz : a = zU <;> by_cases hbz : b = zU
      · subst haz; subst hbz; simp [h, hε'0]
      · subst haz; simp only [h, hbz, ↓reduceIte]; exact hpair b (hmemF b hb hbz)
      · subst hbz; simp only [h, haz, ↓reduceIte]
        rw [abs_sub_comm, dist_comm, add_comm]; exact hpair a (hmemF a ha haz)
      · simp only [h, haz, hbz, ↓reduceIte]; exact hK.1 a (hmemF a ha haz) b (hmemF b hb hbz)
    · by_cases haz : a = zU
      · simp only [h, haz, ↓reduceIte]; exact ⟨hε'0, hε'1⟩
      · simp only [h, haz, ↓reduceIte]; exact hK.2 a (hmemF a ha haz)
  set k := kext H hH h with hk
  have hkF : ∀ a ∈ F, k a = f a := by
    intro a ha
    rw [hk, kext_eq hKH (mem_insert_of_mem ha)]
    by_cases haz : a = zU
    · rw [haz] at ha ⊢
      simp only [h, ↓reduceIte]
      have := (hpair zU ha).1
      rw [dist_self] at this
      exact le_antisymm (by linarith [abs_le.1 this]) (by linarith [abs_le.1 this])
    · simp [h, haz]
  have hkz : k zU = ε' := by rw [hk, kext_eq hKH (mem_insert_self _ _)]; simp [h]
  -- approximants
  set δ := ε / 8 with hδe
  have hδ : 0 < δ := by positivity
  have happ : ∀ x : UU, ∃ y : ℕ, dist x (cU y) < δ := fun x ↦ by
    obtain ⟨y, hy⟩ := UniformSpace.Completion.denseRange_coe.exists_dist_lt x hδ
    exact ⟨y, hy⟩
  choose ap hap using happ
  set G : Finset ℕ := insert z (F.image ap)
  have hKG : ∀ a b : ℕ, |k (cU a) - k (cU b)| ≤ dQ a b ∧ (dQ a b : ℝ) ≤ k (cU a) + k (cU b) := by
    intro a b
    rw [← dist_cU]
    have l1 := kext_lip (hF := hH) (h := h) (cU b) (cU a)
    have l2 := kext_lip (hF := hH) (h := h) (cU a) (cU b)
    have l3 := dist_comm (cU a) (cU b)
    exact ⟨abs_le.2 ⟨by linarith, by linarith⟩, kext_sum hKH dist_le_one_UU _ _⟩
  obtain ⟨n, hn⟩ := approx_realise G (fun b ↦ k (cU b)) (fun a _ b _ ↦ hKG a b)
    (fun a _ ↦ ⟨kext_nonneg hKH _, kext_le_one _⟩) hδ
  refine ⟨n, fun a ha ↦ ?_, ?_⟩
  · have h1 : |dist (cU n) (cU (ap a)) - k (cU (ap a))| ≤ δ := by
      rw [dist_cU]; exact hn (ap a) (mem_insert_of_mem (mem_image_of_mem _ ha))
    have h2 := kext_lip (hF := hH) (h := h) a (cU (ap a))
    have h3 := kext_lip (hF := hH) (h := h) (cU (ap a)) a
    have h4' : dist a (cU (ap a)) < δ := hap a
    rw [← hk, hkF a ha] at h2 h3
    have h5 := dist_triangle (cU n) (cU (ap a)) a
    have h6 := dist_triangle (cU n) a (cU (ap a))
    have h7 := dist_comm a (cU (ap a))
    rw [abs_le] at h1 ⊢
    constructor <;> linarith
  · have hkz' : k (cU z) = ε' := hkz
    have h1 : |dist (cU n) (cU z) - k (cU z)| ≤ δ := by
      rw [dist_cU]; exact hn z (mem_insert_self _ _)
    rw [hkz'] at h1
    rw [dist_comm]
    linarith [(abs_le.1 h1).2]

/-- The completion has the extension property. -/
theorem hasExt_UU : HasExt UU := by
  intro F f hK
  rcases F.eq_empty_or_nonempty with rfl | hF
  · exact ⟨cU 0, by simp⟩
  have P0 : ∀ a ∈ F, |dist (cU 0) a - f a| ≤ (1 / 2) ^ 0 := by
    intro a ha
    rw [pow_zero, abs_le]
    constructor <;> linarith [(hK.2 a ha).1, (hK.2 a ha).2, dist_le_one_UU (cU 0) a,
      dist_nonneg (x := cU 0) (y := a)]
  let s : (k : ℕ) → {z : ℕ // ∀ a ∈ F, |dist (cU z) a - f a| ≤ (1 / 2) ^ k} :=
    fun k ↦ Nat.rec ⟨0, P0⟩ (fun k zk ↦ ⟨(step_UU hF hK (by positivity) zk.val zk.property).choose,
      fun a ha ↦ by
        have := (step_UU hF hK (by positivity) zk.val zk.property).choose_spec.1 a ha
        rw [pow_succ]; linarith⟩) k
  have hstep : ∀ k, dist (cU (s k).val) (cU (s (k + 1)).val) ≤ 4 / 2 / 2 ^ k := by
    intro k
    have := (step_UU hF hK (by positivity) (s k).val (s k).property).choose_spec.2
    calc dist (cU (s k).val) (cU (s (k + 1)).val) ≤ 2 * (1 / 2) ^ k := this
      _ = 4 / 2 / 2 ^ k := by rw [one_div_pow]; ring
  have hc : CauchySeq fun k ↦ (cU (s k).val) := cauchySeq_of_le_geometric_two hstep
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hc
  refine ⟨x, fun a ha ↦ ?_⟩
  have h1 : Filter.Tendsto (fun k ↦ dist (cU (s k).val) a) Filter.atTop (nhds (dist x a)) :=
    hx.dist tendsto_const_nhds
  have h2 : Filter.Tendsto (fun k ↦ dist (cU (s k).val) a) Filter.atTop (nhds (f a)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun k ↦ norm_nonneg _) (fun k ↦ ?_)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1))
    rw [Real.norm_eq_abs]
    exact (s k).property a ha
  exact tendsto_nhds_unique h1 h2

end TopologyByExample.OpenProblems.Solutions.TbeOp3576
