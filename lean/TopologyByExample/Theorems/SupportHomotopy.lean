/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SupportMotion
import TopologyByExample.Theorems.SpecializationContractions
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Contractions in finite support extensions

In a finite support extension of a totally separated space, a map contracts precisely
when every point has a neighbourhood with finite image. The extension is semilocally
contractible precisely when the original space is discrete. The same criterion works
for local contractibility and for contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FiniteSupportExtension

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

omit [TopologicalSpace X] in
/-- The labels in any fixed finite set determine only finitely many points. -/
theorem finite_of_support_subset (A : Finset X) :
    {z : FiniteSupportExtension X | support z ⊆ A}.Finite := by
  refine ((A.finite_toSet.image base).union
    (A.powerset.finite_toSet.image vertex)).subset ?_
  rintro (x | F) hx
  · exact Or.inl ⟨x, hx (Finset.mem_singleton_self x), rfl⟩
  · exact Or.inr ⟨F, Finset.mem_powerset.mpr hx, rfl⟩

variable [TotallySeparatedSpace X]

/-- A map is nullhomotopic if and only if it has finite image on some neighbourhood
of each point. No compactness or separation hypothesis on the domain is needed. -/
theorem nullhomotopic_iff_finite_near (f : C(Y, FiniteSupportExtension X)) :
    f.Nullhomotopic ↔ ∀ y, ∃ S ∈ 𝓝 y, (f '' S).Finite := by
  classical
  constructor
  · rintro ⟨w, h⟩ y
    obtain ⟨A, ha⟩ := changes_of_homotopic h y
    let S := {z : Y | f z ≠ w → support (f z) ⊆ A ∧ support w ⊆ A}
    refine ⟨S, ha, ((finite_of_support_subset A).insert w).subset ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact or_iff_not_imp_left.mpr fun hn ↦ (hz hn).1
  · intro h
    refine ⟨vertex ∅, (homotopic_iff _ _).mpr fun y ↦ ?_⟩
    obtain ⟨S, hs, hf⟩ := h y
    refine ⟨hf.toFinset.biUnion support, ?_⟩
    filter_upwards [hs] with z hz _
    exact ⟨fun x hx ↦ Finset.mem_biUnion.mpr
      ⟨_, hf.mem_toFinset.mpr (mem_image_of_mem f hz), hx⟩, Finset.empty_subset _⟩

/-- Semilocal contractibility forces the original points to be isolated. -/
theorem discrete_of_semiContractible
    (h : LocalHomotopy.SemiContractible (FiniteSupportExtension X)) : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨S, hs, hn⟩ := h (base x)
  let i : C(S, FiniteSupportExtension X) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨U, hu, hf⟩ := (nullhomotopic_iff_finite_near i).mp hn ⟨base x, mem_of_mem_nhds hs⟩
  have hm : i '' U ∈ 𝓝 (base x) := by
    have hm : Subtype.val '' U ∈ map Subtype.val (𝓝 (⟨base x, mem_of_mem_nhds hs⟩ : S)) :=
      image_mem_map hu
    rw [map_nhds_subtypeVal, nhdsWithin_eq_nhds.mpr hs] at hm
    exact hm
  exact isOpen_singleton_of_finite_mem_nhds x
    (continuous_base.continuousAt.preimage_mem_nhds hm)
    (hf.preimage isOpenEmbedding_base.injective.injOn)

omit [TotallySeparatedSpace X] in
/-- On a discrete base, each point has a smallest open neighbourhood with an extremum. -/
theorem localContractible_of_discrete [DiscreteTopology X] :
    LocalHomotopy.LocalContractible (FiniteSupportExtension X) := by
  rintro (x | A) U hU
  · have ho := isOpenEmbedding_base.isOpenMap {x} (isOpen_discrete _)
    rw [image_singleton] at ho
    refine ⟨_, ho.mem_nhds (mem_singleton _), ho,
      singleton_subset_iff.mpr (mem_of_mem_nhds hU), ?_⟩
    infer_instance
  · let V := {z : FiniteSupportExtension X | support z ⊆ A}
    have ho : IsOpen V := isOpen_iff.mpr ⟨isOpen_discrete _,
      fun _ h _ ha ↦ Finset.Subset.trans ha h⟩
    have hv : vertex A ∈ V := Finset.Subset.refl _
    refine ⟨V, ho.mem_nhds hv, ho, fun z hz ↦
      (specializes_vertex hz).pure_le_nhds hU, ?_⟩
    exact SpecializationContractions.contractible_of_extremum ⟨vertex A, hv⟩
      (.inl fun z ↦ (subtype_specializes_iff ..).mpr (specializes_vertex z.property))

/-- The extension is locally contractible precisely for discrete bases. -/
theorem localContractible_iff :
    LocalHomotopy.LocalContractible (FiniteSupportExtension X) ↔ DiscreteTopology X :=
  ⟨fun h ↦ discrete_of_semiContractible (LocalHomotopy.semi_of_weak
    (LocalHomotopy.weak_of_local h)), fun _ ↦ localContractible_of_discrete⟩

/-- The extension is contractible precisely for discrete bases. -/
theorem contractible_iff : ContractibleSpace (FiniteSupportExtension X) ↔ DiscreteTopology X := by
  refine ⟨fun _ ↦ discrete_of_semiContractible (LocalHomotopy.semi_of_weak
    LocalHomotopy.weak_of_contractible), fun hd ↦ ?_⟩
  apply (contractible_iff_id_nullhomotopic _).mpr
  apply (nullhomotopic_iff_finite_near _).mpr
  rintro (x | A)
  · have ho := isOpenEmbedding_base.isOpenMap {x} (isOpen_discrete _)
    rw [image_singleton] at ho
    exact ⟨_, ho.mem_nhds (mem_singleton _), (finite_singleton _).image _⟩
  · have ho := isOpen_support_subset (isOpen_discrete (A : Set X))
    exact ⟨_, ho.mem_nhds (show (support (vertex A) : Set X) ⊆ A from Subset.rfl),
      (finite_of_support_subset A).image _⟩

end TopologyByExample.FiniteSupportExtension
