/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.Forcing.CompactnessFails.LabelGround
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoherentTree.Models
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.HechlerSouslin.Trees
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.CompactnessFails.LabelModel
import TopologyByExample.Forcing.LongMixedTower.HechlerRow
import TopologyByExample.Forcing.LongMixedTower.WideMartin
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.LongMixedTower.WideMartin

/-!
# A large tower family with small bounding number and large invariants of category

There are models of `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)` with `2^ℵ₁ = 𝔠 = ℵ₂` which have a large tower
family. We can prescribe whether there is an uncountable `Q`-set and whether there is a Souslin
tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel UniverseProfile TowerFamily HechlerSouslin CoherentTree

/-- The values of the invariants in the final models. -/
private structure Values (N : CTM.{u}) : Prop where
  continuum : ContinuumEqAleph2In N.carrier
  power : PowerAleph1EqContinuumIn N.carrier
  splitting : SplittingNumberEqAleph1In N.carrier
  bounding : BoundingNumberEqAleph1In N.carrier
  covering : ¬ MeagreCoveringEqAleph1In N.carrier
  uniformity : ¬ MeagreUniformityEqAleph1In N.carrier

private theorem Values.cell {N : CTM.{u}} (h : Values N) :
    (withTree false true false true true true false false).Cell N.carrier := by
  obtain ⟨hc, hp, hs, hb, hC, hn⟩ := h
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hC
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withTree, *]

private theorem Values.holds_qset {sh : Bool} {N : CTM.{u}} (h : Values N)
    (hQ : ExistsQSetIn N.carrier) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true false true true true false false sh).Holds N.carrier := by
  have hs := splittingNumberEqAleph1In_implies_towerNumberEqAleph1In h.splitting
  obtain ⟨hc, hp, hs', hb, hC, hn⟩ := h
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hC
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine holds_of_cell ?_ hT (by simp [withQSet, hQ]) hs rfl rfl
  constructor <;> simp [withQSet, withTree, *]

