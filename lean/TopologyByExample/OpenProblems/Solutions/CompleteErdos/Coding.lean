/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Finset.Preimage
public import Mathlib.Order.Filter.Basic

/-!
# Coding disjoint finite levels by unconstrained finite sets

After finitely many levels only finitely many coordinates have been used. Number the
remaining coordinates afresh at each level. Both directions preserve the cardinality
of every level and depend only on preceding levels.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Function Filter

namespace TopologyByExample.OpenProblems.Solutions.ErdosCoding

/-- A numbering of the coordinates remaining after a finite set has been used. -/
private def numbering (used : Finset ℕ) : ℕ ≃ {n // n ∉ used} := by
  have : Infinite {n // n ∉ used} := Set.infinite_coe_iff.mpr used.finite_toSet.infinite_compl
  exact (nonempty_equiv_of_countable.some : ℕ ≃ {n // n ∉ used})

private def free (used : Finset ℕ) : ℕ ↪ ℕ :=
  (numbering used).toEmbedding.trans (Function.Embedding.subtype _)

private theorem free_notMem (s : Finset ℕ) (i : ℕ) : free s i ∉ s :=
  (numbering s i).property

private theorem free_surj (s : Finset ℕ) {i : ℕ} (hi : i ∉ s) : ∃ j, free s j = i := by
  obtain ⟨j, hj⟩ := (numbering s).surjective ⟨i, hi⟩
  exact ⟨j, congrArg Subtype.val hj⟩

private def pull (s t : Finset ℕ) : Finset ℕ :=
  t.preimage (free s) (free s).injective.injOn

private theorem pull_map (s t : Finset ℕ) : pull s (t.map (free s)) = t := by
  ext i
  simp [pull]

private theorem map_pull (s t : Finset ℕ) (h : Disjoint s t) : (pull s t).map (free s) = t := by
  ext i
  constructor
  · rintro hi
    obtain ⟨j, hj, rfl⟩ := Finset.mem_map.mp hi
    exact Finset.mem_preimage.mp hj
  · intro hi
    obtain ⟨j, rfl⟩ := free_surj s (fun hs ↦ Finset.disjoint_left.mp h hs hi)
    exact Finset.mem_map.mpr ⟨j, Finset.mem_preimage.mpr hi, rfl⟩

/-- A sequence of finite sets indexed by the reciprocal levels. -/
abbrev Levels := ℕ → Finset ℕ

/-- Positions occupied before the given level. -/
def before (s : Levels) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 => before s n ∪ s n

private theorem mem_before {s : Levels} {n i : ℕ} :
    i ∈ before s n ↔ ∃ k < n, i ∈ s k := by
  induction n with
  | zero => simp [before]
  | succ n ih =>
    rw [before, Finset.mem_union, ih]
    constructor
    · rintro (⟨k, hk, hi⟩ | hi)
      · exact ⟨k, by omega, hi⟩
      · exact ⟨n, by omega, hi⟩
    · rintro ⟨k, hk, hi⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
      · exact Or.inl ⟨k, hk, hi⟩
      · exact Or.inr hi

/-- Renumber each level in the complement of its predecessors. -/
def encode (s : Levels) : Levels := fun n ↦ pull (before s n) (s n)

private def used (a : Levels) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 => used a n ∪ (a n).map (free (used a n))

/-- Place each coded finite set in the coordinates still free at that stage. -/
def decode (a : Levels) : Levels := fun n ↦ (a n).map (free (used a n))

theorem card_decode (a : Levels) (n : ℕ) : (decode a n).card = (a n).card := Finset.card_map _

private theorem before_decode (a : Levels) (n : ℕ) : before (decode a) n = used a n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [before, ih, used, decode]

theorem decode_disjoint (a : Levels) : Pairwise fun i j ↦ Disjoint (decode a i) (decode a j) := by
  suffices h : ∀ i j, i < j → Disjoint (decode a i) (decode a j) by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h' | h'
    · exact h i j h'
    · exact (h j i h').symm
  intro i j hij
  apply Finset.disjoint_left.mpr
  intro k hk hj
  obtain ⟨m, _, rfl⟩ := Finset.mem_map.mp hj
  apply free_notMem (used a j) m
  have he := before_decode a j
  exact (Finset.ext_iff.mp he _).mp (mem_before.mpr ⟨i, hij, hk⟩)

theorem encode_decode (a : Levels) : encode (decode a) = a := by
  funext n
  simpa only [encode, before_decode, decode] using pull_map (used a n) (a n)

theorem decode_encode (s : Levels) (h : Pairwise fun i j ↦ Disjoint (s i) (s j)) :
    decode (encode s) = s := by
  have hdis (n : ℕ) : Disjoint (before s n) (s n) := by
    apply Finset.disjoint_left.mpr
    intro i hi
    obtain ⟨k, hk, hi⟩ := mem_before.mp hi
    exact Finset.disjoint_left.mp (h hk.ne) hi
  have hub (n : ℕ) : used (encode s) n = before s n := by
    induction n with
    | zero => rfl
    | succ n ih => simp only [used, ih, encode, map_pull _ _ (hdis n), before]
  funext n
  simp only [decode, hub, encode, map_pull _ _ (hdis n)]

/-- Both recodings stabilize levelwise when their inputs do. -/
theorem eventually_encode_decode {ι : Type*} {l : Filter ι} {s : ι → Levels} {t : Levels}
    (h : ∀ n, ∀ᶠ j in l, s j n = t n) (n : ℕ) :
    (∀ᶠ j in l, encode (s j) n = encode t n) ∧ (∀ᶠ j in l, decode (s j) n = decode t n) := by
  have acc (k : ℕ) : ∀ᶠ j in l, before (s j) k = before t k ∧ used (s j) k = used t k := by
    induction k with
    | zero => exact .of_forall fun _ ↦ ⟨rfl, rfl⟩
    | succ k ih =>
      filter_upwards [ih, h k] with j hj hk
      simp only [before, used, hj.1, hj.2, hk, and_self]
  have H := (acc n).and (h n)
  exact ⟨H.mono fun j hj ↦ by simp [encode, hj.1.1, hj.2],
    H.mono fun j hj ↦ by simp [decode, hj.1.2, hj.2]⟩

end TopologyByExample.OpenProblems.Solutions.ErdosCoding
