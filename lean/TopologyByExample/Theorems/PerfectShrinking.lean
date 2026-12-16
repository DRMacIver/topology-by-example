/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Shrinking covers in perfectly normal spaces

Follow the regular σ-shrinking criterion discussed by Yajima in
*The shrinking property of Σ-products*, Proposition 1. A countable
locally finite refinement step regroups the open sets with controlled
closures into a single shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countably paracompact space, countably many pieces per cover member
with closures subordinate to that member suffice for a shrinking. -/
theorem shrinking_of_sigma [h : CountablyParacompactSpace X]
    (hs : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ W : Set X → ℕ → Set X, (∀ u ∈ U, ∀ n, IsOpen (W u n) ∧ closure (W u n) ⊆ u) ∧
        ∀ x, ∃ u ∈ U, ∃ n, x ∈ W u n) : ShrinkingSpace X := by
  constructor
  intro U hu hc
  obtain ⟨W, hw, hcov⟩ := hs U hu hc
  let A (n : ℕ) := ⋃ u ∈ U, W u n
  have ho : ∀ a ∈ range A, IsOpen a := by
    rintro _ ⟨n, rfl⟩
    exact isOpen_biUnion fun u h ↦ (hw u h n).1
  have ha : ⋃₀ range A = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, h, n, hx⟩ := hcov x
    exact mem_sUnion.mpr ⟨A n, mem_range_self n, mem_iUnion₂.mpr ⟨u, h, hx⟩⟩
  obtain ⟨V, hv, hv', hf, hr⟩ := h.locallyFinite_refinement _ (countable_range _) ho ha
  have ex (v : V) : ∃ n, v.val ⊆ A n := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨n, hs⟩
  choose k hk using ex
  refine ⟨fun u ↦ ⋃ v : V, v.val ∩ W u (k v), fun u h ↦ ⟨?_, ?_⟩, fun x ↦ ?_⟩
  · exact isOpen_iUnion fun v ↦ (hv _ v.property).inter (hw u h _).1
  · have hl : LocallyFinite fun v : V ↦ v.val ∩ W u (k v) :=
      hf.subset fun _ ↦ inter_subset_left
    rw [hl.closure_iUnion]
    exact iUnion_subset fun v ↦ (closure_mono inter_subset_right).trans (hw u h (k v)).2
  · obtain ⟨v, h, hx⟩ := mem_sUnion.mp (hv'.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨u, hu, hx'⟩ := mem_iUnion₂.mp (hk ⟨v, h⟩ hx)
    exact ⟨u, hu, mem_iUnion.mpr ⟨⟨v, h⟩, hx, hx'⟩⟩

/-- Perfect normality supplies countably many closed pieces inside each open set. -/
theorem shrinking_of_perfectlyNormal [PerfectlyNormalSpace X] : ShrinkingSpace X := by
  apply shrinking_of_sigma
  intro U hu hc
  have ex (u) (h : u ∈ U) : ∃ W : ℕ → Set X,
      (∀ n, IsOpen (W n) ∧ closure (W n) ⊆ u) ∧ ∀ x ∈ u, ∃ n, x ∈ W n := by
    obtain ⟨G, ho, he⟩ := (hu u h).isClosed_compl.isGδ.eq_iInter_nat
    have sub (n) : (G n)ᶜ ⊆ u := compl_subset_comm.mp (he.subset.trans (iInter_subset G n))
    choose W hw hs ht using fun n ↦ normal_exists_closure_subset
      (ho n).isClosed_compl (hu u h) (sub n)
    refine ⟨W, fun n ↦ ⟨hw n, ht n⟩, fun x hx ↦ ?_⟩
    by_contra! hn
    apply (show x ∈ uᶜ from he.symm ▸ mem_iInter.mpr fun n ↦
      not_not.mp fun h ↦ hn n (hs n h)) hx
  choose! W ho hs using ex
  refine ⟨W, ho, fun x ↦ ?_⟩
  obtain ⟨u, h, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  exact ⟨u, h, hs u h x hx⟩

end TopologyByExample