/-- The final model for a Souslin tree of the ground. -/
private theorem LabelGround.exists_souslin {K M₀ M : CTM.{u}} {d : EscapeData.{u}}
    (hd : LabelGround K M₀ M d) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hST : IsBinarySouslinTreeIn M.carrier S) :
    ∃ N : CTM.{u}, KeepsCardinals M₀ N ∧ M.carrier ⊆ N.carrier ∧
      aleph1In N.carrier = aleph1In M.carrier ∧ Values N ∧ ExistsQSetIn N.carrier ∧
      ∃ (hSN : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
        MartinAxiomTraces N.carrier (b3SouslinTreePoset S hSN hT) := by
  have hle := @b3SouslinTreePoset_le_iff M.carrier _ S hS hST
  obtain ⟨P, G, hG, hP, hPT, hc, hp, hs, hb, hC, hn, hQ, hMA⟩ := hd.exists_model
    (b3SouslinTreePoset S hS hST) (b3SouslinTreePoset_hasCCC S hS hST)
    (souslinTree_empty_and_inj hS hST).1 fun s hs s' hs' ↦
      fun ⟨r, hr, h, h'⟩ ↦ ⟨r, hr, hle.mpr ⟨hr, hs, h⟩, hle.mpr ⟨hr, hs', h'⟩⟩
  exact ⟨M.extend P hG, hd.keeps.trans (keepsCardinals_of_ccc M P hP hG),
    subset_genericExtension P hG.one_mem, ccc_aleph1In_eq M P hP hG, ⟨hc, hp, hs, hb, hC, hn⟩, hQ,
    subset_genericExtension P hG.one_mem hS,
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hST hPT hG,
    fun Q hQc hQt hQi 𝒟 h𝒟 h𝒟i h𝒟d ↦ hMA Q hQi (fun π hπ l hπf hπ0 hπs hl ↦
      admissible_of_poset hQc hQt hπ hπf hπ0 hπs hl) 𝒟 h𝒟 h𝒟i h𝒟d⟩

/-- `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, an uncountable `Q`-set, a Souslin tree and
a large tower family. -/
theorem realised_narrow_qset_tree_towerFamily :
    ∃ N : CTM.{u}, (withQSet true false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨K, M₀, hKM, hK, h1, ht, hCH, hc, hp, S, hS, -, hST⟩ := exists_coherent_tower.{u}
  obtain ⟨M, d, hd, hsub, hT⟩ := exists_labelGround hKM hK h1 ht hCH hc hp
  obtain ⟨N, hN, -, -, hv, hQ, hSN, hTN, -⟩ := hd.exists_souslin (hsub hS) (hT S hS hST)
  exact ⟨N, hv.holds_qset hQ (by simpa using ⟨S, hSN, hTN⟩), hv.continuum,
    hN.largeTowerFamilyIn ht hCH hv.continuum.2⟩

/-- `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, an uncountable `Q`-set, no Souslin tree
and a large tower family. -/
theorem realised_narrow_qset_noTree_towerFamily :
    ∃ N : CTM.{u}, (withQSet true false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨K, M₀, hKM, hK, h1, ht, hCH, hc, hp, -⟩ := exists_coherent_tower.{u}
  obtain ⟨M, d, hd, -⟩ := exists_labelGround hKM hK h1 ht hCH hc hp
  obtain ⟨P, G, hG, hP, -, hc', hp', hs, hb, hC, hn, hQ, hMA⟩ := hd.exists_model
    (Frame.pointPoset M.carrier) (Frame.pointPoset_ccc M.carrier) (ZFSet.mem_singleton.mpr rfl)
    fun s hs s' hs' _ ↦ by
      rw [ZFSet.mem_singleton.mp hs, ZFSet.mem_singleton.mp hs']
      have h := (Frame.pointPoset M.carrier).one_mem_P
      exact ⟨_, h, ForcingPoset.le_refl _ _ h, ForcingPoset.le_refl _ _ h⟩
  have hv : Values (M.extend P hG) := ⟨hc', hp', hs, hb, hC, hn⟩
  have hT := ConvergenceRows3.not_existsBinarySouslinTreeIn_of_martin
    fun Q hQc hQt hQi 𝒟 h𝒟 h𝒟i h𝒟d ↦ hMA Q hQi (fun π hπ l hπf hπ0 hπs hl ↦
      ConvergenceRows3.admissible_point (Frame.hasCCC_of_prod hQc) hQt hπ hπf hπ0 hπs hl) 𝒟 h𝒟 h𝒟i
        h𝒟d
  exact ⟨_, hv.holds_qset hQ (by simpa using hT), hc',
    (hd.keeps.trans (keepsCardinals_of_ccc M P hP hG)).largeTowerFamilyIn ht hCH hc'.2⟩

/-- `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable `Q`-set and
a large tower family. -/
theorem realised_narrow_tree_towerFamily :
    ∃ N : CTM.{u}, (withTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨K, M₀, hKM, hK, h1, ht, hCH, hc, hp, S, hS, hST, hpair⟩ := exists_pair_tower.{u}
  obtain ⟨M, d, hd, hsub, hT⟩ := exists_labelGround hKM hK h1 ht hCH hc hp
  obtain ⟨W, hW, hMW, h1W, hv, -, -, hTW, -⟩ := hd.exists_souslin (hsub hS) (hT S hS hST)
  obtain ⟨N, hWN, h⟩ := exists_treeStep_of_pair W hv.cell
    (hpair _ (hsub.trans hMW) (h1W.trans (hd.aleph1.trans h1.symm)) hTW) (by simp) (by simp)
  have hcN := hWN.lastStep.continuumEqAleph2In hv.continuum
  exact ⟨N, h, hcN, (hW.trans hWN.keepsCardinals).largeTowerFamilyIn ht hCH hcN.2⟩

/-- `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no uncountable `Q`-set, no Souslin tree
and a large tower family. -/
theorem realised_narrow_noTree_towerFamily :
    ∃ N : CTM.{u}, (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨K, M₀, hKM, hK, h1, ht, hCH, hc, hp, S, hS, hco, hST⟩ := exists_coherent_tower.{u}
  obtain ⟨M, d, hd, hsub, hT⟩ := exists_labelGround hKM hK h1 ht hCH hc hp
  obtain ⟨W, hW, -, -, ⟨hc', hp', hs, hb, hC, hn⟩, -, hSW, hTW, hMA⟩ :=
    hd.exists_souslin (hsub hS) (hT S hS hST)
  obtain ⟨G, hG, -⟩ := exists_generic W (b3SouslinTreePoset S hSW hTW) (ForcingPoset.one_mem_P _)
  have hWN : TreeStep W (W.extend _ hG) := .souslinTree hSW hTW hG
  have hcN := hWN.lastStep.continuumEqAleph2In hc'
  have h0 := continuumEqAleph2In_implies_not_chIn hcN
  have hpN := (souslinTree_powerAleph1EqContinuumIn_iff W hSW hTW hG).mpr hp'
  have hsN := (souslinTree_splittingNumberEqAleph1In_iff W hSW hTW hG).mpr hs
  have hbN := (souslinTree_boundingNumberEqAleph1In_iff W hSW hTW hG).mpr hb
  have hCN := mt (souslinTree_meagreCoveringEqAleph1In_iff W hSW hTW hG).mp hC
  have hnN := mt (souslinTree_meagreUniformityEqAleph1In_iff W hSW hTW hG).mp hn
  have hdN := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hCN
  have hB := not_borelIn_of_boundingNumberEqAleph1In hbN
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
  exact ⟨_, holds_withoutTree (by constructor <;> simp [withoutTree, withTree, *])
    (HechlerSouslin.not_existsBinarySouslinTreeIn W hSW hTW hco hMA hG)
    (souslinTree_not_existsQSetIn W hSW hTW hG), hcN,
    (hW.trans hWN.keepsCardinals).largeTowerFamilyIn ht hCH hcN.2⟩

assert_standard_axioms realised_narrow_qset_tree_towerFamily
assert_standard_axioms realised_narrow_qset_noTree_towerFamily
assert_standard_axioms realised_narrow_tree_towerFamily
assert_standard_axioms realised_narrow_noTree_towerFamily

end TopologyByExample.Forcing.CompactnessFails
