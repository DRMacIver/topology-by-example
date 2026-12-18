/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.UniformConeCompact
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.OrdinalExamples
import TopologyByExample.Theorems.SparseTwin016

/-!
# Local properties of the compact ordinal cone

The positive part is the product of the ordinal interval with a real
interval. This product defeats radiality and complete normality. Countable
subsets nevertheless give countably generated neighbourhood filters, even
after multiplying by a first-countable space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.IndependentProjection.OrdinalCone

open UniformCone CompactHausdorff

/-- The ordinal interval up to and including the first uncountable ordinal. -/
abbrev Base := OnePoint OmegaOne

/-- The compact cone over the ordinal interval. -/
abbrev Cone := UniformCone Base

private theorem not_pi_base : ¬ CountablePiCharacter Base := by
  intro _
  have := OmegaOnePlusOne.ordinalTopology
  have : RadialMore.WellBased Base := OrdinalTopologySpace.wellBased_of_ordinal
  exact OmegaOnePlusOne.not_firstCountableTopology CountablePiCharacter.first_of_wellBased

theorem not_pi (Y : Type) [TopologicalSpace Y] [Nonempty Y] :
    ¬ CountablePiCharacter (Y × Cone) := fun h ↦
  not_pi_base (CountablePiCharacter.uniformCone.mp (CountablePiCharacter.snd h))

theorem not_locallyConnected : ¬ LocallyConnectedSpace Cone := by
  intro _
  have := OmegaOnePlusOne.ordinalTopology
  exact not_locallyConnectedSpace_of_not_discreteTopology
    (X := Base) (fun _ ↦ not_pi_base CountablePiCharacter.of_first)
      UniformCone.locallyConnectedSpace_of

theorem not_radial (Y : Type) [TopologicalSpace Y] [Nonempty Y] : ¬ RadialSpace (Y × Cone) := by
  intro _
  exact uniformCone_not_radial_of_not_countablyTight (X := Base)
    (fun _ ↦ not_pi_base CountablePiCharacter.of_compact) (product_radial_right (X := Y))

theorem not_completelyNormal (Y : Type) [TopologicalSpace Y] [Nonempty Y] :
    ¬ CompletelyNormalSpace (Y × Cone) := by
  intro _
  have h : ¬ PerfectlyNormalSpace Base := by
    intro _
    have := linearlyOrderable_radial OmegaOnePlusOne.linearlyOrderable
    have := RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace (X := Base)
    exact OmegaOnePlusOne.not_sequentialSpace inferInstance
  exact uniformCone_not_completelyNormal_of_not_perfectlyNormal h
    (_root_.isEmbedding_prodMkRight (Classical.arbitrary Y)).isInducing.completelyNormalSpace

private theorem at_apex : 𝓝 (apex : Cone) = comap height (𝓝 0) := by
  apply le_antisymm (tendsto_iff_comap.mp (continuous_height.tendsto _))
  intro U hU
  obtain ⟨ε, hε, hs⟩ := exists_strip_subset hU
  exact mem_comap.mpr ⟨Iio ε, Iio_mem_nhds hε, hs⟩

private theorem small : Alpha.Small Cone := by
  intro z A ha
  cases z with
  | none =>
    change (𝓝[A] (apex : Cone)).IsCountablyGenerated
    rw [nhdsWithin, at_apex]
    infer_instance
  | some p =>
    have h : Alpha.Small (Base × ConeHeight) :=
      Alpha.small_prod Alpha.small_ordinal (fun _ _ _ ↦ inferInstance)
    have := h p (of ⁻¹' A) (ha.preimage of_injective)
    change (𝓝[A] of p).IsCountablyGenerated
    rw [nhdsWithin, ← isOpenEmbedding_of.map_nhds_eq, ← map_inf_principal_preimage]
    exact inferInstanceAs (map of (𝓝[of ⁻¹' A] p)).IsCountablyGenerated

/-- The product of a first-countable space with the ordinal cone has α₁. -/
theorem alpha (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] :
    Alpha.Space .one (Y × Cone) :=
  Alpha.of_countably_generated (Alpha.small_prod (fun _ _ _ ↦ inferInstance) small)

end TopologyByExample.IndependentProjection.OrdinalCone
