/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityRemainder
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.LindelofExtension
public import TopologyByExample.Operators.SparseTwin001
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Bases on finite extensions

An open embedding with finite remainder gives the same transfer criteria
for each of several classical one-point extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.BasisMultiplicity

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The basis conditions transferred over a finite remainder. -/
def Extension (X : Type*) [TopologicalSpace X] (Y : Type*) [TopologicalSpace Y] : Prop :=
  (HasPointCountableBase Y → HasPointCountableBase X) ∧
  (HasPointCountableBase X → FirstCountableTopology Y → HasPointCountableBase Y) ∧
  (HasSigmaDisjointBase Y → HasSigmaDisjointBase X) ∧
  (HasSigmaDisjointBase X → FirstCountableTopology Y → HasSigmaDisjointBase Y) ∧
  (HasSigmaPointFiniteBase Y → HasSigmaPointFiniteBase X) ∧
  (HasSigmaPointFiniteBase X → FirstCountableTopology Y → HasSigmaPointFiniteBase Y) ∧
  (HasPointFiniteBase Y → HasPointFiniteBase X) ∧
  (HasPointFiniteBase X → AlexandrovDiscrete Y → HasPointFiniteBase Y) ∧
  (SecondCountableTopology Y → SecondCountableTopology X) ∧
  (SecondCountableTopology X → FirstCountableTopology Y → SecondCountableTopology Y) ∧
  (Finite (Opens Y) → Finite (Opens X)) ∧
  (Finite (Opens X) → Finite (Opens Y))

/-- The open subspace, together with local information at the remaining points,
determines the basis conditions. -/
theorem extension {f : X → Y} (hf : IsOpenEmbedding f) (he : (range f)ᶜ.Finite) :
    Extension X Y := by
  have hi := hf.isInducing
  have hc := he.countable
  have ho := finite_opens_iff hi he
  unfold Extension
  rw [pointCountable_iff_sigma, pointCountable_iff_sigma,
    sigmaDisjoint, sigmaDisjoint, sigmaPointFinite, sigmaPointFinite]
  exact ⟨HasBase.of_isInducing hi, fun h _ ↦ h.extend_countable hf hc,
    HasBase.of_isInducing hi, fun h _ ↦ h.extend_countable hf hc,
    HasBase.of_isInducing hi, fun h _ ↦ h.extend_countable hf hc,
    fun h ↦ pointFinite.mpr ((pointFinite.mp h).of_isInducing hi),
    fun h _ ↦ h.extend hf he, fun _ ↦ hi.secondCountableTopology,
    fun _ _ ↦ extend_second hf hc, ho.mp, ho.mpr⟩

/-- The open extension has a one-point remainder. -/
theorem open_extension : Extension X (OpenExtension X) := by
  apply extension OpenExtension.isOpenEmbedding_some
  rw [OpenExtension.range_some, compl_compl]
  exact finite_singleton _

/-- A closed extension preserves and reflects finiteness of the topology. -/
theorem closed_extension_finite :
    Finite (Opens (ClosedExtension X)) ↔ Finite (Opens X) := by
  apply finite_opens_iff ClosedExtension.isEmbedding_some.isInducing
  rw [ClosedExtension.range_some, compl_compl]
  exact finite_singleton _

/-- The one-point compactification has an open original subspace. -/
theorem one_point : Extension X (OnePoint X) := by
  apply extension OnePoint.isOpenEmbedding_coe
  rw [OnePoint.compl_range_coe]
  exact finite_singleton _

/-- The one-point Lindelöf extension has an open original subspace. -/
theorem lindelof_point : Extension X (LindelofExtension X) := by
  apply extension LindelofExtension.isOpenEmbedding_point
  rw [LindelofExtension.range_point, compl_compl]
  exact finite_singleton _

open CofinitePoint

/-- The cofinite-point extension has an open original subspace. -/
theorem cofinite_point : Extension X (CofinitePoint X) := by
  apply extension openEmbedding
  refine (finite_singleton point).subset ?_
  rintro (⟨⟩ | x) h
  · rfl
  exact (h (mem_range_self x)).elim

/-- The double cofinite-point extension has a two-point remainder. -/
theorem double_cofinite_point : Extension X (CofinitePoint (CofinitePoint X)) := by
  apply extension (openEmbedding.comp openEmbedding)
  refine ((finite_singleton (base point)).insert point).subset ?_
  rintro (⟨⟩ | (⟨⟩ | x)) h
  · exact Or.inl rfl
  · exact Or.inr rfl
  exact (h (mem_range_self x)).elim

end TopologyByExample.BasisMultiplicity
