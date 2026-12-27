/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteTransfer
public import TopologyByExample.Spaces.WideDiscretePadding
public import TopologyByExample.Theorems.Subspaces.LocallyClosed
public import TopologyByExample.Theorems.RadialMore

/-!
# Closed discrete sets and pseudoradiality of wide powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

variable {I X : Type} [TopologicalSpace X] [T1Space X] [SecondCountableTopology X]

/-- Fix coordinates outside a copy of the unit interval and restrict
all values to a closed discrete copy of the natural numbers. -/
theorem continuum (hi : 𝔠 ≤ #I) (h : ¬CompactSpace X) :
    ∃ g : NaturalsContinuumPower → (I → X), IsClosedEmbedding g := by
  obtain ⟨e⟩ := (le_def _ _).mp (mk_unitInterval.trans_le hi)
  obtain ⟨f, hf⟩ := factor h
  obtain ⟨g, hg⟩ := pad e
  have he : IsClosedEmbedding (fun t : I → ℕ ↦ fun i ↦ f (t i)) :=
    IsClosedEmbedding.piMap fun _ ↦ hf
  exact ⟨_, he.comp hg⟩

theorem not_pseudoradial (hi : 𝔠 ≤ #I) (h : ¬CompactSpace X) :
    ¬RadialMore.Pseudo (I → X) := by
  obtain ⟨_, hf⟩ := continuum hi h
  exact fun _ ↦ RadialMore.power
    (Subspaces.pseudoradial hf.isEmbedding hf.isClosed_range.isLocallyClosed)

theorem large_discrete (hi : 𝔠 ≤ #I) (h : ¬CompactSpace X) :
    ∃ s : Set (I → X), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨f, hf⟩ := continuum hi h
  obtain ⟨s, hs, hd, hc⟩ := NaturalsContinuumPower.closedDiscreteContinuum
  refine ⟨f '' s, hf.isClosed_iff_image_isClosed.mp hs, hd.image hf.isInducing, ?_⟩
  rwa [mk_image_eq hf.injective]

end TopologyByExample.WideDiscrete
