/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KolmogorovWeak
public import TopologyByExample.Theorems.OrbitDispersion
public import TopologyByExample.Theorems.CountableWeakBases
import TopologyByExample.Theorems.SaturatedSubspaces
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import all TopologyByExample.Theorems.CountableWeakBases
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Weak bases and countable dispersion on open orbits

The nonclosed points form a countable clopen set. There the countable
k-network suffices. Its complement is T₁, so boundedly many simultaneous
limits or coherence gives a second local argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrbitDispersion

open RadialMore

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X] [HasCountableDispersionSet X]
    [Weak X] [Alpha.Space .four X]

private theorem patch (h : FiniteDimensionalSpace X ∨ CoherentSpace X) (x : X) :
    ∃ U ∈ 𝓝 x, Alpha.Space .one U ∧ (FrechetUrysohnSpace U → FirstCountableTopology U) := by
  let B := {y : X | ¬IsClosed ({y} : Set X)}
  obtain ⟨hc, ho⟩ := nonclosed (X := X)
  by_cases hx : x ∈ B
  · have : Countable B := hc.to_subtype
    have : Weak B := weak_of_openEmbedding ho.isOpen.isOpenEmbedding_subtypeVal inferInstance
    have : Alpha.Space .four B := Alpha.of_embedding IsEmbedding.subtypeVal
    have := Weak.countableKNetwork (X := B)
    have : SigmaLocallyFiniteKNetwork B := SigmaLocallyFiniteKNetwork.of_countable
    exact ⟨B, ho.isOpen.mem_nhds hx, SigmaLocallyFiniteKNetwork.alphaOne,
      fun _ ↦ SigmaLocallyFiniteKNetwork.firstCountable⟩
  let U : Set X := Bᶜ
  have hu : IsClopen U := ho.compl
  have : T1Space U := by
    refine ⟨fun y ↦ ?_⟩
    have hy : IsClosed ({y.val} : Set X) := not_not.mp y.property
    have he : (Subtype.val : U → X) ⁻¹' {y.val} = {y} := by
      ext z
      exact Subtype.val_injective.eq_iff
    rw [← he]
    exact hy.preimage continuous_subtypeVal
  have : Weak U := weak_of_openEmbedding hu.isOpen.isOpenEmbedding_subtypeVal inferInstance
  have : Alpha.Space .four U := Alpha.of_embedding IsEmbedding.subtypeVal
  have : HasCountableDispersionSet U := by
    obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
    refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective,
      IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp ?_⟩
    exact fun t h ↦ ht t (h.trans (image_subset_iff.mpr fun _ h ↦ h))
  have hU : FiniteDimensionalSpace U ∨ CoherentSpace U := by
    rcases h with h | h
    · exact .inl (PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
        hu.isClosed.isClosedEmbedding_subtypeVal)
    exact .inr (CoherentSpace.of_isOpenEmbedding hu.isOpen.isOpenEmbedding_subtypeVal)
  exact ⟨U, hu.isOpen.mem_nhds hx, KolmogorovQuotient.alpha_dispersion hU,
    fun _ ↦ KolmogorovQuotient.first_dispersion hU⟩

/-- Open orbits suffice in place of R₀ for the α₁ conclusion. -/
theorem alphaOne (h : FiniteDimensionalSpace X ∨ CoherentSpace X) :
    Alpha.Space .one X := by
  apply Weak.local_alphaOne
  intro x
  obtain ⟨U, hu, ha, -⟩ := patch h x
  exact ⟨U, hu, ha⟩

/-- The same local argument gives first countability for Fréchet–Urysohn spaces. -/
theorem firstCountable [FrechetUrysohnSpace X] (h : FiniteDimensionalSpace X ∨ CoherentSpace X) :
    FirstCountableTopology X := by
  apply Weak.local_firstCountable
  intro x
  obtain ⟨U, hu, -, hf⟩ := patch h x
  exact ⟨U, hu, hf inferInstance⟩

end TopologyByExample.OrbitDispersion
