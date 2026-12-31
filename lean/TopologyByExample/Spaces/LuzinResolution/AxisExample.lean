/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Maps
public import TopologyByExample.Theorems.LuzinResolution.Axis.Profile
public import TopologyByExample.Theorems.LuzinResolution.Axis.Dimension
public import TopologyByExample.Theorems.LuzinResolution.Axis.ClosedPartition
public import TopologyByExample.Theorems.LuzinResolution.OuterBases
import TopologyByExample.Theorems.FactorTransfers

/-!
# A rigid midpoint axis under CH

Take the member indexed by the empty set in the incomparable
family. This connected punctiform space has the fixed-point
property and admits a countable partition into closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

variable (ch : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- The master set of sites containing every member of the family. -/
noncomputable def ambient : Set ℝ := (Selection.family ch).choose

/-- The family of subsets of the master set, indexed by sets of reals. -/
noncomputable def members : Set ℝ → Set ℝ := (Selection.family ch).choose_spec.choose

/-- The family has the test property controlling maps between its axes. -/
theorem selected : Selection.Family (ambient ch) (members ch) :=
  (Selection.family ch).choose_spec.choose_spec

/-- The sites in the member indexed by the empty set. -/
noncomputable def chosen : Set ℝ := members ch ∅

/-- The selected midpoint axis. -/
abbrev Example := Points (chosen ch)

private theorem thin : Thin (chosen ch) := (selected ch).member ∅

private theorem throughout : Throughout (chosen ch) := (selected ch).throughout ∅

theorem rigidity : RigidSpace (Example ch) := rigid (selected ch) ∅

theorem hereditarilySeparable : HereditarilySeparableSpace (Example ch) := by
  have := (thin ch).hereditarilySeparable
  exact Factors.hereditarilySeparable IsEmbedding.subtypeVal

theorem perfect : PerfectlyNormalSpace (Example ch) := by
  have := (thin ch).perfect
  infer_instance

theorem hereditarilyLindelof : HereditarilyLindelofSpace (Example ch) := by
  have := (thin ch).perfect
  have : HereditarilyLindelofSpace (Space (chosen ch)) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact Factors.hereditarilyLindelof IsEmbedding.subtypeVal

theorem countableType : CountableTypeSpace (Example ch) := by
  have := (thin ch).perfect
  exact subspace_countable_type IsEmbedding.subtypeVal

theorem submetrizable : SubmetrizableSpace (Example ch) := submetric _

theorem stronglyChoquet : StronglyChoquetSpace (Example ch) := choquet _

theorem connectedSpace : ConnectedSpace (Example ch) := connected (thin ch)

theorem fixedPoint : FixedPointProperty (Example ch) := fixed (thin ch)

theorem punctiformSpace : PunctiformSpace (Example ch) := punctiform (thin ch) (throughout ch)

theorem noSigmaConnected : ¬RadialMore.SigmaConnected (Example ch) :=
  not_sigma_connected (throughout ch)

theorem notLocallyConnected : ¬LocallyConnectedSpace (Example ch) :=
  not_locally_connected (thin ch) (throughout ch)

theorem notLocallySecondCountable : ¬LocallySecondCountableSpace (Example ch) := by
  intro hc
  let p := atPos (chosen ch) 0 (by simp)
  obtain ⟨V, hv, hs⟩ := hc.out p
  exact every_locus (thin ch) (throughout ch) p V hv hs

theorem notSemiMetric : ¬Develop.Semi (Example ch) := nonsemi (thin ch) (throughout ch)

theorem notNetwork : ¬CountableNetwork (Example ch) := no_network (thin ch) (throughout ch)

theorem notSigma : ¬SigmaCompactSpace (Example ch) := no_sigma (thin ch) (throughout ch)

theorem notPseudo : ¬PseudocompactSpace (Example ch) :=
  no_pseudocompact (thin ch) (throughout ch)

theorem notLindelofSigma : ¬LindelofSigma (Example ch) :=
  no_lindelofSigma (thin ch) (throughout ch)

theorem countableDim : CountableDimensionalSpace (Example ch) := countable_dimension _

theorem dimOne : DimAtMostOneSpace (Example ch) := subdimension (thin ch) IsEmbedding.id

theorem cutPoint : HasCutPoint (Example ch) := has_cut (thin ch)

theorem notCutPointSpace : ¬CutPointSpace (Example ch) := not_all_cut (thin ch)

theorem notBiconnected : ¬BiconnectedSpace (Example ch) := not_biconnected (thin ch)

theorem countableDispersion : HasCountableDispersionSet (Example ch) := dispersion _

end Axis

end TopologyByExample.LuzinResolution
