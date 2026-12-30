/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRows.Profile
public import TopologyByExample.Spaces.UltrafilterRows.EarlierCodes
public import TopologyByExample.Theorems.UltrafilterRows.Hereditary
public import TopologyByExample.Theorems.UltrafilterRows.Characterization

/-!
# The exact role of CH for the Cantor refinement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

/-- The full Cantor refinement shrinks precisely under CH. -/
theorem shrinking_iff_ch : ShrinkingSpace Refinement ↔ continuum.{0} = ℵ₁ := by
  have := small_neighbourhoods
  have := hausdorff_space
  have := ultranormal_space
  have := cp
  have : NormalSpace Refinement := normal_of_ultranormal
  rw [common.shrinking_iff projection.injective, size]
  exact ⟨fun h ↦ le_antisymm h (aleph_one_le_iff.mpr aleph0_lt_continuum), Eq.le⟩

theorem shrinking_of_ch (ch : continuum.{0} = ℵ₁) : ShrinkingSpace Refinement :=
  shrinking_iff_ch.mpr ch

theorem not_shrinking (hn : continuum.{0} ≠ ℵ₁) : ¬ ShrinkingSpace Refinement :=
  mt shrinking_iff_ch.mp hn

/-- Under CH the approximation by ordinary closures works on every
subspace, not just on the whole space. -/
theorem hereditarily_separable (ch : continuum.{0} = ℵ₁) :
    HereditarilySeparableSpace Refinement :=
  (almost ch).hereditary projection.injective

theorem perfectly_normal (ch : continuum.{0} = ℵ₁) : PerfectlyNormalSpace Refinement := by
  have := hausdorff_space
  have := zero_dimensional
  exact (almost ch).perfect projection.injective projection_continuous

theorem hereditary_separation (ch : continuum.{0} = ℵ₁) (S : Set Refinement) :
    UltranormalSpace S ∧ CountablyParacompactSpace S := by
  have := zero_dimensional
  exact (almost ch).subspaces projection.injective projection_continuous S

theorem hereditary_shrinking (ch : continuum.{0} = ℵ₁) (S : Set Refinement) :
    ShrinkingSpace S := by
  have := hausdorff_space
  have := zero_dimensional
  have := small_neighbourhoods
  have := LocallyCountableSpace.countablyTightSpace (X := Refinement)
  exact (almost ch).shrinking projection.injective projection_continuous ch size.le S

end

end TopologyByExample.UltrafilterRows
