/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesExclusionsV3

/-!
# Closed images with finite fibres

The matching quotient will be a closed finite-to-one image of a locally
compact second-countable Hausdorff space. We give the needed transfer
argument, including the countable basis in the image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

noncomputable section

open Filter
namespace AlternatingRows

variable {X Y : Type*} {q : X → Y}

private def inside (q : X → Y) (U : Set X) := (q '' Uᶜ)ᶜ

private theorem mem_inside {y : Y} {U : Set X} : y ∈ inside q U ↔ q ⁻¹' {y} ⊆ U := by
  constructor
  · intro h x hx
    exact Classical.byContradiction fun hn ↦ h ⟨x, hn, hx⟩
  · rintro h ⟨x, hx, rfl⟩
    exact hx (h rfl)

private theorem inside_sub (hs : Function.Surjective q) (U : Set X) : inside q U ⊆ q '' U := by
  intro y hy
  obtain ⟨x, rfl⟩ := hs y
  exact ⟨x, mem_inside.mp hy rfl, rfl⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

private theorem open_inside (hc : IsClosedMap q) {U : Set X} (h : IsOpen U) :
    IsOpen (inside q U) := (hc _ h.isClosed_compl).isOpen_compl

private theorem image_t2 [T1Space X] [NormalSpace X] (hc : IsClosedMap q)
    (hs : Function.Surjective q) (hf : ∀ y, (q ⁻¹' {y}).Finite) : T2Space Y := by
  rw [t2Space_iff]
  intro x y h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    normal_separation (hf x).isClosed (hf y).isClosed
      ((disjoint_singleton.mpr h).preimage q)
  refine ⟨_, _, open_inside hc hu, open_inside hc hv, mem_inside.mpr hx, mem_inside.mpr hy,
    disjoint_left.mpr fun z hz hz' ↦ ?_⟩
  obtain ⟨t, rfl⟩ := hs z
  exact disjoint_left.mp hd (mem_inside.mp hz (show t ∈ q ⁻¹' {q t} from rfl))
    (mem_inside.mp hz' rfl)

private theorem image_compact [LocallyCompactSpace X] (hq : Continuous q)
    (hc : IsClosedMap q) (hs : Function.Surjective q) (hf : ∀ y, (q ⁻¹' {y}).Finite) :
    WeaklyLocallyCompactSpace Y := by
  constructor
  intro y
  obtain ⟨K, hk, h, -⟩ :=
    exists_compact_between (hf y).isCompact isOpen_univ (subset_univ _)
  exact ⟨q '' K, hk.image hq, mem_of_superset
    ((open_inside hc isOpen_interior).mem_nhds (mem_inside.mpr h))
    ((inside_sub hs _).trans (image_mono interior_subset))⟩

private theorem image_basis [SecondCountableTopology X] (hq : Continuous q)
    (hc : IsClosedMap q) (hs : Function.Surjective q) (hf : ∀ y, (q ⁻¹' {y}).Finite) :
    SecondCountableTopology Y := by
  obtain ⟨B, hB, -, hb⟩ := exists_countable_basis X
  have h := (countable_ofPred_finite_subset hB).image (fun C ↦ inside q (⋃₀ C))
  refine IsTopologicalBasis.secondCountableTopology
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) h
  · rintro _ ⟨C, ⟨-, hC⟩, rfl⟩
    exact open_inside hc (isOpen_sUnion fun U hu ↦ hb.isOpen (hC hu))
  · intro y W hy hw
    let A := {U ∈ B | U ⊆ q ⁻¹' W}
    have hcov : q ⁻¹' {y} ⊆ ⋃ U ∈ A, U := by
      intro x hx
      obtain ⟨U, hu, hx', hu'⟩ := hb.exists_subset_of_mem_open
        (show q x ∈ W from (show q x = y from hx).symm ▸ hy) (hw.preimage hq)
      exact mem_iUnion₂.mpr ⟨U, ⟨hu, hu'⟩, hx'⟩
    obtain ⟨C, hC, hf', hs'⟩ := (hf y).isCompact.elim_finite_subcover_image (b := A)
      (c := id) (fun U hu ↦ hb.isOpen hu.1) hcov
    refine ⟨_, ⟨C, ⟨hf', fun U hu ↦ (hC hu).1⟩, rfl⟩, mem_inside.mpr ?_,
      (inside_sub hs _).trans (image_subset_iff.mpr ?_)⟩
    · intro x hx
      obtain ⟨U, hU, h⟩ := mem_iUnion₂.mp (hs' hx)
      exact mem_sUnion.mpr ⟨U, hU, h⟩
    · exact sUnion_subset_iff.mpr fun _ hu ↦ (hC hu).2

/-- A closed finite-to-one surjection from a locally compact second-countable
normal Hausdorff space gives a locally compact Polish target. -/
theorem polish_image [T2Space X] [NormalSpace X] [LocallyCompactSpace X]
    [SecondCountableTopology X] (hq : Continuous q) (hc : IsClosedMap q)
    (hs : Function.Surjective q) (hf : ∀ y, (q ⁻¹' {y}).Finite) :
    LocallyCompactSpace Y ∧ PolishSpace Y := by
  have := image_t2 hc hs hf
  have := image_compact hq hc hs hf
  have := image_basis hq hc hs hf
  have : SecondCountableTopology (OnePoint Y) :=
    PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact
  have := metrizableSpace_of_t3_secondCountable (OnePoint Y)
  let := metrizableSpaceMetric (OnePoint Y)
  have : PolishSpace (OnePoint Y) := inferInstance
  have h := OnePoint.isOpenEmbedding_coe (X := Y)
  have := h.isOpen_range.polishSpace
  exact ⟨inferInstance, h.isEmbedding.toHomeomorph.isClosedEmbedding.polishSpace⟩

end AlternatingRows
end
end TopologyByExample.LiphamComplexity
