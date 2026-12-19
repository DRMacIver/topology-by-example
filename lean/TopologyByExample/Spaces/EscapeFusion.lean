/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeStep

/-!
# Extending neighbourhoods while preserving selections

Each task adds finitely many generators to a list that all later pieces avoid.
This keeps earlier selections valid over the new sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Escaping

variable {a : I} {A : Iio a → Row}

/-- Shrinking a new generator preserves the earlier choices. -/
theorem Keeps.mono {C D : Set I} (h : Keeps A D) (hs : C ⊆ D) : Keeps A C := by
  intro i hc hv F n
  obtain ⟨m, hm, he, hd⟩ := h i hc hv F n
  exact ⟨m, hm, he, hd.mono_right hs⟩

/-- Earlier exceptional sets do not contain the new point. -/
theorem Confined.miss {S : ℕ → Set I} (h : Confined A S) (hp : Prepared A) (m : ℕ) :
    a ∉ S m := by
  obtain ⟨F, hf⟩ := h m
  intro ha
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp (hf ha)
  exact (mem_Iio.mp i.property).not_ge (mem_Iic.mp (hp.below i hi))

/-- The new point alone does not affect any selection. -/
theorem Prepared.single (hp : Prepared A) : Keeps A {a} := by
  intro i hc hv F n
  obtain ⟨m, hm, he⟩ := hv F n
  exact ⟨m, hm, he, disjoint_singleton_right.mpr (hc.miss hp m)⟩

private theorem shrink (hp : Prepared A) (x : Iio a) (F : Finset (Iio a))
    (hx : ∀ i ∈ F, x.val ∉ (A i).G i) :
    ∃ n, ∀ i ∈ F, Disjoint ((A x).N x n) ((A i).G i) := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert i F _ ih =>
    obtain ⟨m, hm⟩ := ih (fun j hj ↦ hx j (Finset.mem_insert_of_mem hj))
    obtain ⟨n, hn⟩ := hp.avoid x i (hx i (Finset.mem_insert_self _ _))
    refine ⟨max m n, fun j hj ↦ ?_⟩
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact hn.mono_left ((A x).anti x (le_max_right _ _))
    exact (hm j hj).mono_left ((A x).anti x (le_max_left _ _))

private theorem protect (A : Iio a → Row) (i : Iio a) (F : Finset (Iio a)) (n : ℕ) :
    ∃ L : Finset (Iio a), F ⊆ L ∧ (Confined A (A i).S → Safe A (A i).S →
      ∃ m ≥ n, (∀ j ∈ F, Disjoint ((A i).S m) ((A j).G j)) ∧
        (A i).S m ⊆ ⋃ j ∈ L, (A j).G j) := by
  classical
  by_cases h : Confined A (A i).S ∧ Safe A (A i).S
  · obtain ⟨m, hm, hd⟩ := h.2 F n
    obtain ⟨P, hp⟩ := h.1 m
    exact ⟨F ∪ P, Finset.subset_union_left, fun _ _ ↦
      ⟨m, hm, hd, hp.trans
        (iUnion₂_mono' fun j hj ↦ ⟨j, Finset.mem_union_right F hj, Subset.rfl⟩)⟩⟩
  exact ⟨F, Subset.rfl, fun hc hv ↦ (h ⟨hc, hv⟩).elim⟩

/-- The pieces chosen at one nontrivial stage. -/
structure Pieces (A : Iio a → Row) (B : ℕ → Set I) where
  /-- Earlier points chosen for the sequence. -/
  t : ℕ → Iio a
  /-- Neighbourhood sizes at the chosen points. -/
  d : ℕ → ℕ
  /-- The points visit the prescribed sets. -/
  visit : ∀ k, (t k).val ∈ B k
  /-- Chosen points do not repeat. -/
  distinct : ∀ k m, k < m → (t k).val ≠ (t m).val
  /-- The pieces eventually leave each earlier generator. -/
  late : ∀ i : Iio a, ∃ n, ∀ k ≥ n,
    Disjoint ((A (t k)).N (t k) (d k)) ((A i).G i)
  /-- All selections continue to work for the new generator. -/
  keeps : Keeps A (insert a (⋃ k, (A (t k)).N (t k) (d k)))

/-- Countably many earlier selections can all be protected while making
a new sequence of pieces. -/
theorem exists_pieces (hp : Prepared A) {B : ℕ → Set I} (hb : ∀ n, Wide A (B n)) :
    Nonempty (Pieces A B) := by
  classical
  obtain ⟨z, _⟩ := hb 0 ∅
  have : Nonempty (Iio a) := ⟨z⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat (Iio a × Finset (Iio a) × ℕ)
  let F (k : ℕ) (K : Finset (Iio a)) := (f k).2.1 ∪ K
  choose l ls lp using fun k K ↦ protect A (f k).1 (F k K) (f k).2.2
  choose x hx hy using fun k K ↦ hb k (l k K)
  let expand (k : ℕ) (K : Finset (Iio a)) := insert (x k K) (l k K)
  let K (k : ℕ) : Finset (Iio a) := Nat.rec (motive := fun _ ↦ Finset (Iio a)) ∅ expand k
  let t (k : ℕ) := x k (K k)
  let L (k : ℕ) := l k (K k)
  have hk (k : ℕ) : K k ⊆ L k := Finset.subset_union_right.trans (ls k (K k))
  have hl (k : ℕ) : L k ⊆ K (k + 1) := Finset.subset_insert _ _
  have hm : Monotone K := monotone_nat_of_le_succ fun k ↦ (hk k).trans (hl k)
  have lt (k : ℕ) : t k ∈ K (k+1) := Finset.mem_insert_self _ _
  have lm {k m : ℕ} (h : k ≤ m) : L k ⊆ L m := by
    rcases h.eq_or_lt with rfl | h
    · exact Subset.rfl
    exact (hl k).trans ((hm h).trans (hk m))
  choose d hd using fun k ↦ shrink hp (t k) (L k) (hy k (K k))
  refine ⟨⟨t, d, fun k ↦ hx k (K k), ?_, ?_, ?_⟩⟩
  · intro k m hkm he
    have hj := hy m (K m) (t k) (hk m (hm hkm (lt k)))
    exact hj (Or.inl (he ▸ (A (t k)).mem (t k) 0))
  · intro i
    obtain ⟨k, he⟩ := hf (i, {i}, 0)
    refine ⟨k, fun m hkm ↦ hd m i (lm hkm (ls k (K k) ?_))⟩
    simp [F, he]
  intro i hc hs G n
  obtain ⟨k, he⟩ := hf (i, G, n)
  have h := lp k (K k)
  simp only [F, he] at h
  obtain ⟨m, hmn, hmiss, hsub⟩ := h hc hs
  refine ⟨m, hmn, fun j hj ↦ hmiss j (Finset.mem_union_left _ hj), ?_⟩
  refine disjoint_left.mpr fun y hyc hy ↦ ?_
  rcases hy with rfl | hy
  · exact hc.miss hp m hyc
  obtain ⟨p, hp'⟩ := mem_iUnion.mp hy
  rcases lt_or_ge p k with hpk | hkp
  · have hmem := Finset.mem_union_right G (hm hpk (lt p))
    exact disjoint_left.mp (hmiss (t p) hmem) hyc
      (Or.inl ((A (t p)).anti (t p) (Nat.zero_le (d p)) hp'))
  obtain ⟨j, hj, hy'⟩ := mem_iUnion₂.mp (hsub hyc)
  exact disjoint_left.mp (hd p j (lm hkp hj)) hp' hy'

end TopologyByExample.Escaping
