/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.OrderIsoNat
public import Mathlib.Order.Zorn
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Trees of infinite sets of natural numbers which split every infinite set

We consider families of infinite subsets of `ℕ` which form a tree with respect to inclusion modulo
finite sets: two members are nested modulo finite sets or have finite intersection, and there are no
infinite strictly ascending sequences. There is such a tree with the property that every infinite
set `E` has infinite intersections with infinitely many pairwise almost disjoint members. This is a
weak form of the base tree theorem of B. Balcar, J. Pelant and P. Simon; the proof here takes a tree
which is maximal with respect to end extension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.PathSpace

/-- Inclusion modulo finite sets. -/
def AlmostSub (s t : Set ℕ) : Prop := (s \ t).Finite

theorem AlmostSub.refl (s : Set ℕ) : AlmostSub s s := by
  rw [AlmostSub, sdiff_self]
  exact finite_empty

theorem AlmostSub.trans {s t u : Set ℕ} (h : AlmostSub s t) (h' : AlmostSub t u) :
    AlmostSub s u := by
  refine (h.union h').subset fun x hx ↦ ?_
  by_cases hxt : x ∈ t
  · exact Or.inr ⟨hxt, hx.2⟩
  · exact Or.inl ⟨hx.1, hxt⟩

theorem AlmostSub.of_subset {s t : Set ℕ} (h : s ⊆ t) : AlmostSub s t := by
  rw [AlmostSub, sdiff_eq_empty.2 h]
  exact finite_empty

/-- If `E` meets `s` in an infinite set and `s` is almost contained in `t`, then `E` meets `t` in an
infinite set. -/
theorem AlmostSub.inter_infinite {s t E : Set ℕ} (h : AlmostSub s t) (hE : (E ∩ s).Infinite) :
    (E ∩ t).Infinite := fun hfin ↦ hE <| (hfin.union h).subset fun x hx ↦ by
  by_cases hxt : x ∈ t
  · exact Or.inl ⟨hx.1, hxt⟩
  · exact Or.inr ⟨hx.2, hxt⟩

/-- A tree of infinite sets of natural numbers with respect to inclusion modulo finite sets. -/
structure IsTree (T : Set (Set ℕ)) : Prop where
  infinite : ∀ s ∈ T, s.Infinite
  nested : ∀ s ∈ T, ∀ t ∈ T, AlmostSub s t ∨ AlmostSub t s ∨ (s ∩ t).Finite
  antisymm : ∀ s ∈ T, ∀ t ∈ T, AlmostSub s t → AlmostSub t s → s = t
  wf : ∀ f : ℕ → Set ℕ, (∀ n, f n ∈ T) → (∀ n, AlmostSub (f n) (f (n + 1))) →
    ∃ n, f n = f (n + 1)

/-- `T'` is an end extension of `T`: no new member is above a member of `T`. -/
def EndExt (T T' : Set (Set ℕ)) : Prop :=
  T ⊆ T' ∧ ∀ s ∈ T, ∀ t ∈ T', AlmostSub s t → t ∈ T

/-- There is a tree which has no proper end extension. -/
theorem exists_maximal_tree : ∃ T, IsTree T ∧ ∀ T', IsTree T' → EndExt T T' → T' ⊆ T := by
  let r (A B : {T : Set (Set ℕ) // IsTree T}) : Prop := EndExt A.val B.val
  have hr : ∀ {A B C}, r A B → r B C → r A C := fun {A B C} h h' ↦
    ⟨h.1.trans h'.1, fun s hs t ht hst ↦ h.2 s hs t (h'.2 s (h.1 hs) t ht hst) hst⟩
  suffices hchain : ∀ c, IsChain r c → ∃ ub, ∀ a ∈ c, r a ub by
    obtain ⟨M, hM⟩ := exists_maximal_of_chains_bounded hchain hr
    exact ⟨M.val, M.property, fun T' hT' h ↦ (hM ⟨T', hT'⟩ h).1⟩
  intro c hc
  have hcom {A B : {T : Set (Set ℕ) // IsTree T}} (hA : A ∈ c) (hB : B ∈ c) : r A B ∨ r B A := by
    by_cases h : A = B
    · subst h
      exact Or.inl ⟨Subset.rfl, fun s _ t ht _ ↦ ht⟩
    · exact hc hA hB h
  have hpair {s t : Set ℕ} (hs : s ∈ ⋃ A ∈ c, A.val) (ht : t ∈ ⋃ A ∈ c, A.val) :
      ∃ A : {T : Set (Set ℕ) // IsTree T}, s ∈ A.val ∧ t ∈ A.val := by
    obtain ⟨A, hA, hsA⟩ := mem_iUnion₂.1 hs
    obtain ⟨B, hB, htB⟩ := mem_iUnion₂.1 ht
    rcases hcom hA hB with h | h
    · exact ⟨B, h.1 hsA, htB⟩
    · exact ⟨A, hsA, h.1 htB⟩
  have hend {A : {T : Set (Set ℕ) // IsTree T}} (hA : A ∈ c) (s) (hs : s ∈ A.val) (t)
      (ht : t ∈ ⋃ A ∈ c, A.val) (hst : AlmostSub s t) : t ∈ A.val := by
    obtain ⟨B, hB, htB⟩ := mem_iUnion₂.1 ht
    rcases hcom hA hB with h | h
    · exact h.2 s hs t htB hst
    · exact h.1 htB
  have htree : IsTree (⋃ A ∈ c, A.val) :=
    { infinite := fun s hs ↦ by
        obtain ⟨A, hsA, -⟩ := hpair hs hs
        exact A.property.infinite s hsA
      nested := fun s hs t ht ↦ by
        obtain ⟨A, hsA, htA⟩ := hpair hs ht
        exact A.property.nested s hsA t htA
      antisymm := fun s hs t ht ↦ by
        obtain ⟨A, hsA, htA⟩ := hpair hs ht
        exact A.property.antisymm s hsA t htA
      wf := fun f hf h ↦ by
        obtain ⟨A, hA, h0⟩ := mem_iUnion₂.1 (hf 0)
        refine A.property.wf f (fun n ↦ ?_) h
        induction n with
        | zero => exact h0
        | succ n ih => exact hend hA _ ih _ (hf _) (h n) }
  exact ⟨⟨_, htree⟩, fun A hA ↦ ⟨subset_iUnion₂_of_subset A hA Subset.rfl, hend hA⟩⟩

/-- An infinite set has an infinite subset with infinite complement in it. -/
theorem exists_half {E : Set ℕ} (hE : E.Infinite) :
    ∃ E₁ ⊆ E, E₁.Infinite ∧ (E \ E₁).Infinite := by
  let e := hE.natEmbedding
  have he : Function.Injective fun n ↦ (e n).val := Subtype.val_injective.comp e.injective
  refine ⟨range fun n ↦ (e (2 * n)).val, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (e _).property
  · exact infinite_range_of_injective fun m n h ↦ by
      have h1 : 2 * m = 2 * n := he h
      omega
  · refine (infinite_range_of_injective (f := fun n ↦ (e (2 * n + 1)).val) fun m n h ↦ by
      have h1 : 2 * m + 1 = 2 * n + 1 := he h
      omega).mono ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨(e _).property, ?_⟩
    rintro ⟨m, hm⟩
    have h1 : 2 * m = 2 * n + 1 := he hm
    omega

/-- There is a tree such that every infinite set `E` has infinite intersections with infinitely many
pairwise almost disjoint members. -/
theorem exists_splitting_tree : ∃ T, IsTree T ∧ ∀ E : Set ℕ, E.Infinite →
    ∃ u : ℕ → Set ℕ, (∀ n, u n ∈ T ∧ (E ∩ u n).Infinite) ∧
      ∀ m n, m ≠ n → (u m ∩ u n).Finite := by
  classical
  obtain ⟨T, hT, hmax⟩ := exists_maximal_tree
  refine ⟨T, hT, fun E hE ↦ ?_⟩
  by_cases hsplit : ∀ E' ⊆ E, E'.Infinite → ∃ t ∈ T, (E' ∩ t).Infinite ∧ (E' \ t).Infinite
  · -- every infinite subset is split: iterate
    have h1 (A : {A : Set ℕ // A ⊆ E ∧ A.Infinite}) := hsplit A.val A.property.1 A.property.2
    choose t ht hti htd using h1
    let next (A : {A : Set ℕ // A ⊆ E ∧ A.Infinite}) : {A : Set ℕ // A ⊆ E ∧ A.Infinite} :=
      ⟨A.val \ t A, sdiff_subset.trans A.property.1, htd A⟩
    let A : ℕ → {A : Set ℕ // A ⊆ E ∧ A.Infinite} := fun n ↦ next^[n] ⟨E, Subset.rfl, hE⟩
    have hA (n) : (A (n + 1)).val = (A n).val \ t (A n) := by
      simp only [A, Function.iterate_succ_apply']
      rfl
    have hanti (m n) (h : m ≤ n) : (A n).val ⊆ (A m).val := by
      induction n, h using Nat.le_induction with
      | base => exact Subset.rfl
      | succ n _ ih =>
        rw [hA]
        exact sdiff_subset.trans ih
    have hnot (m n) (h : m < n) : ¬ AlmostSub (t (A n)) (t (A m)) := fun hs ↦ by
      refine hs.inter_infinite (hti (A n)) ?_
      convert finite_empty
      refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
      have h2 := hanti (m + 1) n h hx.1
      rw [hA] at h2
      exact h2.2 hx.2
    have : IsTrans (Set ℕ) AlmostSub := ⟨fun _ _ _ ↦ AlmostSub.trans⟩
    obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq AlmostSub fun n ↦ t (A n)
    · obtain ⟨n, hn⟩ := hT.wf (fun n ↦ t (A (g n))) (fun n ↦ ht _)
        fun n ↦ hg n (n + 1) n.lt_succ_self
      exact absurd (hn ▸ AlmostSub.refl _) (hnot _ _ (g.strictMono n.lt_succ_self))
    · have h2 (m n) (h : m < n) : (t (A (g m)) ∩ t (A (g n))).Finite := by
        rcases hT.nested _ (ht (A (g m))) _ (ht (A (g n))) with h3 | h3 | h3
        · exact absurd h3 (hg m n h)
        · exact absurd h3 (hnot _ _ (g.strictMono h))
        · exact h3
      refine ⟨fun n ↦ t (A (g n)), fun n ↦ ⟨ht _, (hti _).mono
        (inter_subset_inter_left _ (A (g n)).property.1)⟩, fun m n hmn ↦ ?_⟩
      rcases hmn.lt_or_gt with h | h
      · exact h2 m n h
      · rw [inter_comm]
        exact h2 n m h
  · -- a subset which is not split gives an end extension
    push Not at hsplit
    obtain ⟨E', -, hE', hu⟩ := hsplit
    obtain ⟨E₁, h₁, hi₁, hd₁⟩ := exists_half hE'
    have hu' (s) (hs : s ∈ T) : (E' ∩ s).Finite ∨ AlmostSub E' s := by
      by_cases h : (E' ∩ s).Infinite
      · exact Or.inr (hu s hs h)
      · exact Or.inl (not_infinite.1 h)
    have hnot (s) (hs : s ∈ T) : ¬ AlmostSub s E₁ := fun h ↦ by
      have h2 := AlmostSub.inter_infinite (E := E') (h.trans (.of_subset h₁))
      rcases hu' s hs with h3 | h3
      · refine hT.infinite s hs ((h3.union h).subset fun x hx ↦ ?_)
        by_cases hx1 : x ∈ E₁
        · exact Or.inl ⟨h₁ hx1, hx⟩
        · exact Or.inr ⟨hx, hx1⟩
      · exact hd₁ (h3.trans h)
    have hor (s) (hs : s ∈ T) : AlmostSub E₁ s ∨ (E₁ ∩ s).Finite := by
      rcases hu' s hs with h3 | h3
      · exact Or.inr (h3.subset (inter_subset_inter_left _ h₁))
      · exact Or.inl ((AlmostSub.of_subset h₁).trans h3)
    have hmem : E₁ ∈ T := by
      refine hmax (insert E₁ T) ⟨?_, ?_, ?_, ?_⟩ ⟨subset_insert _ _, ?_⟩ (mem_insert _ _)
      · rintro s (rfl | hs)
        · exact hi₁
        · exact hT.infinite s hs
      · rintro s (rfl | hs) t (rfl | ht)
        · exact Or.inl (.refl _)
        · exact (hor t ht).imp_right Or.inr
        · rw [inter_comm]
          exact Or.inr (hor s hs)
        · exact hT.nested s hs t ht
      · rintro s (rfl | hs) t (rfl | ht) h h'
        · rfl
        · exact absurd h' (hnot t ht)
        · exact absurd h (hnot s hs)
        · exact hT.antisymm s hs t ht h h'
      · intro f hf h
        by_contra! hne
        have h2 (n) : f (n + 1) ∈ T := by
          rcases hf (n + 1) with h3 | h3
          · rcases hf n with h4 | h4
            · exact absurd (h4.trans h3.symm) (hne n)
            · exact absurd (h3 ▸ h n) (hnot _ h4)
          · exact h3
        obtain ⟨n, hn⟩ := hT.wf (fun n ↦ f (n + 1)) h2 fun n ↦ h (n + 1)
        exact hne _ hn
      · rintro s hs t (rfl | ht) h
        · exact absurd h (hnot s hs)
        · exact ht
    exact absurd (.refl _) (hnot E₁ hmem)

end TopologyByExample.OpenProblems.Resolved.PathSpace

end
