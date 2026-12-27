/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalOrbits
public import TopologyByExample.Spaces.DirectionalIntervalSeparable
public import TopologyByExample.Spaces.DirectionalIntervalSequences
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.CpTargetProducts

/-!
# Category, cellularity and tightness

The dense cube gives the Baire property and separable factors suffice for
the countable chain condition. Tightness still detects uncountable powers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Cardinal

/-- The central cube is a dense compact Hausdorff subspace. -/
theorem baire (ι : Type*) : BaireSpace (ι → Space) :=
  baireSpace_of_isInducing_of_denseRange embedding_sectionMap.toIsInducing dense_sectionMap

/-- The countable chain condition holds for all powers. -/
theorem ccc (ι : Type*) :
    ∀ S : Set (Set (ι → Space)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_pi_of_separable

/-- Uncountable products fail to have countable tightness. -/
theorem not_countablyTight (ι : Type*) [Uncountable ι] : ¬CountablyTightSpace (ι → Space) :=
  PointwiseFunctionSpace.not_countablyTight_power

/-- Up to continuum many coordinates, the invariant dense cube
obstructs countable dense homogeneity. -/
theorem not_cdh {ι : Type} [Nonempty ι] (h : #ι ≤ 𝔠) :
    ¬CountableDenseHomogeneousSpace (ι → Space) := by
  have := (separable_iff ι).mpr h
  exact not_countableDenseHomogeneous ι

end TopologyByExample.DirectionalInterval
