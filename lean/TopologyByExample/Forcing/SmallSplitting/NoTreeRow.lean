/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.Splitting
public import TopologyByExample.Forcing.LargeMASplitting.Splitting
public import TopologyByExample.Forcing.SouslinExtension.Profile
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.CoherentTree.Poset
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SmallSplitting.CohenSplitting
import TopologyByExample.Forcing.SmallSplitting.Model
import TopologyByExample.Forcing.SmallSplitting.PairRow
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.SmallSplitting.CohenTwist
import TopologyByExample.Forcing.SmallSplitting.IterationMartin
import TopologyByExample.Forcing.SmallSplitting.MartinCardinals
import all TopologyByExample.Forcing.Examples.LargeMAModel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Large cardinal characteristics, no Souslin tree and a small splitting number

Let `S` be a coherent Souslin tree in a constructible model. A finite support iteration of length
`ℵ_{ω+1}`, in which all iterands have a ccc product with `S`, gives Martin's axiom at `ℵ₁` for the
posets whose product with `S` is ccc. The name for the Cohen poset is used at arbitrarily late
stages, so that `𝔰 ≤ ℵ₂` and `ℵ_ω ≤ 𝔠`. Forcing with `S` then adds no real, and destroys all Souslin
trees and all uncountable `Q`-sets.

* `exists_ctm_martinAxiomFor_splitting`: the model with the coherent Souslin tree.
* `exists_holds_all_large_noTree_splittingNumberSmall`: the profile in which `𝔱 = ℵ₁`, the numbers
  `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are greater than `ℵ₁`, `2^ℵ₁ = 𝔠`, and there are no Souslin
  tree and no uncountable `Q`-set, holds in a model in which the splitting number is smaller than
  the continuum and than `ℵ_ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree CoherentTree.IterationData

/-- **Martin's axiom for a coherent Souslin tree with a large continuum.** There is a model with a
coherent Souslin tree in which `𝔰 ≤ ℵ₂`, `ℵ_ω ≤ 𝔠`, and Martin's axiom at `ℵ₁` holds for the posets
whose product with the tree is ccc. -/
theorem exists_ctm_martinAxiomFor_splitting :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      Coherent S ∧ MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT) ∧
        SplittingNumberLeAleph2In N.carrier ∧ ContinuumGeAlephOmegaIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  let T := b3SouslinTreePoset S hS hT
  have hTc : HasCCC M.carrier T := b3SouslinTreePoset_hasCCC S hS hT
  obtain ⟨θ, Λ, f, g, hC⟩ := exists_isCode T (souslinTree_empty_and_inj hS hT).2
  obtain ⟨b, hb, hbf, hgood, hhit⟩ :=
    exists_lma_restricted_book hGCH (definable3_lmaTwistGood hC.mem')
  have hI := lawful_lmaData hb hbf
  have hst : (lmaData hb hbf).StagesProdCCC T := stagesProdCCC_of_twistGood hC hgood
  have hκ := ZFSet.mem_insert (lmaLambda M.carrier) (lmaLambda M.carrier)
  let P := lmaIterPoset M.carrier b hb hbf (lmaLambda M.carrier) hκ
  have hccc : HasCCC M.carrier P := lmaIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hTN : IsBinarySouslinTreeIn (M.extend P hG).carrier S :=
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M P hS hT
      (prod_hasCCC hI hTc hst _ hκ) hG
  have hMA : MartinAxiomFor (M.extend P hG).carrier (b3SouslinTreePoset S (hs hS) hTN) :=
    martinAxiomFor_extension hI hC hTc hst hhit hG
  obtain ⟨dec, F, hc⟩ := exists_isCohenName M hb hbf
  have hH (α₀) (h : α₀ ∈ lmaLambda M.carrier) :
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply b α = F :=
    hhit F hc.mem α₀ h fun α hα _ ↦ twistGood_of_isCohenName hc hTc hC hst hα
  have hω : alephOmegaIn (M.extend P hG).carrier = alephOmegaIn M.carrier :=
    ccc_alephOmegaIn_eq M P hccc hG
  exact ⟨M.extend P hG, S, hs hS, hTN, coherent_of_merging hS hT hm, hMA,
    (hc.manySplitIn hH hG).splittingNumberLeAleph2In,
    hasInjectionIn_trans alephOmegaIn_mem (hs lmaLambda_mem) (powersetIn_mem omega_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem fun x hx ↦
        isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda (hω ▸ hx))
      (hc.lambda_reals hH hG)⟩

/-- **The profile with large cardinal characteristics, no Souslin tree and no uncountable `Q`-set is
consistent with a small splitting number.** -/
theorem exists_holds_all_large_noTree_splittingNumberSmall : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false false true true true true false false).Holds N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingNumberSmallIn N.carrier := by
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
  have hcell : (UniverseProfile.withoutTree false false true true true true false false).Cell
      (M.extend _ hG).carrier := by
    constructor <;> simp [UniverseProfile.withoutTree, UniverseProfile.withTree, *]
  exact ⟨M.extend _ hG, UniverseProfile.holds_of_cell hcell
    (by simp [UniverseProfile.withoutTree, hT'])
    (by simp [UniverseProfile.withoutTree, UniverseProfile.withTree, hQ])
    (UniverseProfile.tower hQ) rfl rfl, h2, h2.splittingNumberSmallIn h3⟩

end TopologyByExample.Forcing
