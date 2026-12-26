/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.Splitting
public import TopologyByExample.Forcing.LargeMASplitting.Splitting
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.LargeMASplitting.Model
import TopologyByExample.Forcing.Precaliber.MartinAxiom
import TopologyByExample.Forcing.SmallSplitting.CohenPair
import TopologyByExample.Forcing.SmallSplitting.CohenSplitting
import TopologyByExample.Forcing.SmallSplitting.DiagonalConsequences
import TopologyByExample.Forcing.SmallSplitting.Model
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import all TopologyByExample.Forcing.Examples.LargeMAModel
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Large cardinal characteristics, no uncountable `Q`-set and a small splitting number

Add a Cohen real to the model of Martin's axiom at `ℵ₁` in which `𝔰 = ℵ₂` and `ℵ_ω ≤ 𝔠`. The new
model has two Souslin trees whose product satisfies the countable chain condition. Forcing with one
of them adds no real and keeps the other one, but it destroys all uncountable `Q`-sets.

* `exists_ctm_souslinPair_splitting`: the model with the two trees.
* `exists_holds_all_large_splittingNumberSmall`: the profile in which `𝔱 = ℵ₁`, the numbers `𝔰`,
  `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are greater than `ℵ₁`, `2^ℵ₁ = 𝔠`, and there is a Souslin tree
  but no uncountable `Q`-set, holds in a model in which the splitting number is smaller than the
  continuum and than `ℵ_ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CohenReal CccPrecaliber

/-- Some countable transitive model of ZFC with two Souslin trees whose product satisfies the
countable chain condition satisfies `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁`, `𝔰 ≤ ℵ₂` and `ℵ_ω ≤ 𝔠`. -/
theorem exists_ctm_souslinPair_splitting : ∃ N : CTM.{u},
    SouslinPairIn N.carrier ∧ ¬ TowerNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
        ContinuumGeAlephOmegaIn N.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hB, hF, hH⟩ := lma_exists_bookkeeping_of_gch (M := M₀.carrier) hGCH
  let P := lmaIterPoset M₀.carrier book hB hF (lmaLambda M₀.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P P.one_mem_P
  have hMA : MartinAxiomAleph1In (M₀.extend P hG).carrier :=
    lmaIter_satisfies_MA_aleph1 M₀ hB hF hH hG
  have hω : alephOmegaIn (M₀.extend P hG).carrier = alephOmegaIn M₀.carrier :=
    ccc_alephOmegaIn_eq M₀ P (lmaIter_hasCCC M₀ hB hF _ _) hG
  have hc : ContinuumGeAlephOmegaIn (M₀.extend P hG).carrier :=
    hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension P hG.one_mem lmaLambda_mem)
      (powersetIn_mem omega_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem fun x hx ↦
        isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda (hω ▸ hx))
      (lmaIter_adds_lambda_reals M₀ hB hF hH hG)
  have hS : ManySplitIn (M₀.extend P hG).carrier :=
    LargeMASplitting.manySplitIn M₀ hB hF hH hG
  have hD := diagonalIn_of_not_existsCccComplexIn
    (martinAxiomAleph1In_iff_not_existsCccComplexIn.mp hMA)
  generalize M₀.extend P hG = M at hMA hc hS hD
  -- add one Cohen real
  obtain ⟨H, hH, _⟩ := exists_generic M (realPoset M.carrier) (realPoset M.carrier).one_mem_P
  have hD' := hD.extend M hH
  have hsub : M.carrier ⊆ (M.extend _ hH).carrier := fun _ hx ↦
    subset_genericExtension _ hH.one_mem hx
  refine ⟨M.extend _ hH, CohenTree.souslinPairIn_extend M hH, hD'.not_towerNumberEqAleph1In,
    hD'.not_meagreCoveringEqAleph1In, (hS.extend M hH).splittingNumberLeAleph2In, ?_⟩
  obtain ⟨f, hf, hfi⟩ := hc
  have hp := powersetIn_mem (M := M.carrier) omega_mem
  have hp' := powersetIn_mem (M := (M.extend _ hH).carrier) omega_mem
  change HasInjectionIn _ (alephOmegaIn _) _
  rw [ccc_alephOmegaIn_eq M _ realPoset_hasCCC hH]
  refine hasInjectionIn_trans (hsub alephOmegaIn_mem) (hsub hp) hp' ⟨f, hsub hf, hfi⟩
    (hasInjectionIn_of_subset (hsub hp) fun x hx ↦ ?_)
  obtain ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp hx
  exact (mem_powersetIn omega_mem).mpr ⟨hsub h1, h2⟩

section Tree

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

include hG

