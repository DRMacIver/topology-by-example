/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Separation.GDelta

/-!
# Countable unions of clopen sets

Countable clopen unions are preserved by countable unions, continuous inverse
images, and maps which send both open and closed sets to sets of the same
kind. If every open set is such a union, the space is perfectly normal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A set expressible as a countable union of clopen sets. -/
def IsSigmaClopen {X : Type*} [TopologicalSpace X] (U : Set X) : Prop :=
  ∃ C : Set (Set X), C.Countable ∧ (∀ V ∈ C, IsClopen V) ∧ U = ⋃₀ C

namespace IsSigmaClopen

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A clopen set is a countable union of clopen sets. -/
theorem of_isClopen {U : Set X} (hU : IsClopen U) : IsSigmaClopen U :=
  ⟨{U}, countable_singleton _, by simpa, (sUnion_singleton U).symm⟩

/-- A countable union of countable clopen unions is again a countable clopen union. -/
theorem iUnion {ι : Type*} [Countable ι] {U : ι → Set X}
    (hU : ∀ i, IsSigmaClopen (U i)) : IsSigmaClopen (⋃ i, U i) := by
  choose C hCc hC hU using hU
  refine ⟨⋃ i, C i, countable_iUnion hCc, ?_, ?_⟩
  · intro V hV
    obtain ⟨i, hi⟩ := mem_iUnion.1 hV
    exact hC i V hi
  · simp only [hU, sUnion_iUnion]

/-- Continuous inverse images preserve countable clopen unions. -/
theorem preimage {U : Set Y} (hU : IsSigmaClopen U) {f : X → Y} (hf : Continuous f) :
    IsSigmaClopen (f ⁻¹' U) := by
  obtain ⟨C, hCc, hC, rfl⟩ := hU
  refine ⟨Set.preimage f '' C, hCc.image _, ?_, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact (hC V hV).preimage hf
  · ext x
    simp

/-- Maps sending open and closed sets to open and closed sets preserve countable clopen unions. -/
theorem image {U : Set X} (hU : IsSigmaClopen U) {f : X → Y}
    (hfo : IsOpenMap f) (hfc : IsClosedMap f) : IsSigmaClopen (f '' U) := by
  obtain ⟨C, hCc, hC, rfl⟩ := hU
  refine ⟨Set.image f '' C, hCc.image _, ?_, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact ⟨hfc V (hC V hV).isClosed, hfo V (hC V hV).isOpen⟩
  · ext y
    simp only [mem_image, mem_sUnion, exists_exists_and_eq_and]
    constructor
    · rintro ⟨x, ⟨V, hV, hx⟩, rfl⟩
      exact ⟨V, hV, x, hx, rfl⟩
    · rintro ⟨V, hV, x, hx, rfl⟩
      exact ⟨x, ⟨V, hV, hx⟩, rfl⟩

/-- In a second-countable zero-dimensional space every open set is a countable clopen union. -/
theorem of_isOpen [SecondCountableTopology X] [ZeroDimensionalSpace X]
    {U : Set X} (hU : IsOpen U) : IsSigmaClopen U := by
  obtain ⟨C, hC, hCc, he⟩ :=
    (isTopologicalBasis_isClopen (X := X)).exists_countable_biUnion_of_isOpen hU
  exact ⟨C, hCc, fun V hV ↦ hC hV, he.trans (sUnion_eq_biUnion.symm)⟩

/-- A countable clopen union admits a sequence of clopen sets, including when it is empty. -/
theorem exists_sequence {U : Set X} (hU : IsSigmaClopen U) :
    ∃ V : ℕ → Set X, (∀ n, IsClopen (V n)) ∧ U = ⋃ n, V n := by
  obtain ⟨C, hCc, hC, rfl⟩ := hU
  let C' := insert ∅ C
  have hC'c : C'.Countable := hCc.insert ∅
  obtain ⟨v, hv⟩ := hC'c.exists_surjective (by exact ⟨∅, mem_insert _ _⟩)
  refine ⟨fun n ↦ (v n).val, ?_, ?_⟩
  · intro n
    rcases (v n).property with he | hn
    · simpa only [he] using (isClopen_empty : IsClopen (∅ : Set X))
    · exact hC _ hn
  · ext x
    constructor
    · rintro ⟨V, hV, hx⟩
      obtain ⟨n, hn⟩ := hv ⟨V, mem_insert_of_mem _ hV⟩
      exact mem_iUnion.2 ⟨n, hn.symm ▸ hx⟩
    · intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.1 hx
      rcases (v n).property with he | hV
      · have hxempty : x ∈ (∅ : Set X) := he ▸ hn
        exact False.elim hxempty
      · exact ⟨_, hV, hn⟩

/-- The complement of a countable clopen union is a G-delta set. -/
theorem isGδ_compl {U : Set X} (hU : IsSigmaClopen U) : IsGδ Uᶜ := by
  obtain ⟨V, hV, rfl⟩ := hU.exists_sequence
  rw [compl_iUnion]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hV n).isClosed.isOpen_compl

end IsSigmaClopen

/-- If every open set is a countable clopen union, the space is perfectly normal. -/
theorem perfectlyNormalSpace_of_sigmaClopen_opens {X : Type*} [TopologicalSpace X]
    (hX : ∀ U : Set X, IsOpen U → IsSigmaClopen U) : PerfectlyNormalSpace X := by
  have hsep {F G : Set X} (hG : IsClosed G) (hd : Disjoint F G) :
      HasSeparatingCover F G := by
    obtain ⟨V, hV, he⟩ := (hX Gᶜ hG.isOpen_compl).exists_sequence
    refine ⟨V, he ▸ hd.subset_compl_right, ?_⟩
    intro n
    refine ⟨(hV n).isOpen, ?_⟩
    rw [(hV n).isClosed.closure_eq]
    apply disjoint_right.2
    intro x hxG hxV
    exact (show x ∈ Gᶜ from he.symm ▸ mem_iUnion.2 ⟨n, hxV⟩) hxG
  have hnormal : NormalSpace X :=
    ⟨fun _ _ hF hG hd ↦ hasSeparatingCovers_iff_separatedNhds.1
      ⟨hsep hG hd, hsep hF hd.symm⟩⟩
  refine { toNormalSpace := hnormal, closed_gdelta := ?_ }
  intro F hF
  simpa only [compl_compl] using (hX Fᶜ hF.isOpen_compl).isGδ_compl

end TopologyByExample
