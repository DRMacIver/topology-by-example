/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Fintype.Card

/-!
# Finite partitions into compact pieces

We use a finite partition into closed pieces both to count components
and to isolate one attachment component of a continuum. Any maximal
such partition consists of connected pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {X : Type*} [TopologicalSpace X] {k n : ℕ}
  {K : Set X} {B : Fin k → Set X}

/-- A connected set in a finite closed cover disjoint along that set stays
in any one piece it meets. -/
theorem subset_of_finite_cover (hc : ∀ i, IsClosed (B i)) (hp : IsPreconnected K)
    (hcov : ∀ x ∈ K, ∃ i, x ∈ B i)
    (hd : ∀ x ∈ K, ∀ i j, x ∈ B i → x ∈ B j → i = j) {i : Fin k}
    (hi : (K ∩ B i).Nonempty) : K ⊆ B i := by
  let C := ⋃ j : {j // j ≠ i}, B j
  have hcl : IsClosed C := isClosed_iUnion_of_finite fun j ↦ hc j
  have h : K ⊆ B i ∪ C := by
    intro x hx
    obtain ⟨j, hj⟩ := hcov x hx
    by_cases he : j = i
    · exact Or.inl (he ▸ hj)
    · exact Or.inr (mem_iUnion.mpr ⟨⟨j, he⟩, hj⟩)
  intro x hx
  by_contra hx'
  obtain ⟨y, hy, hyi, hy'⟩ := isPreconnected_closed_iff.mp hp (B i) C (hc i) hcl h hi
    ⟨x, hx, (h hx).resolve_left hx'⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy'
  exact j.property (hd y hy j i hj hyi)

/-- A finite partition by nonempty closed sets. -/
structure Pieces (K : Set X) (B : Fin k → Set X) : Prop where
  /-- Each piece is closed. -/
  closed : ∀ i, IsClosed (B i)
  /-- Each piece is nonempty. -/
  nonempty : ∀ i, (B i).Nonempty
  /-- All pieces belong to the specified set. -/
  subset : ∀ i, B i ⊆ K
  /-- All points of the set belong to some piece. -/
  cover : ∀ x ∈ K, ∃ i, x ∈ B i
  /-- The pieces are disjoint. -/
  disjoint : Pairwise fun i j ↦ Disjoint (B i) (B j)

/-- Every nonempty closed set admits the one-piece partition. -/
theorem one_piece (hc : IsClosed K) (hn : K.Nonempty) :
    Pieces K (fun _ : Fin 1 ↦ K) :=
  ⟨fun _ ↦ hc, fun _ ↦ hn, fun _ ↦ subset_rfl, fun _ h ↦ ⟨0, h⟩,
    fun i j h ↦ (h (Subsingleton.elim i j)).elim⟩

namespace Pieces

variable (h : Pieces K B)
include h

/-- A connected subset of a partitioned set meeting one piece stays there. -/
theorem contains {A : Set X} (ha : A ⊆ K) (hp : IsPreconnected A) {i : Fin k}
    (hi : (A ∩ B i).Nonempty) : A ⊆ B i :=
  subset_of_finite_cover h.closed hp (fun x hx ↦ h.cover x (ha hx))
    (fun _ _ _ _ hx hy ↦ by_contra fun e ↦ disjoint_left.mp (h.disjoint e) hx hy) hi

/-- A cover by connected sets bounds the size of every partition. -/
theorem card_le {C : Fin n → Set X} (hp : ∀ i, IsPreconnected (C i))
    (he : K = ⋃ i, C i) : k ≤ n := by
  choose x hx using h.nonempty
  choose f hf using fun i ↦ mem_iUnion.mp (he ▸ h.subset i (hx i) : x i ∈ ⋃ j, C j)
  have hi : Injective f := by
    intro i j e
    have hs : C (f i) ⊆ K := he.symm ▸ iUnion_subset_iff.mp subset_rfl (f i)
    have ht := h.contains hs (hp (f i)) ⟨x i, hf i, hx i⟩
    by_contra hne
    exact disjoint_left.mp (h.disjoint hne) (ht (e.symm ▸ hf j)) (hx j)
  simpa only [Fintype.card_fin] using Fintype.card_le_of_injective f hi

/-- Splitting a single piece gives a partition with one more member. -/
theorem refine {i : Fin k} {S T : Set X} (hs : IsClosed S) (ht : IsClosed T)
    (hsn : S.Nonempty) (htn : T.Nonempty) (hd : Disjoint S T) (he : B i = S ∪ T) :
    ∃ D : Fin (k + 1) → Set X, Pieces K D := by
  let C := Function.update B i T
  let D : Fin (k + 1) → Set X := Fin.cons S C
  have hi : C i = T := Function.update_self ..
  have hj {j} (hne : j ≠ i) : C j = B j := Function.update_of_ne hne ..
  have hc (j) : C j ⊆ B j := by
    by_cases hji : j = i
    · rw [hji, hi, he]
      exact subset_union_right
    · exact (hj hji).subset
  have hs' : S ⊆ B i := by rw [he]; exact subset_union_left
  have hz (j) : Disjoint S (C j) := by
    by_cases hji : j = i
    · rwa [hji, hi]
    · exact (h.disjoint (Ne.symm hji)).mono hs' (hc j)
  have h₀ : D 0 = S := Fin.cons_zero ..
  have h₁ (j) : D (Fin.succ j) = C j := Fin.cons_succ ..
  refine ⟨D, ?_, ?_, ?_, ?_, ?_⟩
  · intro j
    cases j using Fin.cases with
    | zero => rwa [h₀]
    | succ j =>
      rw [h₁]
      by_cases hji : j = i
      · rwa [hji, hi]
      · rw [hj hji]
        exact h.closed j
  · intro j
    cases j using Fin.cases with
    | zero => rwa [h₀]
    | succ j =>
      rw [h₁]
      by_cases hji : j = i
      · rwa [hji, hi]
      · rw [hj hji]
        exact h.nonempty j
  · intro j
    cases j using Fin.cases with
    | zero => rw [h₀]; exact hs'.trans (h.subset _)
    | succ j => rw [h₁]; exact (hc j).trans (h.subset _)
  · intro x hx
    obtain ⟨j, hj'⟩ := h.cover x hx
    by_cases hji : j = i
    · rw [hji, he] at hj'
      rcases hj' with h | h
      · exact ⟨0, h₀.symm ▸ h⟩
      · exact ⟨i.succ, by rwa [h₁, hi]⟩
    · exact ⟨j.succ, by rwa [h₁, hj hji]⟩
  · intro a b hab
    cases a using Fin.cases <;> cases b using Fin.cases
    · exact (hab rfl).elim
    · rw [h₀, h₁]
      exact hz _
    · rw [h₁, h₀]
      exact (hz _).symm
    · rw [h₁, h₁]
      exact (h.disjoint (fun e ↦ hab (congrArg Fin.succ e))).mono (hc _) (hc _)

/-- A partition which cannot be enlarged consists of connected sets. -/
theorem connected (hm : ∀ D : Fin (k + 1) → Set X, ¬ Pieces K D) (i : Fin k) :
    IsConnected (B i) := by
  refine ⟨h.nonempty i, isPreconnected_closed_iff.mpr ?_⟩
  intro U V hu hv hcov hU hV
  by_contra! hn
  have hd : Disjoint (B i ∩ U) (B i ∩ V) := disjoint_left.mpr fun x hx hy ↦
    notMem_empty x (hn ▸ (show x ∈ B i ∩ (U ∩ V) from ⟨hx.1, hx.2, hy.2⟩))
  obtain ⟨D, hD⟩ := h.refine ((h.closed i).inter hu) ((h.closed i).inter hv)
    hU hV hd (by rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hcov])
  exact hm D hD

