/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Unbounded covering dimension from closed sets

Suppose a sequence of pairwise disjoint closed sets has the
property that open neighbourhoods of any initial segment must
meet. Deleting all but one closed set at a time forces arbitrarily
large multiplicity in every open shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X]

/-- Closed sets forcing every finite family of neighbourhoods to meet
obstruct every finite bound on covering dimension. -/
theorem not_finiteDimensional (H : ℕ → Set X)
    (hc : ∀ i, IsClosed (H i)) (hd : Pairwise fun i j ↦ Disjoint (H i) (H j))
    (hm : ∀ m : ℕ, ∀ V : Fin m → Set X, (∀ i, IsOpen (V i)) →
      (∀ i : Fin m, H i.val ⊆ V i) → ∃ x, ∀ i, x ∈ V i) : ¬ FiniteDimensionalSpace X := by
  intro h
  obtain ⟨n,hn⟩ := h.out
  let I := Fin (n+2)
  let U (i : I) := (⋃ j ∈ Finset.univ.erase i, H j.val)ᶜ
  have ho (i : I) : IsOpen (U i) :=
    (isClosed_biUnion_finset fun j _ ↦ hc j.val).isOpen_compl
  have cov : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : ∃ i : I, x ∈ H i.val
    · obtain ⟨i,hi⟩ := h
      refine mem_iUnion.mpr ⟨i,fun hx ↦ ?_⟩
      obtain ⟨j,hj,he⟩ := mem_iUnion₂.mp hx
      exact disjoint_left.mp (hd (fun e ↦ (Finset.mem_erase.mp hj).1 (Fin.ext e))) he hi
    refine mem_iUnion.mpr ⟨0,fun hx ↦ ?_⟩
    obtain ⟨j,_,he⟩ := mem_iUnion₂.mp hx
    exact h ⟨j,he⟩
  obtain ⟨V,hv,hs,hu,hr⟩ := hn (n+2) U ho cov
  have he (i : I) : H i.val ⊆ V i := by
    intro x hx
    obtain ⟨j,hj⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V i by rw [hu]; exact mem_univ _)
    by_cases hij : i = j
    · exact hij.symm ▸ hj
    exact (hs j hj (mem_iUnion₂.mpr ⟨i,Finset.mem_erase.mpr ⟨hij,Finset.mem_univ _⟩,hx⟩)).elim
  obtain ⟨x,hx⟩ := hm _ V hv he
  have hb := hr x
  rw [show {i | x ∈ V i} = univ from eq_univ_of_forall hx,ncard_univ,Nat.card_fin] at hb
  omega

/-- It suffices that all neighbourhoods of each closed set have
cofinite trace on the same infinite set. -/
theorem unbounded_of_cofinite (H : ℕ → Set X)
    (hc : ∀ i, IsClosed (H i)) (hd : Pairwise fun i j ↦ Disjoint (H i) (H j))
    {D : Set X} (hi : D.Infinite)
    (ht : ∀ i, ∀ V : Set X, IsOpen V → H i ⊆ V → (D \ V).Finite) :
    ¬ FiniteDimensionalSpace X := by
  refine not_finiteDimensional H hc hd fun m V hv hs ↦ ?_
  obtain ⟨x,hx,hn⟩ := hi.exists_notMem_finite
    (finite_iUnion fun i ↦ ht _ (V i) (hv i) (hs i))
  exact ⟨x,fun i ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨i,hx,h⟩)⟩

end TopologyByExample.SpreadClosure
