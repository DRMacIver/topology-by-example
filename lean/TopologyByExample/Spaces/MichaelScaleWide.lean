/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleSeparation
public import TopologyByExample.Spaces.UncountablePowerNotD
public import TopologyByExample.Spaces.WideDiscreteClosedPower
public import TopologyByExample.Spaces.WideDiscreteSmallTests
public import TopologyByExample.Spaces.WideDiscreteTransfer
public import TopologyByExample.Spaces.WideDiscreteConsequences

/-!
# Closed test spaces in the uncountable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open MichaelModification Cardinal

namespace Scale

variable (s : Scale) (I : Type)

theorem closed_nat : ∃ f : ℕ → s.Space, IsClosedEmbedding f := by
  have : T2Space s.Space := hausdorff
  exact exists_isClosedEmbedding_nat_of_not_countablyCompact
    (s.family.not_countablyCompact s.escapes)

theorem closed_nat_power : ∃ g : (I → ℕ) → s.Power I, IsClosedEmbedding g := by
  obtain ⟨f, hf⟩ := s.closed_nat
  exact ⟨fun t i ↦ f (t i), IsClosedEmbedding.piMap fun _ ↦ hf⟩

private theorem nat_not_compact : ¬CompactSpace ℕ := not_compactSpace_iff.mpr inferInstance

theorem large_discrete (hi : 𝔠 ≤ #I) :
    ∃ t : Set (s.Power I), IsClosed t ∧ IsDiscrete t ∧ 𝔠 ≤ #t := by
  obtain ⟨f, hf⟩ := s.closed_nat_power I
  obtain ⟨t, ht, hd, hc⟩ := WideDiscrete.large_discrete hi nat_not_compact
  refine ⟨f '' t, hf.isClosed_iff_image_isClosed.mp ht, hd.image hf.isInducing, ?_⟩
  rwa [mk_image_eq hf.injective]

theorem not_pseudoradial (hi : 𝔠 ≤ #I) : ¬RadialMore.Pseudo (s.Power I) := by
  obtain ⟨_, hf⟩ := s.closed_nat_power I
  exact fun _ ↦ WideDiscrete.not_pseudoradial hi nat_not_compact
    (Subspaces.pseudoradial hf.isEmbedding hf.isClosed_range.isLocallyClosed)

variable [Uncountable I]

theorem not_meta : ¬MetaLindelofSpace (s.Power I) := by
  obtain ⟨_, hf⟩ := s.closed_nat_power I
  exact fun h ↦ WideDiscrete.not_meta nat_not_compact (Subspaces.metaLindelof hf h)

theorem not_radial : ¬RadialSpace (s.Power I) := by
  obtain ⟨_, hf⟩ := s.closed_nat_power I
  exact fun _ ↦ WideDiscrete.not_radial nat_not_compact
    (CompactHausdorff.radial_of_isEmbedding hf.isEmbedding)

theorem not_pseudonormal : ¬PseudonormalSpace (s.Power I) := by
  obtain ⟨_, hf⟩ := s.closed_nat
  exact WideDiscrete.not_pseudonormal_of_closed hf

theorem not_countably_metacompact : ¬CountablyMetacompactSpace (s.Power I) := by
  obtain ⟨_, hf⟩ := s.closed_nat
  exact WideDiscrete.not_countablyMetacompact_of_closed hf

theorem not_d : ¬VanDouwenDSpace (s.Power I) := by
  obtain ⟨_, hf⟩ := s.closed_nat_power I
  exact fun h ↦ WideDiscrete.naturals (h.of_closedEmbedding hf)

theorem not_countably_tight : ¬CountablyTightSpace (s.Power I) := by
  have : T2Space s.Space := hausdorff
  have := s.nontrivial
  exact WideDiscrete.not_countablyTight

end Scale

end TopologyByExample.MichaelScale
