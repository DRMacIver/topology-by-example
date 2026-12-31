/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Nonisolated
public import TopologyByExample.Theorems.NodecDensity.Orbits
public import TopologyByExample.Theorems.RigidTraces.Hereditary
public import TopologyByExample.Theorems.SeparableSubmaximalDiscrete
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.SparseTwin013

/-!
# Consequences for Hausdorff nodec spaces of countable extent

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory

variable {X : Type*} [TopologicalSpace X] [T2Space X]
  (hm : MartinsAxiomKappa ℵ₁) (hn : NodecSpace X)
  (he : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D))

include hm hn he in
/-- Countable extent in a Hausdorff nodec space forces all but
countably many points to be isolated under Martin's axiom. -/
theorem few : {x : X | ¬ IsOpen ({x} : Set X)}.Countable :=
  nonisolated hm (RigidTraces.small_preimage hn .id he)

include hm hn in
/-- Countable extent forces countability even in arbitrary subspaces
of a Hausdorff ccc nodec space. -/
theorem subspaces
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {Y : Type*} [TopologicalSpace Y] {f : Y → X} (hf : IsEmbedding f)
    (hy : ∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : Countable Y := by
  have hr : (range f).Countable := by
    by_contra hu
    obtain ⟨D, hd, ht, hu⟩ := thin hm hc hu
    apply hu
    refine ((RigidTraces.small_preimage hn hf hy _ ht).image f).mono fun _ hx ↦ ?_
    obtain ⟨y, rfl⟩ := hd hx
    exact ⟨y, hx, rfl⟩
  have := hr.to_subtype
  exact (Equiv.ofInjective f hf.injective).injective.countable

include hm hn he in
theorem countable
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : Countable X := subspaces hm hn hc .id he

omit [T2Space X] in
theorem discrete_isolated : IsDiscrete {x : X | IsOpen ({x} : Set X)} :=
  isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x h ↦
    ⟨{x}, h, inter_eq_self_of_subset_left (singleton_subset_iff.mpr h)⟩

include hm hn he in
theorem orbits [OpenOrbitsSpace X] : Countable X := by
  have hi := countableExtent_iff.mp he _ NodecDensity.closed_isolated discrete_isolated
  exact countable_univ_iff.mp ((hi.union (few hm hn he)).mono
    fun x _ ↦ em (IsOpen ({x} : Set X)))

include hm hn he in
theorem sigma : SigmaDiscreteSpace X :=
  SigmaDiscreteSpace.of_countable_discrete (few hm hn he) (by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    exact ⟨{x}, by_contra hx, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩)

include hm hn he in
theorem dispersion : HasCountableDispersionSet X := by
  have := isDiscrete_iff_discreteTopology.mp (discrete_isolated (X := X))
  refine ⟨_, few hm hn he, ?_⟩
  have h : {x : X | ¬ IsOpen ({x} : Set X)}ᶜ = {x : X | IsOpen ({x} : Set X)} := by
    ext
    simp only [mem_compl_iff, mem_ofPred_eq, not_not]
  rw [h]
  exact totallyDisconnectedSpace_subtype_iff.mp inferInstance

end TopologyByExample.NodecMartin
