/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.LowCodes
import TopologyByExample.Operators.PairSelection

/-!
# Dense subsets of a level of the binary cube

The codes of the nodes on any countably infinite level form a
dense subset of a Cantor cube. Split this subset using a disjoint
choice from each of countably many basic open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

/-- In a crowded second-countable T₁ space every dense subset contains
a sequence of pairwise disjoint dense sets. -/
theorem split_dense {Z : Type*} [TopologicalSpace Z] [T1Space Z]
    [SecondCountableTopology Z] (hi : ∀ z : Z, ¬ IsOpen {z}) {A : Set Z} (hd : Dense A) :
    ∃ L : ℕ → Set Z, (∀ n, Dense (L n) ∧ L n ⊆ A) ∧
      Pairwise (fun i j ↦ Disjoint (L i) (L j)) := by
  obtain ⟨B,hb,he,ht⟩ := exists_countable_basis Z
  have := hb.to_subtype
  have hI (p : B × ℕ) : (p.1.val ∩ A).Infinite := by
    intro hf
    have ho := ht.isOpen p.1.property
    have hs : p.1.val ⊆ p.1.val ∩ A :=
      (hd.open_subset_closure_inter ho).trans hf.isClosed.closure_eq.subset
    obtain ⟨x,hx⟩ := ne_empty_iff_nonempty.mp
      (show p.1.val ≠ ∅ from fun h ↦ he (h ▸ p.1.property))
    have h : {x} = p.1.val \ (p.1.val \ {x}) := by
      ext z
      exact ⟨by rintro rfl; exact ⟨hx,fun h ↦ h.2 rfl⟩,fun hz ↦
        by_contra fun hn ↦ hz.2 ⟨hz.1,hn⟩⟩
    apply hi x
    rw [h]
    exact ho.sdiff (hf.subset hs).sdiff.isClosed
  obtain ⟨f,hf,hm⟩ := exists_injective_mem_of_infinite hI
  let L (n : ℕ) := range fun b : B ↦ f (b,n)
  refine ⟨L,fun n ↦ ⟨dense_iff_inter_open.mpr ?_,
    range_subset_iff.mpr fun b ↦ (hm (b,n)).2⟩,fun i j hne ↦ disjoint_left.mpr ?_⟩
  · rintro U hu ⟨z,hz⟩
    obtain ⟨V,hv,-,hs⟩ := ht.exists_subset_of_mem_open hz hu
    exact ⟨_,hs (hm (⟨V,hv⟩,n)).1,⟨⟨V,hv⟩,rfl⟩⟩
  rintro _ ⟨u,rfl⟩ ⟨v,h⟩
  exact hne (Prod.mk.inj (hf h)).2.symm

/-- An infinite binary cube has no isolated points. -/
theorem cube_no_singleton {I : Type} [Infinite I] (x : I → Bool) : ¬ IsOpen {x} := by
  classical
  intro h
  obtain ⟨F,J,hj,hJ⟩ := isOpen_pi_iff.mp h x (mem_singleton x)
  obtain ⟨i,hi⟩ := Infinite.exists_notMem_finset F
  let y := Function.update x i (!x i)
  have hy : y = x := hJ fun j hj' ↦ by
    rw [show y j = x j from Function.update_of_ne (fun he : j = i ↦ hi (he ▸ hj')) _ _]
    exact (hj j hj').2
  exact Bool.not_ne_self _ ((Function.update_self i _ x).symm.trans (congrFun hy i))

end TopologyByExample.ProjectiveTree
