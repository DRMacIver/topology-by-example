/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Factors
public import TopologyByExample.Slices.Dispersion.Open
public import TopologyByExample.Spaces.RSWPol
import all TopologyByExample.Slices.Dispersion.Open
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.TinyBundle021
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# An open extension that fails countable dimension

The Rubin–Schori–Walsh space is totally disconnected and is not countable-dimensional.
It remains a dense open subspace in its open extension. The added point gives a
contraction and is a dispersion set by itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy

/-- The open extension of a nonempty Baire space is Baire. -/
theorem openExtension_baire {X : Type} [TopologicalSpace X] [Nonempty X] [BaireSpace X] :
    BaireSpace (OpenExtension X) := by
  constructor
  intro U ho hd
  have h := dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage OpenExtension.continuous_some)
    (fun n ↦ Dense.preimage (hd n) OpenExtension.isOpenMap_some)
  rw [← preimage_iInter] at h
  exact (OpenExtension.denseRange_some.dense_image OpenExtension.continuous_some h).mono
    (image_preimage_subset _ _)

/-- The open extension of the Rubin–Schori–Walsh space supplies the dimension sign
without changing any other input sign. -/
theorem dimensionFactor :
    Factor (OpenExtension RSWSpace) True True False True True True True True True True := by
  let := rswSpace_infinite
  let := rswSpace_completelyMetrizable
  have : ContractibleSpace (OpenExtension RSWSpace) :=
    SpecializationContractions.contractible_of_extremum OpenExtension.point
      (Or.inl OpenExtension.specializes_point)
  refine ⟨iff_true_intro alphaOne_of_firstCountable, iff_true_intro openExtension_baire,
    iff_false_intro ?_, iff_true_intro CountablePiWeight.of_second,
    iff_true_intro (OpenExtension.dispersion_transfer.mpr rswSpace_hasCountableDispersionSet),
    iff_true_intro (semi_of_weak weak_of_contractible), iff_true_intro strong_of_paracompact,
    iff_true_intro open_subparacompact, iff_true_intro ⟨_, isBasis_countableBasis _,
      (le_aleph0_iff_set_countable.mpr (countable_countableBasis _)).trans
        aleph0_le_continuum⟩, contractible_simplyConnected, contractible_acyclic,
    iff_true_intro OpenExtension.fixedPointProperty,
    OpenExtension.point, OpenExtension.isClosed_singleton_point⟩
  intro h
  exact rswSpace_not_countableDimensional
    (PolishSpaces.countableDimensionalSpace_of_isEmbedding OpenExtension.isEmbedding_some)

/-- The dimension-only failure is available in the bridge construction. -/
theorem dimensionSupply : Supply True True False True True True True True True True :=
  ⟨_, _, dimensionFactor⟩

end TopologyByExample.Pilot
