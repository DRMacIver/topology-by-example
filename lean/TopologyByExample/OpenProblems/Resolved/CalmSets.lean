/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockSystem

/-!
# Calm sets of a block system

A set of points of the block system of `BlockSystem` is *calm* if for each `m` it splits only
finitely many blocks of size `m`. Modulo finite sets the calm sets form a Boolean algebra with the
countable separation property and without countable limits.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.CoronaCH

open BlockSystem

/-- The set `A` splits the block `i`. -/
def Splits (A : Set ℕ) (i : Block) : Prop := ∃ x y, blk x = i ∧ blk y = i ∧ x ∈ A ∧ y ∉ A

/-- For each `m`, only finitely many blocks of size `m` are split by `A`. -/
def Calm (A : Set ℕ) : Prop := ∀ m, {i | size i = m ∧ Splits A i}.Finite

theorem Calm.compl {A : Set ℕ} (h : Calm A) : Calm Aᶜ := fun m ↦
  (h m).subset fun _ ⟨hi, x, y, hx, hy, hxA, hyA⟩ ↦ ⟨hi, y, x, hy, hx, not_not.1 hyA, hxA⟩

theorem Calm.inter {A B : Set ℕ} (hA : Calm A) (hB : Calm B) : Calm (A ∩ B) := fun m ↦ by
  refine ((hA m).union (hB m)).subset ?_
  rintro i ⟨hi, x, y, hx, hy, hxA, hyA⟩
  by_cases h : y ∈ A
  · exact Or.inr ⟨hi, x, y, hx, hy, hxA.2, fun h' ↦ hyA ⟨h, h'⟩⟩
  · exact Or.inl ⟨hi, x, y, hx, hy, hxA.1, h⟩

/-- A union of blocks is calm. -/
theorem calm_preimage (J : Set Block) : Calm (blk ⁻¹' J) := fun _ ↦
  finite_empty.subset fun _ ⟨_, _, _, hx, hy, hxA, hyA⟩ ↦
    hyA (show blk _ ∈ J from hy ▸ hx ▸ hxA)

theorem calm_univ : Calm univ := calm_preimage univ

theorem Calm.biInter {ι : Type*} (s : Finset ι) {A : ι → Set ℕ} (hA : ∀ i ∈ s, Calm (A i)) :
    Calm (⋂ i ∈ s, A i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using calm_univ
  | insert i s _ ih =>
    rw [Finset.set_biInter_insert]
    exact (hA i (Finset.mem_insert_self _ _)).inter
      (ih fun j hj ↦ hA j (Finset.mem_insert_of_mem hj))

/-- The blocks of bounded size split by a calm set are finite in number. -/
theorem Calm.finite_le {A : Set ℕ} (h : Calm A) (m : ℕ) :
    {i | size i ≤ m ∧ Splits A i}.Finite := by
  refine ((finite_le_nat m).biUnion fun k _ ↦ h k).subset ?_
  rintro i ⟨hi, hs⟩
  exact mem_iUnion₂.2 ⟨size i, hi, rfl, hs⟩

/-- Finitely many blocks have only finitely many points. -/
theorem finite_points {J : Set Block} (hJ : J.Finite) : (blk ⁻¹' J).Finite :=
  (hJ.biUnion fun i _ ↦ finite_block i).subset fun x hx ↦
    mem_iUnion₂.2 ⟨blk x, hx, rfl⟩

/-- An infinite set meets infinitely many blocks. -/
theorem infinite_blocks {S : Set ℕ} (hS : S.Infinite) : (blk '' S).Infinite := fun h ↦
  hS ((finite_points h).subset (subset_preimage_image blk S))

/-- An infinite set of points is split into two infinite parts by a union of blocks. -/
theorem exists_split {S : Set ℕ} (hS : S.Infinite) :
    ∃ A, Calm A ∧ (S ∩ A).Infinite ∧ (S \ A).Infinite := by
  let f := (infinite_blocks hS).natEmbedding
  have hf (n : ℕ) : ∃ x ∈ S, blk x = (f n).val := (f n).property
  choose x hx hxf using hf
  have hinj {m n : ℕ} (h : blk (x m) = blk (x n)) : m = n :=
    f.injective (Subtype.ext (by rw [← hxf, ← hxf, h]))
  refine ⟨blk ⁻¹' range (fun n ↦ blk (x (2 * n))), calm_preimage _, ?_, ?_⟩
  · refine infinite_of_injective_forall_mem (f := fun n ↦ x (2 * n)) (fun m n h ↦ ?_)
      fun n ↦ ⟨hx _, n, rfl⟩
    have := hinj (congrArg blk h)
    omega
  · refine infinite_of_injective_forall_mem (f := fun n ↦ x (2 * n + 1)) (fun m n h ↦ ?_)
      fun n ↦ ⟨hx _, ?_⟩
    · have := hinj (congrArg blk h)
      omega
    · rintro ⟨k, hk⟩
      have := hinj hk
      omega

/-- Two sequences of calm sets which are almost disjoint from each other are separated by a calm
set. -/
theorem exists_separation {A B : ℕ → Set ℕ} (hA : ∀ k, Calm (A k))
    (hAB : ∀ k l, (A k ∩ B l).Finite) :
    ∃ C, Calm C ∧ (∀ k, (A k \ C).Finite) ∧ ∀ l, (B l ∩ C).Finite := by
  let G (k : ℕ) (i : Block) : Prop := (∀ k' ≤ k, ∀ l ≤ k, ∀ x, blk x = i → x ∉ A k' ∩ B l) ∧
    ∀ k' ≤ k, size i ≤ k → ¬ Splits (A k') i
  have hG (k : ℕ) : {i | ¬ G k i}.Finite := by
    have h1 : (⋃ k' ∈ Iic k, ⋃ l ∈ Iic k, blk '' (A k' ∩ B l)).Finite :=
      (finite_Iic k).biUnion fun k' _ ↦ (finite_Iic k).biUnion fun l _ ↦ (hAB k' l).image _
    have h2 : (⋃ k' ∈ Iic k, {i | size i ≤ k ∧ Splits (A k') i}).Finite :=
      (finite_Iic k).biUnion fun k' _ ↦ (hA k').finite_le k
    refine (h1.union h2).subset fun i hi ↦ ?_
    by_contra hcon
    rw [mem_union, not_or] at hcon
    refine hi ⟨fun k' hk' l hl x hx hxAB ↦ hcon.1 ?_, fun k' hk' hs hsp ↦ hcon.2 ?_⟩
    · exact mem_iUnion₂.2 ⟨k', hk', mem_iUnion₂.2 ⟨l, hl, x, hxAB, hx⟩⟩
    · exact mem_iUnion₂.2 ⟨k', hk', hs, hsp⟩
  refine ⟨{x | ∃ k, x ∈ A k ∧ G k (blk x)}, fun m ↦ ?_, fun k ↦ ?_, fun l ↦ ?_⟩
  · refine ((finite_lt_nat m).biUnion fun k _ ↦ hA k m).subset ?_
    rintro i ⟨hi, x, y, rfl, hy, ⟨k, hxk, hk⟩, hyC⟩
    have hs : Splits (A k) (blk x) := ⟨x, y, rfl, hy, hxk, fun h ↦ hyC ⟨k, h, hy ▸ hk⟩⟩
    have hkm : k < m := by
      by_contra h
      exact hk.2 k le_rfl (hi.trans_le (not_lt.1 h)) hs
    exact mem_iUnion₂.2 ⟨k, hkm, hi, hs⟩
  · refine (finite_points (hG k)).subset fun x hx ↦ ?_
    exact fun h ↦ hx.2 ⟨k, hx.1, h⟩
  · refine ((finite_lt_nat l).biUnion fun k _ ↦ hAB k l).subset ?_
    rintro x ⟨hxl, k, hxk, hk⟩
    have hkl : k < l := by
      by_contra h
      exact hk.1 k le_rfl l (not_lt.1 h) x rfl ⟨hxk, hxl⟩
    exact mem_iUnion₂.2 ⟨k, hkl, hxk, hxl⟩

