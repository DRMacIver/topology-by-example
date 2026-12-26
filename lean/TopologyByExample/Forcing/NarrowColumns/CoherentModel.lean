/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.CoherentStage
public import TopologyByExample.Forcing.Tall.Tree
public import TopologyByExample.Forcing.SmallSplitting.Reaping
public import TopologyByExample.Forcing.CoherentNormality.Models
public import TopologyByExample.Forcing.HereditaryRows.Principle
import TopologyByExample.Forcing.HereditaryRows.Martin
import TopologyByExample.Forcing.CoherentNormality.Colouring
import TopologyByExample.Forcing.SmallSplitting.MartinCardinals
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Splitting columns with the colouring and separation principles

Force last with the coherent tree. The tower number falls to `ℵ₁`, but
the splitting number remains `ℵ₂`. The continuum and the reaping number
are both `ℵ₃`, and there are still enough tests for splitting columns.

The profile calculation follows Claude's (Anthropic's AI model) proof in
`SmallSplitting.NoTreeRow`. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree CoherentNormality
  _root_.TopologyByExample.Forcing.SplittingColumns

/-- A model of the colouring, separation, unpredictability and splitting columns
principles with `𝔱 = ℵ₁ < 𝔰 = ℵ₂ < 𝔠 = ℵ₃`. -/
theorem exists_ctm_coherent_splittingColumns :
    ∃ N : CTM.{u},
      (UniverseProfile.withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph3In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingNumberSmallIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ Tall.SplitsSmall N.carrier ∧
      BorelGuessesMissedIn N.carrier ∧ ColouringPrincipleIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier ∧
      SplittingColumnsIn N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨M, S, hS, hT, hcoh, hMA, hc, hp, hr, hs2, hv⟩ := Tall.exists_coherent_stage.{u}
  have hP : HasCCC M.carrier (b3SouslinTreePoset S hS hT) := b3SouslinTreePoset_hasCCC S hS hT
  have ht := hMA.not_towerNumberEqAleph1In hP
  have hpow := (existsQSetIn_of_not_towerNumberEqAleph1In ht).powerAleph1EqContinuumIn
  obtain ⟨G, hG, -⟩ := exists_generic M (b3SouslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  obtain ⟨hs, hb, hcov, hwb, hse, huc, h2, hV, hc', hp', hsplit⟩ :=
    Tall.tree_values M hS hT hG ht hr hc hp hs2 hv
  have hT' := not_existsBinarySouslinTreeIn M hS hT hcoh hMA hG
  have hQ := souslinTree_not_existsQSetIn M hS hT hG
  have hp1 := (souslinTree_powerAleph1EqContinuumIn_iff M hS hT hG).mpr hpow
  have h0 := mt chIn_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hpart := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hcell : (UniverseProfile.withoutTree false false true true true true false false).Cell
      (M.extend _ hG).carrier := by
    constructor <;> simp [UniverseProfile.withoutTree, UniverseProfile.withTree, *]
  exact ⟨M.extend _ hG, UniverseProfile.holds_of_cell hcell
    (by simp [UniverseProfile.withoutTree, hT'])
    (by simp [UniverseProfile.withoutTree, UniverseProfile.withTree, hQ])
    (UniverseProfile.tower hQ) rfl rfl, hc', hp', h2, h2.splittingNumberSmallIn hsplit.large,
    hsplit.reaping hc', hsplit, hwb, colouringPrincipleIn_extend hcoh hMA hG, hse, huc, hV,
    freeOrBoundedIn_extend M hS hT hcoh hMA hG⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_ctm_coherent_splittingColumns
