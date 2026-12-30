/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle057
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Shrinking a cover on a distinguished subset

The points of countable multiplicity form a closed set in every
countably tight space. Normality lets us freely switch between shrinking
an open cover on that subset and shrinking the restricted cover there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)} {Z : Set X}

/-- The points belonging to only countably many members of a family. -/
def low (U : Set (Set X)) : Set X := {x | {u ∈ U | x ∈ u}.Countable}

/-- The countable multiplicity locus of a family of open sets is
closed in any space of countable tightness. -/
theorem isClosed_low [CountablyTightSpace X] (ho : ∀ u ∈ U, IsOpen u) :
    IsClosed (low U) := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨C, hC, hc, hxc⟩ := CountablyTightSpace.out _ _ hx
  have hh (y) (hy : y ∈ C) : {u ∈ U | y ∈ u}.Countable := hC hy
  refine (hc.biUnion hh).mono ?_
  rintro u ⟨hu, hxu⟩
  obtain ⟨y, hyu, hy⟩ := mem_closure_iff.mp hxc u (ho u hu) hxu
  exact mem_iUnion₂.mpr ⟨y, hy, hu, hyu⟩

/-- An ambient open shrinking which is required to cover only `Z`. -/
def ShrinksOn (U : Set (Set X)) (Z : Set X) : Prop :=
  ∃ W : Set X → Set X, (∀ u ∈ U, IsOpen (W u) ∧ closure (W u) ⊆ u) ∧
    ∀ x ∈ Z, ∃ u ∈ U, x ∈ W u

/-- For a closed subset of a normal space, an ambient shrinking is
equivalent to a shrinking of the induced open cover. -/
theorem shrinksOn_iff [NormalSpace X] (ho : ∀ u ∈ U, IsOpen u) (hz : IsClosed Z) :
    ShrinksOn U Z ↔
      ∃ W : Set X → Set Z, (∀ u ∈ U, IsOpen (W u) ∧ closure (W u) ⊆ Subtype.val ⁻¹' u) ∧
        ∀ x : Z, ∃ u ∈ U, x ∈ W u := by
  constructor
  · rintro ⟨W, hw, hc⟩
    refine ⟨fun u ↦ Subtype.val ⁻¹' W u, fun u hu ↦
      ⟨(hw u hu).1.preimage continuous_subtypeVal, ?_⟩, fun x ↦ hc x x.property⟩
    exact (closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage continuous_subtypeVal)).trans (preimage_mono (hw u hu).2)
  · rintro ⟨W, hw, hc⟩
    choose! V hv hs ht using fun u hu ↦ normal_exists_closure_subset
      (hz.isClosedMap_subtypeVal _ (isClosed_closure (s := W u))) (ho u hu)
      (image_subset_iff.mpr (hw u hu).2)
    refine ⟨V, fun u hu ↦ ⟨hv u hu, ht u hu⟩, fun x hx ↦ ?_⟩
    obtain ⟨u, hu, hxu⟩ := hc ⟨x, hx⟩
    exact ⟨u, hu, hs u hu ⟨⟨x, hx⟩, subset_closure hxu, rfl⟩⟩

/-- Shrink a countable subcover of a closed subset using countable
paracompactness and normality of the ambient space. -/
theorem shrinksOn_of_countable [NormalSpace X] [CountablyParacompactSpace X]
    (ho : ∀ u ∈ U, IsOpen u) (hz : IsClosed Z) {A : Set (Set X)} (ha : A ⊆ U)
    (hA : A.Countable) (hc : Z ⊆ ⋃₀ A) : ShrinksOn U Z := by
  classical
  have hop : ∀ v ∈ insert Zᶜ A, IsOpen v := by
    rintro v (rfl | hv)
    · exact hz.isOpen_compl
    exact ho _ (ha hv)
  have hcov : ⋃₀ insert Zᶜ A = univ := by
    rw [sUnion_insert]
    exact eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun hx ↦ hc (not_not.mp hx)
  obtain ⟨V, hv, he, hf, hr⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement _ (hA.insert _) hop hcov
  obtain ⟨W, hw, hwo, hws⟩ := exists_iUnion_eq_closure_subset
    (u := fun v : V ↦ (v : Set X)) (fun v ↦ hv v v.property) hf.point_finite
    (by simpa only [sUnion_eq_iUnion] using he)
  refine ⟨fun u ↦ ⋃ v : V, if v.val ⊆ u then W v else ∅, fun u _ ↦ ⟨?_, ?_⟩,
    fun x hx ↦ ?_⟩
  · refine isOpen_iUnion fun v ↦ ?_
    split
    · exact hwo _
    exact isOpen_empty
  · have hl : LocallyFinite (fun v : V ↦ if v.val ⊆ u then W v else ∅) := by
      refine hf.subset fun v ↦ ?_
      split
      · exact subset_closure.trans (hws v)
      exact empty_subset _
    rw [hl.closure_iUnion]
    refine iUnion_subset fun v ↦ ?_
    split
    · exact (hws v).trans ‹_›
    simp
  · obtain ⟨v, hxv⟩ := mem_iUnion.mp (hw.symm ▸ mem_univ x : x ∈ ⋃ v, W v)
    obtain ⟨u, rfl | hu, hsub⟩ := hr _ v.property
    · exact False.elim (hsub (hws v (subset_closure hxv)) hx)
    exact ⟨u, ha hu, mem_iUnion.mpr ⟨v, by simpa [hsub] using hxv⟩⟩

end TopologyByExample.ChartShrinking
