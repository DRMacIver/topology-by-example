/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Sigma
public import TopologyByExample.Forcing.Tall.Tree
public import TopologyByExample.Forcing.Tall.Nsv
public import TopologyByExample.Forcing.NarrowColumns.Columns
public import TopologyByExample.Forcing.NarrowSplitting.Family
public import TopologyByExample.Forcing.SmallSplitting.Reaping
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet

/-!
# Two models with splitting columns and a Souslin tree

Use the narrow σ-centred iteration over the NSV ground, or over a ground with a tree coding
a pair of Souslin trees. In the latter case, force with one of the pair. The second tree
remains Souslin and the tower number falls to ℵ₁, while the splitting number remains ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel _root_.TopologyByExample.Forcing.SplittingColumns CoherentNormality

/-- The σ-centred iteration preserves normal binary Souslin trees and σ-centred NSV towers. -/
theorem exists_sigma_extension (M : CTM.{u})
    (h1 : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (h2 : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
      (aleph3In M.carrier)) :
    ∃ N : CTM.{u}, M.carrier ⊆ N.carrier ∧ aleph1In N.carrier = aleph1In M.carrier ∧
      (∀ S ∈ M.carrier, IsBinarySouslinTreeIn M.carrier S → IsBinarySouslinTreeIn N.carrier S) ∧
      (ExistsSigmaCentredNSVTowerIn M.carrier → ExistsSigmaCentredNSVTowerIn N.carrier) ∧
      ¬ TowerNumberEqAleph1In N.carrier ∧ ContinuumEqAleph3In N.carrier ∧
      PowerAleph2LeContinuumIn N.carrier ∧ SplitsSmall N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ BoundedTestsIn N.carrier (aleph2In N.carrier) := by
  let I := narrow M.carrier
  obtain ⟨book, hb, hbf, raw, h, hhit⟩ := exists_sigma M h2
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨-, ht, hc, hp, hs⟩ := sigma_values h2 h hhit hG
  exact ⟨M.extend P hG, subset_genericExtension P hG.one_mem, ccc_aleph1In_eq M P h.ccc hG,
    fun _ hS hT ↦ h.preserves hG hS hT, fun hn ↦ hn.extend M P h.ccc hG, ht, hc, hp, hs,
    I.small_splitting hb hbf hG rfl rfl h1 h.all_ccc hs,
    I.boundedTestsIn hb hbf hG rfl rfl h1 h.all_ccc ht⟩

/-- The model with a σ-centred NSV tower and a surviving Souslin tree. -/
theorem exists_sigma_columns_nsv : ∃ N : CTM.{u},
    (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
    ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
    SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
    ReapingNumberEqContinuumIn N.carrier ∧ ExistsSigmaCentredNSVTowerIn N.carrier := by
  obtain ⟨M, h1, h2, ⟨S, hS, hT⟩, hn⟩ := exists_nsv_ground.{u}
  obtain ⟨N, hMN, -, htree, hns, ht, hc, hp, hs, hs2, hv⟩ := exists_sigma_extension M h1 h2
  have hst : ExistsBinarySouslinTreeIn N.carrier := ⟨S, hMN hS, htree _ hS hT⟩
  have hma := fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hst
  have hcov := mt CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In ht
  exact ⟨N, UniverseProfile.holds_largeTowerNumber ht hcov hma false (by simp [hst]),
    fun h ↦ hs.large h.2, hp, hs2, hv.splittingColumnsIn aleph2In_mem hc.1 hc.2 hp,
    hs.reaping hc, hns hn⟩

/-- Force with one tree of a preserved pair, keeping the other and splitting columns. -/
theorem exists_tree_columns : ∃ N : CTM.{u},
    (UniverseProfile.withTree false false true true true true false false).Holds N.carrier ∧
    ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
    SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
    ReapingNumberEqContinuumIn N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
    SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hg, W, hW, hWT, hcode⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨K, hMK, h1, htree, -, ht, hc, hp, hs, hs2, hv⟩ := exists_sigma_extension M
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    (hg _ aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  obtain ⟨S, T, hS, hT, hSS, hTT, hccc⟩ := hcode _ hMK h1 (htree W hW hWT)
  obtain ⟨G, hG, -⟩ := exists_generic K (b3SouslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
  let N := K.extend _ hG
  have hN := RemovesQSets.of_pair K hS hSS hG hT hTT hccc
  obtain ⟨hs', hb, hcov, hw, he, hu, hs2', hv', hc', hp', hr⟩ :=
    tree_values K hS hSS hG ht hs hc hp hs2 hv
  have h0 := mt hN.ch.mp (mt chIn_implies_towerNumberEqAleph1In ht)
  have hpow := hN.power.mpr (existsQSetIn_of_not_towerNumberEqAleph1In ht).powerAleph1EqContinuumIn
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hcell : (UniverseProfile.withTree false false true true true true false false).Cell
      N.carrier := by
    constructor <;> simp [UniverseProfile.withTree, N, *]
  have ht' : TowerNumberEqAleph1In N.carrier := by
    by_contra h
    exact hN.noQSet (existsQSetIn_of_not_towerNumberEqAleph1In h)
  exact ⟨N, hcell.holds hN.souslin hN.noQSet ht' rfl rfl rfl rfl,
    fun h ↦ hr.large h.2, hp', hs2', hv', hr.reaping hc', hw, he, hu⟩

assert_standard_axioms exists_sigma_columns_nsv
assert_standard_axioms exists_tree_columns

end TopologyByExample.Forcing.Tall
