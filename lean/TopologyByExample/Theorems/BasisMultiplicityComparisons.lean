/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Comparisons for pointwise and local bases

The pointwise conditions follow from the corresponding local ones.
Countable unions of point-finite families are point-countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

open BasisMultiplicity

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Point-countable bases are invariant under homeomorphism. -/
theorem HasPointCountableBase.invariant (e : X ≃ₜ Y) :
    HasPointCountableBase X ↔ HasPointCountableBase Y := by
  rw [pointCountable, pointCountable]
  exact induced_iff e.isInducing e.surjective

/-- Point-finite bases are invariant under homeomorphism. -/
theorem HasPointFiniteBase.invariant (e : X ≃ₜ Y) :
    HasPointFiniteBase X ↔ HasPointFiniteBase Y := by
  rw [pointFinite, pointFinite]
  exact induced_iff e.isInducing e.surjective

/-- Locally countable bases are invariant under homeomorphism. -/
theorem HasLocallyCountableBase.invariant (e : X ≃ₜ Y) :
    HasLocallyCountableBase X ↔ HasLocallyCountableBase Y := by
  rw [locallyCountable, locallyCountable]
  exact induced_iff e.isInducing e.surjective

/-- Locally finite bases are invariant under homeomorphism. -/
theorem HasLocallyFiniteBase.invariant (e : X ≃ₜ Y) :
    HasLocallyFiniteBase X ↔ HasLocallyFiniteBase Y := by
  rw [locallyFinite, locallyFinite]
  exact induced_iff e.isInducing e.surjective

/-- σ-point-finite bases are invariant under homeomorphism. -/
theorem HasSigmaPointFiniteBase.invariant (e : X ≃ₜ Y) :
    HasSigmaPointFiniteBase X ↔ HasSigmaPointFiniteBase Y := by
  rw [sigmaPointFinite, sigmaPointFinite]
  exact induced_iff e.isInducing e.surjective

/-- σ-disjoint bases are invariant under homeomorphism. -/
theorem HasSigmaDisjointBase.invariant (e : X ≃ₜ Y) :
    HasSigmaDisjointBase X ↔ HasSigmaDisjointBase Y := by
  rw [sigmaDisjoint, sigmaDisjoint]
  exact induced_iff e.isInducing e.surjective

/-- σ-locally countable bases are invariant under homeomorphism. -/
theorem HasSigmaLocallyCountableBase.invariant (e : X ≃ₜ Y) :
    HasSigmaLocallyCountableBase X ↔ HasSigmaLocallyCountableBase Y := by
  rw [sigmaLocallyCountable, sigmaLocallyCountable]
  exact induced_iff e.isInducing e.surjective

namespace BasisMultiplicity

/-- A local bound implies the same pointwise bound. -/
theorem Limited.at_point {B : Set (Set X)} {b : Bound} (h : Limited .neighbourhood b B) :
    Limited .point b B := by
  intro x
  obtain ⟨V, hv, hm⟩ := h x
  exact ⟨V, (show x ∈ V from mem_of_mem_nhds hv), hm⟩

/-- A countable union of point-countable families is point-countable. -/
theorem pointCountable_iff_sigma :
    HasPointCountableBase X ↔ HasBase ℕ .point .countable X := by
  simp only [HasBase, point_iff, Bound.Holds]
  constructor
  · rintro ⟨B, hb, h⟩
    exact ⟨fun _ ↦ B, by rwa [iUnion_const], fun _ ↦ h⟩
  · rintro ⟨B, hb, h⟩
    refine ⟨_, hb, fun x ↦ (countable_iUnion fun n ↦ h n x).mono ?_⟩
    rintro U ⟨hu, hx⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact mem_iUnion.mpr ⟨n, hn, hx⟩

end BasisMultiplicity

/-- Point-countable bases give countable neighbourhood bases. -/
theorem HasPointCountableBase.firstCountable (h : HasPointCountableBase X) :
    FirstCountableTopology X := by
  obtain ⟨B, hb, h⟩ := h
  exact ⟨fun x ↦ Filter.HasCountableBasis.isCountablyGenerated ⟨hb.nhds_hasBasis, h x⟩⟩

/-- σ-point-finite bases are point-countable. -/
theorem HasSigmaPointFiniteBase.pointCountable (h : HasSigmaPointFiniteBase X) :
    HasPointCountableBase X := by
  obtain ⟨B, hb, h⟩ := h
  exact pointCountable_iff_sigma.mpr
    ⟨B, hb, fun n ↦ point_iff.mpr fun x ↦ (h n x).countable⟩

