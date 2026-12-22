/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibreChain.Family
public import TopologyByExample.Spaces.RationalGrid
public import TopologyByExample.Spaces.SparseTwin024
import TopologyByExample.Theorems.Consolidated.Sweep30Part04
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures

/-!
# Two densely labelled spaces

The metric hedgehog gives a rigid Baire example without weak local compactness.
The rational grid gives a rigid example that is meagre in itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.FibreChain

open Spaces.CountableMetricHedgehog OpenProblems.Solutions.Sweep30F1Witnesses

/-- A densely labelled metric hedgehog. -/
def hedgehog : Data := by
  have := separable
  have nt : Nontrivial Hedgehog := by
    by_contra! hs
    exact not_compact inferInstance
  exact ⟨Hedgehog, nt, by have := hedgehog_contractible; infer_instance, locallyConnected,
    inferInstance, separable, Spaces.CountableMetricHedgehog.sigmaCompactSpace,
    Theorems.DispersionSetOnlyMainClosures.countableMetricHedgehog_hasCountableDispersionSet,
    (exists_label Hedgehog).choose, (exists_label Hedgehog).choose_spec.1,
    (exists_label Hedgehog).choose_spec.2⟩

/-- The base contracts along the spines. -/
theorem hedgehog_contracts : ContractibleSpace hedgehog.carrier := hedgehog_contractible

/-- Completeness gives the Baire property on the base. -/
theorem hedgehog_baire : BaireSpace hedgehog.carrier := by
  change BaireSpace Hedgehog
  have := isCompletelyMetrizableSpace
  infer_instance

/-- The origin has no compact neighbourhood. -/
theorem hedgehog_not_weak : ¬WeaklyLocallyCompactSpace hedgehog.carrier := by
  change ¬WeaklyLocallyCompactSpace Hedgehog
  intro h
  exact hedgehog_not_locallyCompact inferInstance

/-- A densely labelled rational grid. -/
def grid : Data :=
  ⟨RationalGrid.Space false, inferInstance, ⟨inferInstance⟩, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, (exists_label (RationalGrid.Space false)).choose,
    (exists_label (RationalGrid.Space false)).choose_spec.1,
    (exists_label (RationalGrid.Space false)).choose_spec.2⟩

/-- The rational grid is covered by countably many nowhere dense lines. -/
theorem grid_not_baire : ¬BaireSpace grid.carrier := by
  intro h
  exact not_isMeagre_of_isOpen (X := grid.carrier) isOpen_univ univ_nonempty
    (RationalGrid.meagre false)

end TopologyByExample.FibreChain
