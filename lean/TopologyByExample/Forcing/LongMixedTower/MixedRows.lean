/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.Forcing.LongMixedTower.HechlerRow
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoherentTree.Models
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.LongMixedTower.CohenSplitting
import TopologyByExample.Forcing.LongMixedTower.WideMartin
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Large tower families with `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`: `Q`-sets and Souslin's hypothesis

Add `ω₁` Cohen reals to a model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂`, and then use the mixed iteration of length
`ω₂`. The tower families of the first model remain. This gives the values `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`
together with a large tower family in three further cases: with an uncountable `Q`-set and a Souslin
tree, with an uncountable `Q`-set and no Souslin tree, and with neither. In the last case the
iteration is followed by forcing with a coherent Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ConvergenceRows3

open TransitiveModel UniverseProfile TowerFamily CompactnessFails Hechler HechlerSouslin

/-- A model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` with a coherent Souslin tree `S`, and a ccc extension with an
eventually splitting sequence in which `S` is still a Souslin tree. -/
theorem exists_coherent_ground : ∃ M₀ M : CTM.{u}, KeepsCardinals M₀ M ∧
    TowerNumberEqContinuumIn M₀.carrier ∧ ¬ CHIn M₀.carrier ∧
    ContinuumEqAleph2In M.carrier ∧ PowerAleph1EqContinuumIn M.carrier ∧
    (∃ A ∈ M.carrier, EventuallySplits M.carrier A (aleph1In M.carrier)) ∧
    ∃ S ∈ M.carrier, CoherentTree.Coherent S ∧ IsBinarySouslinTreeIn M.carrier S := by
  obtain ⟨M, S, hS, hT, hco, hMA, hCH, hc, hp⟩ :=
    CoherentTree.exists_ctm_martinAxiomFor_coherent.{u}
  have hMAs : b3MAaleph1SigmaCentred M.carrier := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ (b3SouslinTreePoset_hasCCC S hS hT))
  have hSC := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let P := cohenPoset M.carrier (aleph1In M.carrier) h1
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC h1
  have hs : HasInjectionIn M.carrier P.P (aleph2In M.carrier) :=
    hasInjectionIn_trans P.P_mem h1 aleph2In_mem (hasInjectionIn_cohenPoset_card h1
      isCardinalIn_aleph1In omega_subset_aleph1In) (hasInjectionIn_of_subset h1
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  obtain ⟨hcG, hpG⟩ := continuum_of_ccc M P hccc hs hc hp hG
  obtain ⟨A, hA, hAs⟩ := SplittingCompacta.cohenPoset_exists_eventuallySplits M hG
  have e1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact ⟨M, M.extend P hG, keepsCardinals_of_ccc M _ hccc hG,
    towerNumberEqContinuumIn_of_martin hSC, hCH, hcG, hpG, ⟨A, hA, e1.symm ▸ hAs⟩,
    S, hsub hS, hco, cohenPoset_preserves_binarySouslinTree M h1 hG hS hT⟩

/-- The values of the profile with a `Q`-set, from the cardinal conditions. -/
private theorem holds_qset {sh : Bool} (N : CTM.{u}) (hc : ContinuumEqAleph2In N.carrier)
    (hs : SplittingNumberEqAleph1In N.carrier) (hb : ¬ BoundingNumberEqAleph1In N.carrier)
    (hC : ¬ MeagreCoveringEqAleph1In N.carrier) (hQ : ExistsQSetIn N.carrier)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true true true true true false false sh).Holds N.carrier := by
  have hp := hQ.powerAleph1EqContinuumIn
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hC
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine holds_of_cell ?_ hT (by simp [withQSet, hQ])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) rfl rfl
  constructor <;> simp [withQSet, withTree, *]

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, an uncountable `Q`-set, a Souslin tree and
a large tower family. -/
theorem realised_hechler_qset_tree_towerFamily :
    ∃ N : CTM.{u}, (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M₀, M, hM, ht, hCH, hc, hp, ⟨A, hA, hs⟩, S, hS, -, hST⟩ := exists_coherent_ground.{u}
  obtain ⟨P, G, hG, hP, hc', -, hs', hb, hC, hQ, hSN, hT, -⟩ :=
    exists_long_mixed_souslin M hc hp hA hs hS hST
  exact ⟨_, holds_qset _ hc' hs' hb hC hQ (by simpa using ⟨S, hSN, hT⟩), hc',
    (hM.trans (keepsCardinals_of_ccc M P hP hG)).largeTowerFamilyIn ht hCH hc'.2⟩

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, an uncountable `Q`-set, no Souslin tree
and a large tower family. -/
theorem realised_hechler_qset_noTree_towerFamily :
    ∃ N : CTM.{u}, (withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M₀, M, hM, ht, hCH, hc, hp, ⟨A, hA, hs⟩, -⟩ := exists_coherent_ground.{u}
  obtain ⟨P, G, hG, hP, hc', hs', hb, hC, hQ, hT⟩ := exists_long_mixed_noSouslin M hc hp hA hs
  exact ⟨_, holds_qset _ hc' hs' hb hC hQ (by simpa using hT), hc',
    (hM.trans (keepsCardinals_of_ccc M P hP hG)).largeTowerFamilyIn ht hCH hc'.2⟩

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no uncountable `Q`-set, no Souslin tree and
a large tower family. -/
theorem realised_hechler_noTree_towerFamily :
    ∃ N : CTM.{u}, (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M₀, M, hM, ht, hCH, hc, hp, ⟨A, hA, hs⟩, S, hS, hco, hST⟩ := exists_coherent_ground.{u}
  obtain ⟨P, G, hG, hP, hc', hp', hs', hb, hC, -, hSN, hT, hMA⟩ :=
    exists_long_mixed_souslin M hc hp hA hs hS hST
  let W := M.extend P hG
  obtain ⟨K, hK, -⟩ := exists_generic W (b3SouslinTreePoset S hSN hT) (ForcingPoset.one_mem_P _)
  have hWN : TreeStep W (W.extend _ hK) := .souslinTree hSN hT hK
  have hcN := hWN.lastStep.continuumEqAleph2In hc'
  have h0 := continuumEqAleph2In_implies_not_chIn hcN
  have hpN := (souslinTree_powerAleph1EqContinuumIn_iff W hSN hT hK).mpr hp'
  have hsN := (souslinTree_splittingNumberEqAleph1In_iff W hSN hT hK).mpr hs'
  have hbN := mt (souslinTree_boundingNumberEqAleph1In_iff W hSN hT hK).mp hb
  have hcov := mt (souslinTree_meagreCoveringEqAleph1In_iff W hSN hT hK).mp hC
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbN
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbN
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP' := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨_, holds_withoutTree (by constructor <;> simp [withoutTree, withTree, *])
    (HechlerSouslin.not_existsBinarySouslinTreeIn W hSN hT hco hMA hK)
    (souslinTree_not_existsQSetIn W hSN hT hK), hcN,
    ((hM.trans (keepsCardinals_of_ccc M P hP hG)).trans
      hWN.keepsCardinals).largeTowerFamilyIn ht hCH hcN.2⟩

assert_standard_axioms realised_hechler_towerFamily
assert_standard_axioms realised_hechler_qset_tree_towerFamily
assert_standard_axioms realised_hechler_qset_noTree_towerFamily
assert_standard_axioms realised_hechler_noTree_towerFamily

end TopologyByExample.Forcing.ConvergenceRows3
