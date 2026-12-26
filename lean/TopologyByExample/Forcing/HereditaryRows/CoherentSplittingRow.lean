/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.NoTreeRow
public import TopologyByExample.Forcing.HereditaryRows.Principle
import TopologyByExample.Forcing.HereditaryRows.Martin
import TopologyByExample.Forcing.SmallSplitting.CohenSplitting
import TopologyByExample.Forcing.SmallSplitting.PairRow
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.SmallSplitting.CohenTwist
import TopologyByExample.Forcing.SmallSplitting.MartinCardinals
import TopologyByExample.Forcing.SmallSplitting.Model
import TopologyByExample.Forcing.Examples.LargeMAModel
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Universe.QSet

/-!
# A small splitting number together with free or bounded sets

* `exists_all_large_noTree_splittingNumberSmall_freeOrBounded`: a model in which `𝔱 = ℵ₁`, the
  numbers `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are greater than `ℵ₁`, `2^ℵ₁ = 𝔠`, there are no
  Souslin tree and no uncountable `Q`-set, the splitting number is smaller than the continuum and
  than `ℵ_ω`, and for each relation on `ω₁` there is an uncountable set which is free or all of
  whose finite subsets have upper bounds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentTree CoherentTree.IterationData

/-- **The profile with large cardinal characteristics, no Souslin tree and no uncountable `Q`-set is
consistent with a small splitting number and free or bounded sets.** -/
theorem exists_all_large_noTree_splittingNumberSmall_freeOrBounded : ∃ N : CTM.{u},
    (withoutTree false false true true true true false false).Holds N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingNumberSmallIn N.carrier ∧
        FreeOrBoundedIn N.carrier := by
  obtain ⟨M, S, hS, hT, hcoh, hMA, hs2, hc⟩ := exists_ctm_martinAxiomFor_splitting.{u}
  have hP : HasCCC M.carrier (b3SouslinTreePoset S hS hT) := b3SouslinTreePoset_hasCCC S hS hT
  have ht := hMA.not_towerNumberEqAleph1In hP
  have hp := (existsQSetIn_of_not_towerNumberEqAleph1In ht).powerAleph1EqContinuumIn
  obtain ⟨G, hG, -⟩ := exists_generic M (b3SouslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  have h2 := hs2.souslinTree M hS hT hG
  have h3 := (continuumGeAlephOmegaIn_implies_continuumGtAleph2In hc).souslinTree M hS hT hG
  have hT' := not_existsBinarySouslinTreeIn M hS hT hcoh hMA hG
  have hQ := souslinTree_not_existsQSetIn M hS hT hG
  have hp' := (souslinTree_powerAleph1EqContinuumIn_iff M hS hT hG).mpr hp
  have hs := mt (fun h ↦ splittingNumberEqAleph1In_implies_towerNumberEqAleph1In
    ((souslinTree_splittingNumberEqAleph1In_iff M hS hT hG).mp h)) ht
  have hb := mt (souslinTree_boundingNumberEqAleph1In_iff M hS hT hG).mp
    (hMA.not_boundingNumberEqAleph1In hP)
  have hcov := mt (souslinTree_meagreCoveringEqAleph1In_iff M hS hT hG).mp
    (hMA.not_meagreCoveringEqAleph1In hP)
  have h0 := mt chIn_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP' := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hcell : (withoutTree false false true true true true false false).Cell
      (M.extend _ hG).carrier := by
    constructor <;> simp [withoutTree, withTree, *]
  exact ⟨M.extend _ hG, holds_of_cell hcell
    (by simp [withoutTree, hT'])
    (by simp [withoutTree, withTree, hQ])
    (tower hQ) rfl rfl, h2, h2.splittingNumberSmallIn h3,
    freeOrBoundedIn_extend M hS hT hcoh hMA hG⟩

end TopologyByExample.Forcing.UniverseProfile
