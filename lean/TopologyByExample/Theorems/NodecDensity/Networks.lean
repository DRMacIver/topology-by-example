/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDensity.Orbits
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.QuotientCoverProperties

/-!
# Upgrading networks on nodec spaces with open orbits

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X] [R1Space X]

/-- The Kolmogorov quotient of an R₁ nodec space with open orbits is anticompact. -/
theorem quotient_anticompact (hn : NodecSpace X) : AnticompactSpace (SeparationQuotient X) := by
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) :=
    ⟨fun {_ _ _} h h' ↦ tendsto_nhds_unique h h'⟩
  have := openOrbitsSpace (X := X) inferInstance
  exact anticompact (hn.of_isEmbedding isEmbedding_mkSection)

/-- The quotient is anticompact, and each compact subset of the space meets only
finitely many classes of indistinguishable points. -/
theorem compact_classes (hn : NodecSpace X) :
    AnticompactSpace (SeparationQuotient X) ∧
      ∀ K : Set X, IsCompact K → (SeparationQuotient.mk '' K).Finite := by
  have := quotient_anticompact hn
  exact ⟨this, fun _ hk ↦ AnticompactSpace.finite_of_isCompact _
    (hk.image SeparationQuotient.continuous_mk)⟩

theorem upgrade [CountableNetwork X] (hn : NodecSpace X) : CountableKNetwork X := by
  have := quotient_anticompact hn
  have := (countableNetwork_iff (X := X)).mpr inferInstance
  exact countableKNetwork_iff.mp CountableKNetwork.of_anticompact

theorem sigma_upgrade [SigmaLocallyFiniteNetwork X] (hn : NodecSpace X) :
    SigmaLocallyFiniteKNetwork X := by
  have := quotient_anticompact hn
  have := (sigmaLocallyFiniteNetwork_iff (X := X)).mpr inferInstance
  exact sigmaLocallyFiniteKNetwork_iff.mp SigmaLocallyFiniteKNetwork.of_anticompact

end TopologyByExample.NodecDensity
