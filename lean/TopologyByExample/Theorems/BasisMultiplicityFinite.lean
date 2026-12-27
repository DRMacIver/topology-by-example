/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityComparisons
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.SparseTwin015
import Mathlib.Tactic.TypeStar

/-!
# Bases of finite multiplicity

The point-finite condition forces least open neighbourhoods. On T₀ spaces
it then says exactly that point closures are finite. A locally finite basis
also forces the least open neighbourhoods to be finite in this case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The intersection of the basic neighbourhoods at each point is open. -/
theorem HasPointFiniteBase.alexandrov (h : HasPointFiniteBase X) : AlexandrovDiscrete X := by
  obtain ⟨B, hb, h⟩ := h
  rw [hb.eq_generateFrom]
  exact alexandrovDiscrete_generateFrom fun x ↦ (h x).subset fun U hu ↦ ⟨hu.2, hu.1⟩

/-- Distinct points of a T₀ space have distinct incidence sets in a basis. -/
private theorem finite_of_finitely_many_incident [T0Space X] {B : Set (Set X)}
    (hb : IsTopologicalBasis B) {V : Set X} (h : {U ∈ B | (U ∩ V).Nonempty}.Finite) :
    V.Finite := by
  let f := fun x ↦ {U ∈ B | x ∈ U}
  have hf : Function.Injective f := by
    intro x y he
    exact hb.eq_iff.mpr fun U hu ↦ by
      simpa only [f, mem_ofPred_eq, and_iff_right hu] using Set.ext_iff.mp he U
  refine Set.Finite.of_finite_image (f := f) (h.powerset.subset ?_) hf.injOn
  rintro _ ⟨x, hx, rfl⟩ U hu
  exact ⟨hu.1, x, hu.2, hx⟩

/-- Every T₀ space with a locally finite basis has finite neighbourhoods. -/
theorem HasLocallyFiniteBase.locallyFinite [T0Space X] (h : HasLocallyFiniteBase X) :
    LocallyFiniteSpace X := by
  obtain ⟨B, hb, h⟩ := h
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨V, hv, hm⟩ := BasisMultiplicity.locallyFinite_iff.mpr h x
  exact ⟨V, hv, finite_of_finitely_many_incident hb hm⟩

/-- Every T₀ space with a point-finite basis has finite point closures. -/
theorem HasPointFiniteBase.finite_closure [T0Space X] (h : HasPointFiniteBase X) (x : X) :
    (closure {x}).Finite := by
  obtain ⟨B, hb, h⟩ := h
  refine finite_of_finitely_many_incident hb ((h x).subset ?_)
  rintro U ⟨hu, y, hy, hxy⟩
  obtain ⟨_, hz, rfl⟩ := mem_closure_iff.mp hxy _ (hb.isOpen hu) hy
  exact ⟨hu, hz⟩

/-- The least open neighbourhoods form a basis on an Alexandrov space. -/
theorem BasisMultiplicity.least_opens [AlexandrovDiscrete X] :
    IsTopologicalBasis (range fun x : X ↦ nhdsKer {x}) := by
  refine isTopologicalBasis_of_isOpen_of_nhds (forall_mem_range.mpr fun _ ↦ isOpen_nhdsKer)
    fun x U hx hu ↦ ?_
  exact ⟨_, mem_range_self x, subset_nhdsKer (mem_singleton x),
    nhdsKer_minimal (singleton_subset_iff.mpr hx) hu⟩

/-- In an Alexandrov space with finite point closures the least opens are point-finite. -/
theorem HasPointFiniteBase.of_finite_closure [AlexandrovDiscrete X]
    (h : ∀ x : X, (closure {x}).Finite) : HasPointFiniteBase X := by
  refine ⟨_, BasisMultiplicity.least_opens, fun x ↦
    ((h x).image (fun y ↦ nhdsKer {y})).subset ?_⟩
  rintro _ ⟨⟨y, rfl⟩, hy⟩
  exact ⟨y, specializes_iff_mem_closure.mp (mem_nhdsKer_singleton.mp hy), rfl⟩

/-- Local finiteness of the space turns a point-finite basis into a locally finite one. -/
theorem HasPointFiniteBase.locallyFiniteBase [hl : LocallyFiniteSpace X]
    (h : HasPointFiniteBase X) : HasLocallyFiniteBase X := by
  obtain ⟨B, hb, h⟩ := h
  refine ⟨B, hb, BasisMultiplicity.locallyFinite_iff.mp fun x ↦ ?_⟩
  obtain ⟨V, hv, hm⟩ := hl.out x
  refine ⟨V, hv, (hm.biUnion (t := fun y ↦ {U ∈ B | y ∈ U}) fun y _ ↦ h y).subset ?_⟩
  rintro U ⟨hu, y, hy, hyV⟩
  exact mem_iUnion₂.mpr ⟨y, hyV, hu, hy⟩

/-- Partition blocks form a locally finite basis, regardless of their cardinalities. -/
theorem HasLocallyFiniteBase.of_partition [PartitionTopologySpace X] :
    HasLocallyFiniteBase X := by
  have : AlexandrovDiscrete X := PartitionTopologySpace.alexandrov
  have : RegularSpace X := PartitionTopologySpace.regular
  refine ⟨_, BasisMultiplicity.least_opens, BasisMultiplicity.locallyFinite_iff.mp fun x ↦
    ⟨nhdsKer {x}, isOpen_nhdsKer.mem_nhds (subset_nhdsKer (mem_singleton x)),
      (finite_singleton (nhdsKer {x})).subset ?_⟩⟩
  rintro _ ⟨⟨y, rfl⟩, z, hz, hz'⟩
  have hyz := mem_nhdsKer_singleton.mp hz
  have hxz := mem_nhdsKer_singleton.mp hz'
  have he := specializes_iff_inseparable.mp (hyz.symm.trans hxz)
  change nhdsKer {y} = nhdsKer {x}
  rw [nhdsKer_singleton_eq_ker_nhds, nhdsKer_singleton_eq_ker_nhds,
    he.nhds_eq]

/-- The full topology suffices as a basis when it is finite. -/
theorem HasLocallyFiniteBase.of_finiteOpens (ho : Finite (Opens X)) :
    HasLocallyFiniteBase X := by
  have h : {U : Set X | IsOpen U}.Finite :=
    (finite_range (fun V : Opens X ↦ (V : Set X))).subset (fun U hu ↦ ⟨⟨U, hu⟩, rfl⟩)
  have := h.to_subtype
  exact ⟨_, isTopologicalBasis_opens, locallyFinite_of_finite _⟩

/-- With least neighbourhoods, countably many locally countable layers form one. -/
theorem HasSigmaLocallyCountableBase.locallyCountable [AlexandrovDiscrete X]
    (h : HasSigmaLocallyCountableBase X) : HasLocallyCountableBase X := by
  obtain ⟨B, hb, h⟩ := h
  refine ⟨_, hb, fun x ↦ ?_⟩
  choose V hv hm using fun n ↦ h n x
  refine ⟨nhdsKer {x}, isOpen_nhdsKer.mem_nhds (subset_nhdsKer (mem_singleton x)),
    (countable_iUnion hm).mono ?_⟩
  rintro U ⟨hu, y, hy, hxy⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, hn, y, hy, nhdsKer_singleton_subset_iff_mem_nhds.mpr (hv n) hxy⟩

end TopologyByExample
