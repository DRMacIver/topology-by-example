/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Thinning.Finite
public import TopologyByExample.Theorems.BorelGaps.Diagonal
import TopologyByExample.Theorems.BorelGaps.Direct.Joint
import TopologyByExample.Theorems.Transversal.Separation.Ideals

/-!
# Fixing the digits of one code

Keep a region K, a set W of parameters and a finite set L of labels.
The parameters must still cover any member of the given family inside K,
together with L. For a chosen next label each ultrafilter on K supplies
a refinement fixing one more digit. Finitely many suffice up to an error
in the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.Alpha.Transversal.Separation.Thinning

variable {X : Type} {g : Direct.Code → Set X} {H : Order.Ideal (Set X)}

private structure State (g : Direct.Code → Set X) where
  K : Set X
  W : Set Direct.Code
  L : Set X
  finite : L.Finite
  covers : Direct.Covers (range g) g K W L

private def root (g : Direct.Code → Set X) : State g where
  K := univ
  W := univ
  L := ∅
  finite := finite_empty
  covers := by
    rintro B ⟨b, rfl⟩ _
    exact ⟨b, mem_univ _, empty_subset _, Subset.rfl⟩

private structure Step (n : ℕ) (s : State g) (d : X) (t : State g) : Prop where
  subset : t.W ⊆ s.W
  fixed : ∀ a ∈ t.W, ∀ b ∈ t.W, a n = b n
  labels : t.L = insert d s.L

/-- For some digit m, the old cofinality condition persists on the
m-th diagonal set, even after requiring one more label. -/
private theorem refine_at (hi : Bipolar (range g)) (n : ℕ) (s : State g) {d : X} (hd : d ∈ s.K)
    {μ : Ultrafilter X} (hk : s.K ∈ μ) (ha : DiagonalAt (range g) μ) :
    ∃ t : State g, Step n s d t ∧ t.K ∈ μ := by
  obtain ⟨D, hD, -, hu⟩ := ha
  obtain ⟨m, hm⟩ := s.covers.refine hd (D := fun m ↦ s.K ∩ D m)
    (fun _ ↦ inter_subset_left) (fun B hb hs ↦ hi.union (hi.finite_mem (finite_singleton _))
      (hu B hb fun m ↦ (hs m).trans inter_subset_right)) n
  exact ⟨⟨_, _, _, s.finite.insert d, hm⟩, ⟨fun _ h ↦ h.1,
    fun _ h _ h' ↦ h.2.trans h'.2.symm, rfl⟩, inter_mem hk (hD m)⟩

private theorem children (hi : Bipolar (range g))
    (ha : ∀ μ : Ultrafilter X, (∀ V ∈ μ, V ∉ H) → DiagonalAt (range g) μ)
    (n : ℕ) (s : State g) (d : s.K) :
    ∃ T : Set (State g), T.Finite ∧ (∀ t ∈ T, Step n s d t) ∧ (s.K \ ⋃ t ∈ T, t.K) ∈ H :=
  finite_cover State.K (Step n s d) fun μ hμ hk ↦
    refine_at hi n s d.property hk (ha μ hμ)

/-- A path with fresh labels cannot stay inside a member of the orthogonal. -/
private theorem no_path (hi : Bipolar (range g)) (hg : ∀ x, IsClosed {b | x ∈ g b})
    {A : Set X} (ha : A ∈ orth (range g)) (s : ℕ → State g)
    (hs : ∀ n, ∃ d ∈ A, d ∉ (s n).L ∧ Step n (s n) d (s (n + 1))) : False := by
  choose d hd hn ht using hs
  have hl : Monotone fun n ↦ (s n).L := monotone_nat_of_le_succ fun n ↦
    (ht n).labels.symm ▸ subset_insert (d n) (s n).L
  obtain ⟨b, hb⟩ := Direct.limit_code hg hl (fun n ↦ (s n).W)
    (antitone_nat_of_succ_le fun n ↦ (ht n).subset) (fun n ↦ (ht n).fixed) (by
      intro n
      obtain ⟨a, hw, hc, -⟩ := (s n).covers _ (hi.finite_mem finite_empty) (empty_subset _)
      exact ⟨a, hw, hc⟩)
  have hm (n) : d n ∈ (s (n + 1)).L := (ht n).labels.symm ▸ mem_insert _ _
  have hne (n m) (h : n < m) : d n ≠ d m := fun he ↦
    hn m (he ▸ hl h (hm n) : d m ∈ (s m).L)
  have hinj : Function.Injective d := fun n m h ↦
    le_antisymm (le_of_not_gt fun h' ↦ hne m n h' h.symm)
      (le_of_not_gt fun h' ↦ hne n m h' h)
  exact infinite_range_of_injective hinj ((ha _ (mem_range_self b)).subset
    (range_subset_iff.mpr fun n ↦ ⟨hd n, hb (mem_iUnion_of_mem (n + 1) (hm n))⟩))

