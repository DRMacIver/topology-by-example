/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.Develop
import Mathlib.Tactic.TypeStar

/-!
# Discrete families in bases

A discrete family of basis members has local multiplicity at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace BasisMultiplicity

/-- Local multiplicity at most one means discreteness in the ambient space. -/
theorem discrete_iff {B : Set (Set X)} :
    Limited .neighbourhood .one B ↔ IsDiscreteFamily (fun U : B ↦ (U : Set X)) := by
  constructor
  · intro h x
    obtain ⟨V, hv, hm⟩ := h x
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
    change {U ∈ B | (U ∩ V).Nonempty}.Subsingleton at hm
    refine ⟨W, ho, hx, ?_⟩
    rintro i j ⟨y, hy, hi⟩ ⟨z, hz, hj⟩
    exact Subtype.ext (hm ⟨i.property, y, hi, hw hy⟩ ⟨j.property, z, hj, hw hz⟩)
  · intro h x
    obtain ⟨V, ho, hx, hm⟩ := h x
    refine ⟨V, ho.mem_nhds hx, ?_⟩
    change {U ∈ B | (U ∩ V).Nonempty}.Subsingleton
    rintro U ⟨hu, y, hy, hy'⟩ W ⟨hw, z, hz, hz'⟩
    exact congrArg Subtype.val (hm ⟨U, hu⟩ ⟨W, hw⟩ ⟨y, hy', hy⟩ ⟨z, hz', hz⟩)

/-- σ-discrete bases use countably many discrete families. -/
theorem sigmaDiscrete : SigmaDiscreteBase X ↔ HasBase ℕ .neighbourhood .one X := by
  simp only [HasBase, discrete_iff]
  exact ⟨fun h ↦ h.exists_basis, fun h ↦ ⟨h⟩⟩

end BasisMultiplicity

open BasisMultiplicity

/-- A countable basis splits into singleton families. -/
theorem SigmaDiscreteBase.of_secondCountable [SecondCountableTopology X] :
    SigmaDiscreteBase X := by
  obtain ⟨B, hb⟩ := exists_seq_basis X
  refine sigmaDiscrete.mpr ⟨fun n ↦ {B n}, by simpa only [iUnion_singleton_eq_range], ?_⟩
  intro n x
  exact ⟨univ, Filter.univ_mem, (subsingleton_singleton.anti fun _ h ↦ h.1)⟩

/-- A development on a collectionwise normal space yields a σ-discrete basis. -/
theorem SigmaDiscreteBase.of_developable [CollectionwiseNormalSpace X] [Develop.Developable X] :
    SigmaDiscreteBase X := by
  obtain ⟨V, ho, hb⟩ := Develop.Developable.out (X := X)
  refine sigmaDiscreteBase_of_development
    ⟨fun n ↦ range (V n), fun n ↦ forall_mem_range.mpr fun x ↦ (ho n x).1, ?_, ?_⟩
  · exact fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (ho n x).2⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := hb x U (hU.mem_nhds hx)
    exact ⟨n, forall_mem_range.mpr hn⟩

/-- Shrinking balls in a compatible pseudometric supply a development. -/
theorem SigmaDiscreteBase.of_pseudometrizable [PseudoMetrizableSpace X] :
    SigmaDiscreteBase X := by
  let := pseudoMetrizableSpacePseudoMetric X
  let := fullyT4Space_of_normalSpace_of_paracompactSpace (X := X)
  exact sigmaDiscreteBase_of_development (metricDevelopment X)

/-- Discrete families are disjoint. -/
theorem HasSigmaDisjointBase.of_sigmaDiscrete [h : SigmaDiscreteBase X] :
    HasSigmaDisjointBase X := by
  obtain ⟨B, hb, h⟩ := h.exists_basis
  refine ⟨B, ?_, hb⟩
  intro n U hu V hv hne
  exact (h n).pairwiseDisjoint (show (⟨U, hu⟩ : B n) ≠ ⟨V, hv⟩ from fun h ↦
    hne (congrArg Subtype.val h))

/-- σ-discrete bases are σ-locally finite. -/
theorem SigmaDiscreteBase.sigmaLocallyFinite [SigmaDiscreteBase X] :
    SigmaLocallyFiniteBase X := inferInstance

/-- The existence of a σ-discrete basis is invariant under homeomorphism. -/
theorem SigmaDiscreteBase.invariant (e : X ≃ₜ Y) : SigmaDiscreteBase X ↔ SigmaDiscreteBase Y := by
  rw [sigmaDiscrete, sigmaDiscrete]
  exact induced_iff e.isInducing e.surjective

end TopologyByExample