/-- Forcing with a Souslin tree preserves `𝔰 ≤ ℵ₂`. -/
theorem SplittingNumberLeAleph2In.souslinTree (h : SplittingNumberLeAleph2In M.carrier) :
    SplittingNumberLeAleph2In (M.extend _ hG).carrier := by
  obtain ⟨F, hF, h1, h2, h3⟩ := h
  refine ⟨F, subset_genericExtension _ hG.one_mem hF, h1, ?_, ?_⟩
  · rw [ccc_aleph2In_eq M _ (b3SouslinTreePoset_hasCCC S hS hT) hG]
    exact (souslinTree_hasInjectionIn_iff M hS hT hG hF aleph2In_mem).mpr h2
  · rwa [souslinTree_powersetIn_omega_eq M hS hT hG]

/-- Forcing with a Souslin tree preserves `𝔠 > ℵ₂`. -/
theorem ContinuumGtAleph2In.souslinTree (h : ContinuumGtAleph2In M.carrier) :
    ContinuumGtAleph2In (M.extend _ hG).carrier := by
  unfold ContinuumGtAleph2In at h ⊢
  rwa [souslinTree_powersetIn_omega_eq M hS hT hG,
    ccc_aleph2In_eq M _ (b3SouslinTreePoset_hasCCC S hS hT) hG,
    souslinTree_hasInjectionIn_iff M hS hT hG (powersetIn_mem omega_mem) aleph2In_mem]

/-- Forcing with one of two Souslin trees whose product satisfies the countable chain condition
removes all uncountable `Q`-sets and keeps the other properties. -/
theorem RemovesQSets.of_pair {T : ZFSet.{u}} (hT' : T ∈ M.carrier)
    (hTT : IsBinarySouslinTreeIn M.carrier T)
    (hc : HasCCC M.carrier
      (b3ProdPoset (b3SouslinTreePoset S hS hT) (b3SouslinTreePoset T hT' hTT))) :
    RemovesQSets M.carrier (M.extend _ hG).carrier where
  ch := souslinTree_chIn_iff M hS hT hG
  power := souslinTree_powerAleph1EqContinuumIn_iff M hS hT hG
  splitting := souslinTree_splittingNumberEqAleph1In_iff M hS hT hG
  tower := souslinTree_towerNumberEqAleph1In M hS hT hG
  bounding := souslinTree_boundingNumberEqAleph1In_iff M hS hT hG
  dominating := souslinTree_dominatingNumberEqAleph1In_iff M hS hT hG
  covering := souslinTree_meagreCoveringEqAleph1In_iff M hS hT hG
  uniformity := souslinTree_meagreUniformityEqAleph1In_iff M hS hT hG
  noQSet := souslinTree_not_existsQSetIn M hS hT hG
  not_borel := fun h h' ↦ h (borelIn_of_souslinTree M hS hT hG h')
  borel := fun hb h ↦ souslinTree_borelIn M hS hT hG h hb
  souslin := ⟨T, subset_genericExtension _ hG.one_mem hT',
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hT' hTT hc hG⟩
  partition := souslinTree_closedPartitionIn M hS hT hG

end Tree

/-- **The profile with large cardinal characteristics, a Souslin tree and no uncountable `Q`-set is
consistent with a small splitting number.** -/
theorem exists_holds_all_large_splittingNumberSmall : ∃ N : CTM.{u},
    (UniverseProfile.withTree false false true true true true false false).Holds N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingNumberSmallIn N.carrier := by
  obtain ⟨M, hW, ht, hcov, hs2, hc⟩ := exists_ctm_souslinPair_splitting.{u}
  have h0 := mt chIn_implies_towerNumberEqAleph1In ht
  have hp := (existsQSetIn_of_not_towerNumberEqAleph1In ht).powerAleph1EqContinuumIn
  have hs := mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht
  have hb := mt boundingNumberEqAleph1In_implies_towerNumberEqAleph1In ht
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hcell : (UniverseProfile.withTree false false true true true true false false).Cell
      M.carrier := by
    constructor <;> simp [UniverseProfile.withTree, *]
  obtain ⟨S, T, hS, hT, hSS, hTT, hccc⟩ := hW
  obtain ⟨N, hN, h2, h3⟩ : ∃ N : CTM.{u}, RemovesQSets M.carrier N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ ContinuumGtAleph2In N.carrier := by
    obtain ⟨G, hG, -⟩ := exists_generic M (b3SouslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
    exact ⟨M.extend _ hG, .of_pair M hS hSS hG hT hTT hccc, hs2.souslinTree M hS hSS hG,
      (continuumGeAlephOmegaIn_implies_continuumGtAleph2In hc).souslinTree M hS hSS hG⟩
  refine ⟨N, (hcell.removesQSets hN (fun _ ↦ rfl) fun hv ↦ ?_).holds hN.souslin hN.noQSet
    (UniverseProfile.tower hN.noQSet) rfl rfl rfl rfl, h2, h2.splittingNumberSmallIn h3⟩
  exact not_closedPartitionIn_of_not_dominatingNumberEqAleph1In fun h ↦ hd (hN.dominating.mp h)

end TopologyByExample.Forcing