/-- Countably many members of the ideal detect the infinite sets in
the orthogonal. This step uses closed membership tests and availability
of diagonal unions at the specified ultrafilters. -/
public theorem remainders [Countable X] {g : (ℕ → ℕ) → Set X}
    (hi : Bipolar (range g)) (hg : ∀ x, IsClosed {b | x ∈ g b})
    (ha : ∀ μ : Ultrafilter X, (∀ V ∈ μ, V ∉ H) → DiagonalAt (range g) μ) :
    ∃ E : Set (Set X), E.Countable ∧ (∀ V ∈ E, V ∈ H) ∧
      ∀ A ∈ orth (range g), A.Infinite → ∃ V ∈ E, (A ∩ V).Infinite := by
  choose T hf ht hr using children hi ha
  let R : ℕ → Set (State g) := Nat.rec {root g} fun n S ↦
    ⋃ s ∈ S, ⋃ d : s.K, T n s d
  have hc (n) : (R n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.biUnion fun s _ ↦ countable_iUnion fun d ↦ (hf n s d).countable
  let V (n : ℕ) (s : State g) (d : s.K) := s.K \ ⋃ t ∈ T n s d, t.K
  let E := ⋃ n, ⋃ s ∈ R n, range (V n s)
  refine ⟨E, countable_iUnion fun n ↦ (hc n).biUnion fun _ _ ↦ countable_range _, ?_, ?_⟩
  · intro U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    obtain ⟨s, -, d, rfl⟩ := mem_iUnion₂.mp hn
    exact hr n s d
  intro A hm hu
  by_contra! he
  let Good (n) := {s : State g // s ∈ R n ∧ (A ∩ s.K).Infinite}
  have advance (n) (s : Good n) :
      ∃ t : Good (n + 1), ∃ d ∈ A, d ∉ s.val.L ∧ Step n s.val d t.val := by
    obtain ⟨d, hd, hn⟩ := s.property.2.exists_notMem_finite s.val.finite
    let x : s.val.K := ⟨d, hd.2⟩
    have hv : V n s.val x ∈ E := mem_iUnion.mpr
      ⟨n, mem_iUnion₂.mpr ⟨_, s.property.1, mem_range_self x⟩⟩
    have hex : ∃ t ∈ T n s.val x, (A ∩ t.K).Infinite := by
      by_contra! h
      apply s.property.2
      refine ((he _ hv).union ((hf n s.val x).biUnion (t := fun t ↦ A ∩ t.K) h)).subset ?_
      rintro y ⟨hy, hk⟩
      by_cases h' : y ∈ ⋃ t ∈ T n s.val x, t.K
      · obtain ⟨t, ht', hy'⟩ := mem_iUnion₂.mp h'
        exact Or.inr (mem_iUnion₂.mpr ⟨t, ht', hy, hy'⟩)
      exact Or.inl ⟨hy, hk, h'⟩
    obtain ⟨t, hT, hA⟩ := hex
    exact ⟨⟨t, mem_iUnion₂.mpr ⟨_, s.property.1, mem_iUnion_of_mem x hT⟩, hA⟩,
      d, hd.1, hn, ht n _ x t hT⟩
  choose next hn using advance
  let start : Good 0 := ⟨root g, rfl, hu.mono fun _ hx ↦ ⟨hx, trivial⟩⟩
  let path : ∀ n, Good n := Nat.rec start next
  exact no_path hi hg hm (fun n ↦ (path n).val) fun n ↦ hn n (path n)

end TopologyByExample.Alpha.Transversal.Separation.Thinning