/-- σ-locally countable bases are point-countable. -/
theorem HasSigmaLocallyCountableBase.pointCountable (h : HasSigmaLocallyCountableBase X) :
    HasPointCountableBase X := by
  obtain ⟨B, hb, h⟩ := BasisMultiplicity.sigmaLocallyCountable.mp h
  exact pointCountable_iff_sigma.mpr ⟨B, hb, fun n ↦ (h n).at_point⟩

/-- σ-disjoint bases are σ-point-finite. -/
theorem HasSigmaDisjointBase.sigmaPointFinite (h : HasSigmaDisjointBase X) :
    HasSigmaPointFiniteBase X := by
  obtain ⟨B, hb, h⟩ := BasisMultiplicity.sigmaDisjoint.mp h
  exact ⟨B, hb, fun n x ↦ Set.Subsingleton.finite (point_iff.mp (h n) x)⟩

/-- A point-finite basis can be used as every layer of a σ-point-finite basis. -/
theorem HasPointFiniteBase.sigmaPointFinite (h : HasPointFiniteBase X) :
    HasSigmaPointFiniteBase X := by
  obtain ⟨B, hb, h⟩ := h
  exact ⟨fun _ ↦ B, by rwa [iUnion_const], fun _ ↦ h⟩

/-- σ-locally finite bases are σ-point-finite. -/
theorem HasSigmaPointFiniteBase.of_sigmaLocallyFinite [h : SigmaLocallyFiniteBase X] :
    HasSigmaPointFiniteBase X := by
  obtain ⟨B, hb, h⟩ := BasisMultiplicity.sigmaLocallyFinite.mp h
  exact BasisMultiplicity.sigmaPointFinite.mpr ⟨B, hb, fun n ↦ (h n).at_point⟩

/-- σ-locally finite bases are σ-locally countable. -/
theorem HasSigmaLocallyCountableBase.of_sigmaLocallyFinite [h : SigmaLocallyFiniteBase X] :
    HasSigmaLocallyCountableBase X := by
  obtain ⟨B, hb, h⟩ := BasisMultiplicity.sigmaLocallyFinite.mp h
  refine ⟨B, hb, fun n x ↦ ?_⟩
  obtain ⟨V, hv, hm⟩ := h n x
  exact ⟨V, hv, Set.Finite.countable hm⟩

/-- A locally countable basis can be used at every level. -/
theorem HasLocallyCountableBase.sigmaLocallyCountable (h : HasLocallyCountableBase X) :
    HasSigmaLocallyCountableBase X := by
  obtain ⟨B, hb, h⟩ := h
  exact ⟨fun _ ↦ B, by rwa [iUnion_const], fun _ ↦ h⟩

/-- Local finiteness of a basis implies point finiteness. -/
theorem HasLocallyFiniteBase.pointFinite (h : HasLocallyFiniteBase X) :
    HasPointFiniteBase X := by
  obtain ⟨B, hb, h⟩ := BasisMultiplicity.locallyFinite.mp h
  exact BasisMultiplicity.pointFinite.mpr ⟨B, hb, fun n ↦ (h n).at_point⟩

/-- Local finiteness of a basis implies local countability. -/
theorem HasLocallyFiniteBase.locallyCountable (h : HasLocallyFiniteBase X) :
    HasLocallyCountableBase X := by
  obtain ⟨B, hb, h⟩ := h
  refine ⟨B, hb, fun x ↦ ?_⟩
  obtain ⟨V, hv, hm⟩ := locallyFinite_iff.mpr h x
  exact ⟨V, hv, Set.Finite.countable hm⟩

/-- A locally finite basis can be used at every level. -/
theorem HasLocallyFiniteBase.sigmaLocallyFinite (h : HasLocallyFiniteBase X) :
    SigmaLocallyFiniteBase X := by
  obtain ⟨B, hb, h⟩ := h
  exact ⟨⟨fun _ ↦ B, by rwa [iUnion_const], fun _ ↦ h⟩⟩

/-- Second countability gives a locally countable basis. -/
theorem HasLocallyCountableBase.of_secondCountable [SecondCountableTopology X] :
    HasLocallyCountableBase X := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  exact ⟨B, hb, fun _ ↦ ⟨univ, Filter.univ_mem, hc.mono fun _ h ↦ h.1⟩⟩

end TopologyByExample
