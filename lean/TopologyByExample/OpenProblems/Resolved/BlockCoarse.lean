/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.OKNotT
public import TopologyByExample.OpenProblems.Resolved.HigsonCorona

/-!
# The coarse structure of the block system

The blocks of `BlockSystem` define a coarse structure on `ℕ`: up to finitely many pairs,
related points are equal or lie in a common block of bounded size. It is finitary and metrizable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.HigsonImage

open LinkedMatrix LinkedFilters BlockSystem TopologyByExample.OpenProblems

/-! ### The coarse structure -/

/-- Pairs of equal points and pairs of points in a common block of size at most `n`. -/
def near (n : ℕ) : Set (ℕ × ℕ) := {p | p.1 = p.2 ∨ blk p.1 = blk p.2 ∧ size (blk p.1) ≤ n}

theorem near_mono {m n : ℕ} (h : m ≤ n) : near m ⊆ near n :=
  fun _ hp ↦ hp.imp_right fun hp ↦ ⟨hp.1, hp.2.trans h⟩

theorem near_symm {n x y : ℕ} (h : (x, y) ∈ near n) : (y, x) ∈ near n := by
  rcases h with h | ⟨h, h'⟩
  · exact Or.inl h.symm
  · exact Or.inr ⟨h.symm, by simpa only [← show blk x = blk y from h] using h'⟩