/-- The pieces have open neighborhoods with pairwise disjoint closures. -/
theorem neighborhoods [NormalSpace X] :
    ∃ U : Fin k → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, B i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (closure (U i)) (closure (U j))) := by
  let C (i : Fin k) := ⋃ j : {j // j ≠ i}, B j
  have hc (i) : IsClosed (C i) := isClosed_iUnion_of_finite fun j ↦ h.closed j
  have hd (i) : Disjoint (B i) (C i) := by
    apply disjoint_left.mpr
    intro x hx hx'
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
    exact disjoint_left.mp (h.disjoint j.property) hj hx
  choose S T hs ht ha hb hd' using fun i ↦ normal_separation (h.closed i) (hc i) (hd i)
  let V i := S i ∩ ⋂ j : {j // j ≠ i}, T j
  have hv (i) : IsOpen (V i) := (hs i).inter (isOpen_iInter_of_finite fun j ↦ ht j)
  have hsub (i) : B i ⊆ V i := fun _ hx ↦ ⟨ha i hx, mem_iInter.mpr fun j ↦
    hb j (mem_iUnion.mpr ⟨⟨i, Ne.symm j.property⟩, hx⟩)⟩
  choose U hu hu' hu'' using fun i ↦ normal_exists_closure_subset (h.closed i) (hv i) (hsub i)
  refine ⟨U, hu, hu', ?_⟩
  intro i j hij
  exact disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp (hd' i) (hu'' i hx).1
    (mem_iInter.mp (hu'' j hy).2 ⟨i, hij⟩)

end Pieces

end TopologyByExample.NFoldCells
