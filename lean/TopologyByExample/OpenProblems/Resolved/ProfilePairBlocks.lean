/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Tactic

/-!
# Sparse patterns on a marked countable subset

Mark countably many disjoint finite blocks of unbounded sizes in an
uncountable index set. We allow patterns having a uniformly bounded
number of negative signs in each block. A family of finite sets
avoiding arbitrary prescribed finite sets admits a disjoint sequence
that a single sparse pattern meets in one point per term.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SparsePairing


@[expose] public noncomputable section

/-- Marked indices together with a continuum of auxiliary indices. -/
abbrev Index := (ℕ × ℕ) ⊕ ℝ

/-- The ith marked index with first coordinate n. -/
def mark (n i : ℕ) : Index := .inl (n,i)

/-- The finite set of marked indices tested at stage n. -/
def block (n : ℕ) : Finset Index :=
  (Finset.range n).image (mark n)

theorem blockCard (n : ℕ) : (block n).card = n := by
  rw [block,Finset.card_image_of_injective _ (show Injective (mark n) from
    fun i j h => by simpa [mark] using h),Finset.card_range]

/-- Read the first coordinate, using zero for auxiliary indices. -/
def which : Index → ℕ := Sum.elim Prod.fst (fun _ => 0)

theorem whichBlock {n : ℕ} {i : Index} (h : i ∈ block n) : which i = n := by
  obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp h
  rfl

open Classical in
/-- Restrict a set of indices to a single block. -/
def onBlock (T : Set Index) (n : ℕ) := (block n).filter (· ∈ T)

/-- Uniform boundedness of the number of indices in each block. -/
def Sparse (T : Set Index) := ∃ k : ℕ, ∀ n, (onBlock T n).card ≤ k

theorem sparseFinite {T : Set Index} (h : T.Finite) : Sparse T := by
  classical
  refine ⟨h.toFinset.card,fun n => Finset.card_le_card fun i hi => ?_⟩
  exact h.mem_toFinset.mpr (Finset.mem_filter.mp hi).2

theorem Sparse.subset {T U : Set Index} (h : Sparse T) (hu : U ⊆ T) : Sparse U := by
  classical
  obtain ⟨k,hk⟩ := h
  refine ⟨k, fun n => le_trans (Finset.card_le_card ?_) (hk n)⟩
  exact Finset.monotone_filter_right _ (fun _ _ h => hu h)

theorem Sparse.union {T U : Set Index} (h : Sparse T) (hu : Sparse U) :
    Sparse (T ∪ U) := by
  classical
  obtain ⟨k,hk⟩ := h
  obtain ⟨l,hl⟩ := hu
  refine ⟨k+l,fun n => ?_⟩
  have he : onBlock (T ∪ U) n = onBlock T n ∪ onBlock U n := by
    ext
    simp [onBlock,and_or_left]
  rw [he]
  exact (Finset.card_union_le _ _).trans (Nat.add_le_add (hk n) (hl n))

/-- Adjoin the blocks selected by the indices of a finite set. -/
def expand (F : Finset Index) := F ∪ F.biUnion fun i => block (which i)

theorem expandSelf (F) : F ⊆ expand F := Finset.subset_union_left

private def chooseDisjoint (f : Finset Index → Finset Index) (n : ℕ) : Finset Index :=
  f (Finset.univ.biUnion fun i : Fin n => expand (chooseDisjoint f i.val))
termination_by n
decreasing_by exact i.isLt

theorem select (P : Finset Index → Prop)
    (hp : ∀ F : Finset Index, ∃ s, P s ∧ s.Nonempty ∧ Disjoint s F) :
    ∃ (s : ℕ → Finset Index) (t : ℕ → Index), (∀ n, P (s n)) ∧
      Pairwise (fun n m => Disjoint (s n) (s m)) ∧
      (∀ n, t n ∈ s n) ∧ Sparse (range t) := by
  classical
  choose f hf using hp
  let s := chooseDisjoint f
  have hs (n : ℕ) : P (s n) ∧ (s n).Nonempty ∧
      Disjoint (s n) (Finset.univ.biUnion fun i : Fin n => expand (s i)) := by
    unfold s
    rw [chooseDisjoint]
    exact hf _
  choose t ht using fun n => (hs n).2.1
  have hd (n m : ℕ) (h : n < m) : Disjoint (s m) (expand (s n)) := by
    apply (hs m).2.2.mono_right
    exact fun i hi => Finset.mem_biUnion.mpr ⟨⟨n,h⟩,Finset.mem_univ _,hi⟩
  refine ⟨s,t,fun n => (hs n).1,?_,ht,1,fun k => Finset.card_le_one.mpr ?_⟩
  · intro n m h
    rcases h.lt_or_gt with h | h
    · exact ((hd n m h).mono_right (expandSelf _)).symm
    exact (hd m n h).mono_right (expandSelf _)
  intro i hi j hj
  obtain ⟨hi,⟨n,rfl⟩⟩ := Finset.mem_filter.mp hi
  obtain ⟨hj,⟨m,rfl⟩⟩ := Finset.mem_filter.mp hj
  have h (a b : ℕ) (ha : t a ∈ block k) (hb : t b ∈ block k) : ¬ a < b := by
    intro hab
    apply Finset.disjoint_left.mp (hd a b hab) (ht b)
    refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨t a,ht a,?_⟩)
    rwa [whichBlock ha]
  exact congrArg t (le_antisymm (not_lt.mp (h m n hj hi)) (not_lt.mp (h n m hi hj)))

end

end TopologyByExample.OpenProblems.Resolved.SparsePairing
