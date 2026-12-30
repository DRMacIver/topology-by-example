/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Partitions
import Mathlib.Tactic.FinCases

/-!
# Avoiding closed sets by mapping to a space of dimension zero

Map the part to be avoided into a space of covering dimension
zero so that the two relevant closed traces are disjoint. Pulling
back a separation gives a clopen division of this part that can
be extended to disjoint open neighbourhoods in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A shrinking of order one separates a pair of disjoint closed sets by a clopen set. -/
theorem split_zero (h : CoveringDimLe Y 0) {F G : Set Y}
    (hf : IsClosed F) (hg : IsClosed G) (hd : Disjoint F G) :
    ∃ S : Set Y, IsClopen S ∧ F ⊆ S ∧ G ⊆ Sᶜ := by
  let U : Fin 2 → Set Y := ![Gᶜ, Fᶜ]
  have ho : ∀ i, IsOpen (U i) := by
    intro i
    fin_cases i
    · exact hg.isOpen_compl
    exact hf.isOpen_compl
  have hc : (⋃ i, U i) = Set.univ := eq_univ_of_forall fun y ↦ by
    by_cases hy : y ∈ G
    · exact mem_iUnion.mpr ⟨1, disjoint_right.mp hd hy⟩
    exact mem_iUnion.mpr ⟨0, hy⟩
  obtain ⟨V, hv, hs, ht, hm⟩ := h 2 U ho hc
  have he : (V 0)ᶜ = V 1 := by
    ext y
    constructor
    · intro hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp (ht.symm.subset (mem_univ y))
      fin_cases i
      · exact (hy hi).elim
      exact hi
    intro h₁ h₀
    exact (zero_ne_one : (0 : Fin 2) ≠ 1) (ncard_le_one_iff_subsingleton.mp (hm y) h₀ h₁)
  refine ⟨V 0, ⟨isOpen_compl_iff.mp (he.symm ▸ hv 1), hv 0⟩, ?_, ?_⟩
  · intro y hy
    by_contra hn
    exact hs 1 (he.subset hn) hy
  exact fun _ hy h' ↦ hs 0 h' hy

variable [NormalSpace X]

/-- Extend a relative clopen separation to an ambient partition. -/
theorem avoid_clopen {A B Z : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hab : Disjoint A B) (hz : IsClosed Z) {W : Set Z} (hw : IsClopen W)
    (hl : ∀ z : Z, z.val ∈ A → z ∈ W) (hr : ∀ z : Z, z.val ∈ B → z ∉ W) :
    ∃ P : Set X, IsPartitionBetween P A B ∧ Disjoint P Z := by
  have hu := ha.union (hz.isClosedEmbedding_subtypeVal.isClosedMap W hw.isClosed)
  have hv := hb.union (hz.isClosedEmbedding_subtypeVal.isClosedMap Wᶜ hw.compl.isClosed)
  have hd' : Disjoint (A ∪ Subtype.val '' W) (B ∪ Subtype.val '' Wᶜ) := by
    refine disjoint_left.mpr ?_
    rintro x (hx | ⟨y, hy, rfl⟩) (hx' | ⟨z, hz, he⟩)
    · exact disjoint_left.mp hab hx hx'
    · exact hz (hl z (he.symm ▸ hx))
    · exact hr y hx' hy
    exact hz ((Subtype.ext he : z = y).symm ▸ hy)
  obtain ⟨L, R, hL, hR, hU, hV, hLR⟩ := normal_separation hu hv hd'
  refine ⟨(L ∪ R)ᶜ, ⟨(hL.union hR).isClosed_compl, L, R, hL, hR, hLR,
    subset_union_left.trans hU, subset_union_left.trans hV, (compl_compl _).symm⟩,
    disjoint_left.mpr fun x hx hx' ↦ hx ?_⟩
  by_cases he : (⟨x, hx'⟩ : Z) ∈ W
  · exact Or.inl (hU (Or.inr ⟨⟨x, hx'⟩, he, rfl⟩))
  exact Or.inr (hV (Or.inr ⟨⟨x, hx'⟩, he, rfl⟩))

/-- Separate the closed pair with a partition missing `Z` if it can
already be separated by a map on `Z` into a space of dimension zero. -/
theorem avoid {A B Z : Set X} (ha : IsClosed A) (hb : IsClosed B) (hab : Disjoint A B)
    (hz : IsClosed Z) (h : CoveringDimLe Y 0) {f : Z → Y} (hc : Continuous f)
    {F G : Set Y} (hf : IsClosed F) (hg : IsClosed G) (hd : Disjoint F G)
    (hl : ∀ z : Z, z.val ∈ A → f z ∈ F) (hr : ∀ z : Z, z.val ∈ B → f z ∈ G) :
    ∃ P : Set X, IsPartitionBetween P A B ∧ Disjoint P Z := by
  obtain ⟨S, ho, hs, ht⟩ := split_zero h hf hg hd
  exact avoid_clopen ha hb hab hz (ho.preimage hc) (fun z hx ↦ hs (hl z hx))
    (fun z hx ↦ ht (hr z hx))

/-- A closed subspace of covering dimension zero can be avoided. -/
theorem avoid_zero {A B Z : Set X} (ha : IsClosed A) (hb : IsClosed B) (hab : Disjoint A B)
    (hz : IsClosed Z) (h : CoveringDimLe Z 0) :
    ∃ P : Set X, IsPartitionBetween P A B ∧ Disjoint P Z :=
  avoid ha hb hab hz h continuous_id (ha.preimage continuous_subtypeVal)
    (hb.preimage continuous_subtypeVal) (hab.preimage Subtype.val) (fun _ hi ↦ hi)
    (fun _ hi ↦ hi)

end TopologyByExample.ChartDimension
