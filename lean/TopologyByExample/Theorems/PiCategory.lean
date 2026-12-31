/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.FilteredOrbits
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.DirectedSpecializationHomotopy

/-!
# Countable π-character in hyperconnected spaces of second category

Countably many points have a common generisation. This gives a generic point
under separability, and without separability still gives weak contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Filter Topology

namespace TopologyByExample.PiCategory

variable {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X] [CountablePiCharacter X]


/-- At a point of countable π-character the generisations form a residual set. -/
theorem residual_cone (x : X) : {z | z ⤳ x} ∈ residual X := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := CountablePiCharacter.out x
  have : Countable B := hc.to_subtype
  have h : (⋂ b : B, b.val) ∈ residual X :=
    countable_iInter_mem.mpr fun b ↦ residual_of_dense_open (ho _ b.property).1
      ((ho _ b.property).1.dense (ho _ b.property).2)
  refine mem_of_superset h fun z hz ↦ specializes_iff_forall_open.mpr fun U hu hx ↦ ?_
  obtain ⟨b, hb, hs⟩ := hr U hu hx
  exact hs (mem_iInter.mp hz ⟨b, hb⟩)

variable (hm : ¬IsMeagre (univ : Set X))
include hm

/-- Any countable set has a common generisation. -/
theorem common {D : Set X} (hd : D.Countable) : ∃ z, ∀ x ∈ D, z ⤳ x := by
  have : Countable D := hd.to_subtype
  have h : (⋂ x : D, {z | z ⤳ x.val}) ∈ residual X :=
    countable_iInter_mem.mpr fun x ↦ residual_cone _
  have hn : (⋂ x : D, {z | z ⤳ x.val}).Nonempty := by
    by_contra! he
    exact hm (by simpa [IsMeagre, he] using h)
  obtain ⟨z, hz⟩ := hn
  exact ⟨z, fun x hx ↦ mem_iInter.mp hz ⟨x, hx⟩⟩

theorem directed (x y : X) : ∃ z, z ⤳ x ∧ z ⤳ y := by
  obtain ⟨z, hz⟩ := common hm ((countable_singleton y).insert x)
  exact ⟨z, hz _ (mem_insert _ _), hz _ (mem_insert_of_mem _ rfl)⟩

/-- In the separable case the common generisation is a generic point. -/
theorem generic [SeparableSpace X] : HasGenericPoint X := by
  obtain ⟨D, hd, he⟩ := (inferInstance : SeparableSpace X).exists_countable_dense
  obtain ⟨z, hz⟩ := common hm hd
  refine ⟨z, fun x ↦ specializes_iff_forall_open.mpr fun U hu hx ↦ ?_⟩
  obtain ⟨y, hy, hd'⟩ := mem_closure_iff.mp (he x) U hu hx
  exact (hz y hd').mem_open hu hy

/-- In a well-filtered space the same conclusion follows by maximality. -/
theorem filtered [WellFilteredSpace X] : HasGenericPoint X := by
  obtain ⟨x, -⟩ := common hm countable_empty
  obtain ⟨m, -, hm'⟩ := WellFilteredSpace.maximal_above x
  refine ⟨m, fun y ↦ ?_⟩
  obtain ⟨z, hz, hy⟩ := directed hm m y
  exact (specLE_iff_specializes.mp (hm' _ (specLE_iff_specializes.mpr hz))).trans hy

/-- In an R₀ space a common generisation makes the points inseparable. -/
theorem indiscrete [R0Space X] : IndiscreteTopology X := by
  apply indiscrete_iff_forall_inseparable.mpr
  intro x y
  obtain ⟨z, hx, hy⟩ := directed hm x y
  exact hx.inseparable.symm.trans hy.inseparable

/-- Every subspace with nonempty interior is weakly contractible. -/
theorem interiorWeak {S : Set X} (hs : (interior S).Nonempty) :
    LocalHomotopy.WeakContractible S := by
  have : Nonempty X := ⟨hs.choose⟩
  exact DirectedSpecialization.weakContractible_of_interior (directed hm) hs

/-- The space itself is weakly contractible. -/
theorem weak : LocalHomotopy.WeakContractible X := by
  obtain ⟨z, -⟩ := common hm countable_empty
  have : Nonempty X := ⟨z⟩
  exact DirectedSpecialization.weakContractible (directed hm)

/-- Every open neighbourhood is simply connected. -/
theorem localSimple : LocalHomotopy.LocalSimple X := by
  intro x U hu
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  exact ⟨V, hv.mem_nhds hx, hv, hvu, LocalHomotopy.simplyConnected_of_weak
    (interiorWeak hm ⟨x, hv.interior_eq.symm ▸ hx⟩)⟩

end TopologyByExample.PiCategory