/-- A decreasing sequence of infinite calm sets has an infinite calm pseudointersection. -/
theorem exists_pseudointersection {A : ℕ → Set ℕ} (hA : ∀ k, Calm (A k)) (hanti : Antitone A)
    (hinf : ∀ k, (A k).Infinite) : ∃ C, Calm C ∧ C.Infinite ∧ ∀ k, (C \ A k).Finite := by
  classical
  have step (n : ℕ) (J : Finset Block) : ∃ x ∈ A n, blk x ∉ J ∧
      (size (blk x) ≤ n → ¬ Splits (A n) (blk x)) := by
    have hfin := J.finite_toSet.union ((hA n).finite_le n)
    obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := ((infinite_blocks (hinf n)).sdiff hfin).nonempty
    rw [mem_union, not_or] at hx'
    exact ⟨x, hx, hx'.1, fun h h' ↦ hx'.2 ⟨h, h'⟩⟩
  choose next hnext hnew hsplit using step
  let s : ℕ → Finset Block × ℕ := fun n ↦
    n.rec (∅, 0) fun n r ↦ (insert (blk (next n r.1)) r.1, next n r.1)
  let x : ℕ → ℕ := fun n ↦ next n (s n).1
  have hmono : Monotone fun n ↦ (s n).1 := monotone_nat_of_le_succ fun n ↦
    Finset.subset_insert _ _
  have hmem (n : ℕ) : blk (x n) ∈ (s (n + 1)).1 := Finset.mem_insert_self _ _
  have hne {m n : ℕ} (h : m < n) : blk (x m) ≠ blk (x n) := fun h' ↦
    hnew n (s n).1 (h' ▸ hmono (Nat.succ_le_of_lt h) (hmem m))
  have hinj {m n : ℕ} (h : blk (x m) = blk (x n)) : m = n := by
    rcases lt_trichotomy m n with h' | h' | h'
    · exact absurd h (hne h')
    · exact h'
    · exact absurd h.symm (hne h')
  refine ⟨{y | ∃ n, blk y = blk (x n) ∧ y ∈ A n}, fun m ↦ ?_, ?_, fun k ↦ ?_⟩
  · refine ((finite_lt_nat m).image fun n ↦ blk (x n)).subset ?_
    rintro i ⟨hi, y, z, rfl, hz, ⟨n, hyn, hyA⟩, hzC⟩
    refine ⟨n, ?_, hyn.symm⟩
    by_contra h
    refine hsplit n (s n).1 ?_ ⟨y, z, hyn, hz.trans hyn, hyA, fun h' ↦ hzC ⟨n, hz.trans hyn, h'⟩⟩
    change size (blk (x n)) ≤ n
    rw [← hyn, hi]
    exact not_lt.1 h
  · exact infinite_of_injective_forall_mem (f := x) (fun m n h ↦ hinj (congrArg blk h))
      fun n ↦ ⟨n, rfl, hnext n _⟩
  · refine (finite_points ((finite_lt_nat k).image fun n ↦ blk (x n))).subset ?_
    rintro y ⟨⟨n, hyn, hyA⟩, hyk⟩
    refine ⟨n, ?_, hyn.symm⟩
    by_contra h
    exact hyk (hanti (not_lt.1 h) hyA)

end TopologyByExample.OpenProblems.Resolved.CoronaCH

end