theorem near_trans {n x y z : ℕ} (h : (x, y) ∈ near n) (h' : (y, z) ∈ near n) :
    (x, z) ∈ near n := by
  rcases h with h | ⟨h, hs⟩
  · obtain rfl : x = y := h
    exact h'
  rcases h' with h' | ⟨h', -⟩
  · obtain rfl : y = z := h'
    exact Or.inr ⟨h, hs⟩
  · exact Or.inr ⟨h.trans h', hs⟩

/-- Every point is near to finitely many points, whose number is bounded. -/
theorem near_section (n x : ℕ) :
    {y | (x, y) ∈ near n}.Finite ∧ {y | (x, y) ∈ near n}.ncard ≤ n + 1 := by
  have hsub : {y | (x, y) ∈ near n} ⊆ insert x {y | blk y = blk x ∧ size (blk x) ≤ n} := by
    rintro y (h | h)
    · exact Or.inl (show x = y from h).symm
    · exact Or.inr ⟨h.1.symm, h.2⟩
  have hfin : {y | blk y = blk x ∧ size (blk x) ≤ n}.Finite :=
    (finite_block (blk x)).subset fun y hy ↦ hy.1
  refine ⟨(hfin.insert x).subset hsub, (ncard_le_ncard hsub (hfin.insert x)).trans
    ((ncard_insert_le _ _).trans (Nat.succ_le_succ ?_))⟩
  by_cases hs : size (blk x) ≤ n
  · have hle : {y | blk y = blk x ∧ size (blk x) ≤ n} ⊆ {y | blk y = blk x} := fun y hy ↦ hy.1
    exact (ncard_le_ncard hle (finite_block _)).trans
      ((ncard_block_le _).trans hs)
  · simp [hs]

/-- The coarse structure of the block system. -/
def blockCoarse : Set (Set (ℕ × ℕ)) := {E | ∃ n, (E \ near n).Finite}

theorem isCoarse_blockCoarse : QagtPartQ3.IsCoarseStructureOn ℕ blockCoarse := by
  refine ⟨⟨0, ?_⟩, ?_, ?_, ?_, ?_, fun x y ↦ ⟨0, (finite_singleton _).subset sdiff_subset⟩⟩
  · exact finite_empty.subset fun p hp ↦ hp.2 (Or.inl hp.1)
  · rintro E ⟨n, hn⟩ F hF
    exact ⟨n, hn.subset (sdiff_subset_sdiff_left hF)⟩
  · rintro E ⟨n, hn⟩ F ⟨m, hm⟩
    refine ⟨max n m, (hn.union hm).subset ?_⟩
    rintro p ⟨h | h, hp⟩
    · exact Or.inl ⟨h, fun h' ↦ hp (near_mono (le_max_left _ _) h')⟩
    · exact Or.inr ⟨h, fun h' ↦ hp (near_mono (le_max_right _ _) h')⟩
  · rintro E ⟨n, hn⟩
    refine ⟨n, (hn.image Prod.swap).subset ?_⟩
    rintro ⟨x, y⟩ ⟨h, hp⟩
    exact ⟨(y, x), ⟨h, fun h' ↦ hp (near_symm h')⟩, rfl⟩
  · rintro E ⟨n, hn⟩ F ⟨m, hm⟩
    set k := max n m
    have hE : (E \ near k).Finite := hn.subset fun p hp ↦
      ⟨hp.1, fun h ↦ hp.2 (near_mono (le_max_left _ _) h)⟩
    have hF : (F \ near k).Finite := hm.subset fun p hp ↦
      ⟨hp.1, fun h ↦ hp.2 (near_mono (le_max_right _ _) h)⟩
    have hsec (S : Set ℕ) (hS : S.Finite) : (⋃ y ∈ S, {z | (y, z) ∈ near k}).Finite :=
      hS.biUnion fun y _ ↦ (near_section k y).1
    let P := Prod.fst '' (E \ near k)
    let Q := Prod.snd '' (E \ near k)
    let P' := Prod.fst '' (F \ near k)
    let Q' := Prod.snd '' (F \ near k)
    have hP : P.Finite := hE.image _
    have hQ : Q.Finite := hE.image _
    have hP' : P'.Finite := hF.image _
    have hQ' : Q'.Finite := hF.image _
    refine ⟨k, ((hP.union (hsec _ hP')).prod (hQ'.union (hsec _ hQ))).subset ?_⟩
    rintro ⟨x, z⟩ ⟨⟨y, hxy, hyz⟩, hxz⟩
    by_cases h1 : (x, y) ∈ near k
    · have h2 : (y, z) ∉ near k := fun h ↦ hxz (near_trans h1 h)
      exact ⟨Or.inr (mem_iUnion₂.2 ⟨y, ⟨(y, z), ⟨hyz, h2⟩, rfl⟩, near_symm h1⟩),
        Or.inl ⟨(y, z), ⟨hyz, h2⟩, rfl⟩⟩
    · refine ⟨Or.inl ⟨(x, y), ⟨hxy, h1⟩, rfl⟩, ?_⟩
      by_cases h2 : (y, z) ∈ near k
      · exact Or.inr (mem_iUnion₂.2 ⟨y, ⟨(x, y), ⟨hxy, h1⟩, rfl⟩, h2⟩)
      · exact Or.inl ⟨(y, z), ⟨hyz, h2⟩, rfl⟩

theorem isFinitary_blockCoarse : QagtPartQ3.IsFinitaryCoarseNat blockCoarse := by
  refine ⟨isCoarse_blockCoarse, ?_⟩
  rintro E ⟨n, hn⟩
  have key (S : ℕ → Set ℕ) (T : Set ℕ) (hT : T.Finite)
      (hS : ∀ x, S x ⊆ {y | (x, y) ∈ near n} ∪ T) (x : ℕ) :
      (S x).Finite ∧ (S x).ncard ≤ n + 1 + T.ncard := by
    have hf := (near_section n x).1.union hT
    exact ⟨hf.subset (hS x), (ncard_le_ncard (hS x) hf).trans
      ((ncard_union_le _ _).trans (Nat.add_le_add_right (near_section n x).2 _))⟩
  let P := Prod.fst '' (E \ near n)
  let Q := Prod.snd '' (E \ near n)
  have h1 := key (fun x ↦ {y | (x, y) ∈ E}) Q (hn.image _) fun x y hy ↦ by
    by_cases h : (x, y) ∈ near n
    · exact Or.inl h
    · exact Or.inr ⟨(x, y), ⟨hy, h⟩, rfl⟩
  have h2 := key (fun x ↦ {y | (y, x) ∈ E}) P (hn.image _) fun x y hy ↦ by
    by_cases h : (y, x) ∈ near n
    · exact Or.inl (near_symm h)
    · exact Or.inr ⟨(y, x), ⟨hy, h⟩, rfl⟩
  refine ⟨n + 1 + max Q.ncard P.ncard, fun x ↦ ⟨(h1 x).1, (h1 x).2.trans ?_, (h2 x).1,
    (h2 x).2.trans ?_⟩⟩
  · exact Nat.add_le_add_left (le_max_left _ _) _
  · exact Nat.add_le_add_left (le_max_right _ _) _

theorem isMetrizable_blockCoarse : QagtPartQ3.IsMetrizableCoarseNat blockCoarse := by
  refine ⟨range fun t : ℕ × Finset (ℕ × ℕ) ↦ near t.1 ∪ t.2, ?_, countable_range _, ?_⟩
  · rintro _ ⟨⟨n, s⟩, rfl⟩
    refine ⟨n, s.finite_toSet.subset ?_⟩
    rintro p ⟨h | h, hp⟩
    · exact absurd h hp
    · exact h
  · rintro E ⟨n, hn⟩
    refine ⟨_, ⟨(n, hn.toFinset), rfl⟩, fun p hp ↦ ?_⟩
    by_cases h : p ∈ near n
    · exact Or.inl h
    · exact Or.inr (by simpa using ⟨hp, h⟩)

end TopologyByExample.OpenProblems.Resolved.HigsonImage

end
