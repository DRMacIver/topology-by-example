/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionDimension
public import TopologyByExample.Spaces.DeletionSelection
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
import TopologyByExample.Spaces.LeafBundle010
import TopologyByExample.Spaces.PairedMoore
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
import TopologyByExample.Theorems.RetractGames

/-!
# Countable deletions on Moore's L-space

The unshifted member of the paired Moore sum is a retract, so it is
Rothberger. Its countable-deletion refinement keeps that property but
loses countable dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion.Moore

open CoverGames OpenProblemFrontierSpaces

/-- Moore's L-space is uncountable since it is not separable. -/
theorem uncountable : Uncountable MooreZfcLSpace :=
  ⟨fun _ ↦ mooreZfcLSpace_not_separable inferInstance⟩

/-- The Fréchet property of the original space gives countable tightness. -/
theorem countablyTight : CountablyTightSpace MooreZfcLSpace := by
  have := OpenProblemSpacesMainClosures.mooreZfcLSpace_frechetUrysohn
  exact CompactHausdorff.sequential_countablyTight

/-- The unshifted copy of Moore's space is a retract of the Rothberger sum. -/
theorem rothberger : Wins .point .one .sequence MooreZfcLSpace := by
  let r : PairedMoore.Space → PairedMoore.Copy false
    | ⟨false, x⟩ => x
    | ⟨true, _⟩ => ⟨⊥⟩
  have hr : Continuous r := by
    rw [continuous_sigma_iff]
    rintro (_ | _)
    · exact continuous_id
    exact continuous_const
  exact PairedMoore.rothberger.of_retract (i := Sigma.mk (β := PairedMoore.Copy) false)
    continuous_sigmaMk hr (fun _ ↦ rfl)

/-- The countable-deletion refinement of Moore's L-space is Hausdorff. -/
theorem hausdorff : T2Space (CountableDeletion MooreZfcLSpace) := by
  have := BasicSeparation.mooreZfcLSpace_t2
  exact .of_injective_continuous (f := out) (fun _ _ h ↦ h) continuousOut

/-- The refinement of Moore's space is Rothberger. -/
theorem refined_rothberger : Wins .point .one .sequence (CountableDeletion MooreZfcLSpace) :=
  rothberger_of_original rothberger

/-- The refinement of Moore's space cannot be covered by countably many
zero-dimensional subspaces. -/
theorem refined_dimension :
    ¬CountableDimensionalSpace (CountableDeletion MooreZfcLSpace) := by
  have := mooreZfcLSpace_hereditarilyLindelof
  have := countablyTight
  have := uncountable
  exact not_countableDimensional

end TopologyByExample.CountableDeletion.Moore
