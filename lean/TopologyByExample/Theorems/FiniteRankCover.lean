/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Dowker

/-!
# Countable paracompactness at finite Cantor–Bendixson rank

Given a decreasing sequence of closed sets with empty intersection,
choose open expansions whose closures have no common point on the last
derivative. Work backwards through the derivatives, removing the remaining
common points one discrete layer at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem limit_mem_derived {s t : Set X} (hs : IsClosed s) (ht : t ⊆ s)
    {x : X} (hx : x ∈ closure t) (h : x ∉ t) : x ∈ cbDerivedSet s :=
  ⟨closure_minimal ht hs hx, closure_mono (show t ⊆ s \ {x} from
    fun _ hy ↦ ⟨ht hy, fun he ↦ h (mem_singleton_iff.mp he ▸ hy)⟩) hx⟩

private theorem closed_level (n : ℕ) : IsClosed (cbDerivedSetIter n (univ : Set X)) := by
  induction n with
  | zero => exact isClosed_univ
  | succ n ih =>
    apply isClosed_of_closure_subset
    intro x hx
    by_contra h
    exact h (limit_mem_derived (t := cbDerivedSetIter (n+1) (univ : Set X))
      ih (fun _ hy ↦ hy.1) hx h)

private theorem avoid_level [NormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (he : ⋂ n, F n = ∅) (k : ℕ)
    (G : ℕ → Set X) (ho : ∀ n, IsOpen (G n)) (hs : ∀ n, F n ⊆ G n)
    (hg : Disjoint (cbDerivedSetIter k (univ : Set X)) (⋂ n, closure (G n))) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ n, F n ⊆ U n) ∧ ⋂ n, closure (U n) = ∅ := by
  induction k generalizing G with
  | zero =>
    have he' : ⋂ n, closure (G n) = ∅ :=
      eq_empty_iff_forall_notMem.mpr fun x hx ↦ disjoint_left.mp hg (mem_univ x) hx
    exact ⟨G, ho, hs, he'⟩
  | succ k ih =>
    let S := cbDerivedSetIter k (univ : Set X)
    let B := S ∩ ⋂ n, closure (G n)
    have hb : IsClosed B := (closed_level k).inter (isClosed_iInter fun _ ↦ isClosed_closure)
    have hd (n) : IsClosed (B \ F n) := by
      apply isClosed_of_closure_subset
      intro x hx
      by_contra h
      exact disjoint_left.mp hg
        (limit_mem_derived (t := B \ F n) (closed_level k)
          (fun _ hy ↦ hy.1.1) hx h)
        (closure_minimal sdiff_subset hb hx).2
    choose W hw hfw hsub using fun n ↦ normal_exists_closure_subset (hc n)
      (hd n).isOpen_compl (fun x hx h ↦ h.2 hx)
    refine ih (fun n ↦ G n ∩ W n) (fun n ↦ (ho n).inter (hw n))
      (fun n x hx ↦ ⟨hs n hx, hfw n hx⟩) ?_
    apply disjoint_left.mpr
    intro x hx hx'
    have hxb : x ∈ B := ⟨hx, mem_iInter.mpr fun n ↦ closure_mono inter_subset_left
      (mem_iInter.mp hx' n)⟩
    have hxf : x ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦ by
      by_contra h
      exact hsub n (closure_mono inter_subset_right (mem_iInter.mp hx' n)) ⟨hxb, h⟩
    exact (he ▸ hxf : x ∈ (∅ : Set X))

/-- Every normal space of finite Cantor–Bendixson rank is countably paracompact. -/
theorem countablyParacompact_of_normal_finiteRank [NormalSpace X]
    [FiniteCantorBendixsonRankSpace X] : CountablyParacompactSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc _ he
  exact avoid_level F hc he n (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ subset_univ _) (by rw [hn]; simp)

end TopologyByExample
