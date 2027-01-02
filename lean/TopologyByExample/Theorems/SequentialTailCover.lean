/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialTailSplitting

/-!
# Shrinking the tail of a point-finite cover

Split off one member at a time over a closed set missed by a sufficiently
long initial segment. Each new member is disjoint from the entire later
remainder near the chosen compact image. The neighbourhood can depend
on the member. Point-finiteness ensures that no point is lost.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X] {K : Set X} {W : ℕ → Set X}

/-- The part covered by members from index n onwards. -/
@[expose] def tail (W : ℕ → Set X) (n : ℕ) : Set X :=
  {x | ∃ j, n ≤ j ∧ x ∈ W j}

theorem isOpen_tail (ho : ∀ i, IsOpen (W i)) (n : ℕ) : IsOpen (tail W n) := by
  have : tail W n = ⋃ j ≥ n, W j := by ext; simp [tail]
  rw [this]
  exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho _

/-- The closed part still to be covered after keeping the first n sets. -/
@[expose] def residue (W : ℕ → Set X) (n : ℕ) : Set X :=
  {x | ∀ j < n, x ∉ W j}

theorem isClosed_residue (ho : ∀ i, IsOpen (W i)) (n : ℕ) : IsClosed (residue W n) := by
  have : residue W n = (⋃ j < n, W j)ᶜ := by ext; simp [residue]
  rw [this]
  exact (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho _).isClosed_compl

/-- Each late member misses all its successors near K. -/
@[expose] def SeparatedTail (K : Set X) (W : ℕ → Set X) (k : ℕ) : Prop :=
  ∀ i ≥ k, ∃ O : Set X, IsOpen O ∧ K ⊆ O ∧ ∀ x ∈ O, x ∈ W i → x ∉ tail W (i + 1)

/-- The bound on the compact test set used in the binary shrinking argument. -/
@[expose] def BoundedCore (K : Set X) : Prop :=
  ∀ D : ℕ → Set X, Antitone D → (∀ n, IsClosed (D n)) → (∀ x, ∃ n, x ∉ D n) →
    ∃ n, Disjoint (closure (K ∩ Core D)) (D n)

private structure Remainder (W : ℕ → Set X) (k i : ℕ) where
  B : Set X
  R : Set X
  closed : IsClosed B
  sub : B ⊆ residue W k
  isOpen : IsOpen R
  covered : B ⊆ R ∩ tail W i

variable [DimAtMostOneSpace X]

/-- Refine the later members over the part missed by a finite initial segment.
The segment can be required to have any prescribed minimum length. -/
theorem separated_tail (ho : ∀ i, IsOpen (W i)) (hc : ∀ x, ∃ i, x ∈ W i)
    (hf : ∀ x, ∃ i, x ∉ tail W i) (hk : IsCompact K) (hb : BoundedCore K) (m : ℕ) :
    ∃ (k : ℕ) (V : ℕ → Set X), m ≤ k ∧ (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ W i) ∧
      residue W k ⊆ tail V k ∧ SeparatedTail K V k := by
  have hd : Antitone (residue W) := fun _ _ h _ hx j hj ↦ hx j (hj.trans_le h)
  have he (x : X) : ∃ n, x ∉ residue W n := by
    obtain ⟨i, hi⟩ := hc x
    exact ⟨i + 1, fun h ↦ h i (Nat.lt_succ_self _) hi⟩
  obtain ⟨n, hs⟩ := split_tail hd (isClosed_residue ho) he hk (hb _ hd (isClosed_residue ho) he)
  let k := max m n
  have step (i : ℕ) (s : Remainder W k i) :
      ∃ (P : Set X) (t : Remainder W k (i + 1)), IsOpen P ∧ P ⊆ s.R ∩ W i ∧
        t.R ⊆ s.R ∧ t.B = s.B \ P ∧
        ∃ O : Set X, IsOpen O ∧ K ⊆ O ∧ ∀ x ∈ O, x ∈ P → x ∉ t.R := by
    let U := s.R ∩ W i
    let V := s.R ∩ tail W (i + 1)
    have hcov : s.B ⊆ U ∪ V := by
      intro x hx
      obtain ⟨hr, j, hj, hxj⟩ := s.covered hx
      rcases hj.eq_or_lt with rfl | h
      · exact Or.inl ⟨hr, hxj⟩
      exact Or.inr ⟨hr, j, h, hxj⟩
    have hmiss : Disjoint (s.B \ V) (residue W (i + 1)) :=
      disjoint_left.mpr fun _ hx hy ↦ hy i (Nat.lt_succ_self _) ((hcov hx.1).resolve_right hx.2).2
    obtain ⟨P, Q, O, hp, hq, hO, hp', hq', hPQ, hK, hsep⟩ :=
      hs s.B U V (s.sub.trans (hd (le_max_right ..))) s.closed
        (s.isOpen.inter (ho i)) (s.isOpen.inter (isOpen_tail ho _)) hcov ⟨_, hmiss⟩
    have hnew : s.B \ P ⊆ Q ∩ tail W (i + 1) := by
      intro x hx
      have hy := (hPQ hx.1).resolve_left hx.2
      exact ⟨hy, (hq' hy).2⟩
    exact ⟨P, ⟨_, _, s.closed.sdiff hp, sdiff_subset.trans s.sub, hq, hnew⟩, hp, hp',
      hq'.trans inter_subset_left, rfl, O, hO, hK, hsep⟩
  choose P r hp hsub hr hB hsep using step
  let s₀ : Remainder W k 0 :=
    ⟨residue W k, univ, isClosed_residue ho _, Subset.rfl, isOpen_univ, fun x _ ↦ by
      obtain ⟨i, hi⟩ := hc x
      exact ⟨mem_univ _, i, Nat.zero_le _, hi⟩⟩
  let s : ∀ i, Remainder W k i := Nat.rec s₀ r
  let V (i : ℕ) := P i (s i)
  have hm : Antitone (fun i ↦ (s i).R) := antitone_nat_of_succ_le fun i ↦ hr i (s i)
  refine ⟨k, V, le_max_left .., fun i ↦ hp i (s i),
    fun i ↦ (hsub i (s i)).trans inter_subset_right, ?_, ?_⟩
  · intro x hx
    by_contra hn
    have hall (i : ℕ) : x ∈ (s i).B := by
      induction i with
      | zero => exact hx
      | succ i ih =>
        rw [show (s (i + 1)).B = (s i).B \ V i from hB i (s i)]
        refine ⟨ih, fun h ↦ ?_⟩
        exact hn ⟨i, le_of_not_gt fun hlt ↦ hx i hlt (hsub i (s i) h).2, h⟩
    obtain ⟨i, hi⟩ := hf x
    exact hi ((s i).covered (hall i)).2
  · intro i _
    obtain ⟨O, hO, hK, h⟩ := hsep i (s i)
    refine ⟨O, hO, hK, ?_⟩
    rintro x hx hi ⟨j, hj, hxj⟩
    exact h x hx hi (hm hj (hsub j (s j) hxj).1)

end TopologyByExample.TailDimension
