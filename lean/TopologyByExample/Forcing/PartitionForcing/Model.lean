/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.NoPartition
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.SouslinExtension.Borel
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.Universe.Realised

/-!
# A model in which Cantor space has no partition into `ℵ₁` closed sets

Start with a model of GCH with a Souslin tree which codes a pair, and iterate `ω₂` times with
countable support the forcings which add a point outside a given family of closed sets. In the
result `𝔡 = non(ℳ) = ℵ₁`, the continuum is `ℵ₂`, and point-countable families of `ℵ₁` closed sets
omit points. A further extension by a Souslin tree removes the uncountable `Q`-sets, and it adds
no partition of Cantor space into `ℵ₁` closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing

/-- A model with a pair of Souslin trees in which point-countable families of closed sets omit
points, with `𝔡 = non(ℳ) = ℵ₁` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem PartitionForcing.exists_ctm_avoiding :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ Avoiding N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (iter M hb) (iter M hb).one_mem_P
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := proper_preserves_aleph1 M _ (iter_proper M hb) hG
  have hs := slalom_iteration (spec_finitelyDecisive M hb) _ (ZFSet.mem_insert _ _) G hG
  have ha := iter_avoiding hb hCH hbf hbs hG
  obtain ⟨h3, h0, -⟩ := csIter_cardinal_upper_bounds _ (iter_cc M hb hCH) (fun _ _ _ ↦ rfl)
    (iter_proper M hb) hGCH hG
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem ha.not_ch
  exact ⟨M.extend _ hG, hN _ hsub h1 (souslin_iteration (spec_finitelyDecisive M hb) hW hWT _ _ G
      hG), ha, ⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) h3 h2, hs.dominatingNumberEqAleph1In hsub hCH h1,
    hs.meagreUniformityEqAleph1In hsub hCH h1⟩

/-- A model with two Souslin trees whose product is ccc, in which point-countable families omit
points, has an extension without uncountable `Q`-sets and without a partition of Cantor space
into `ℵ₁` closed sets, with the other properties unchanged. -/
theorem SouslinPairIn.exists_extension_noPartition (M : CTM.{u}) (h : SouslinPairIn M.carrier)
    (ha : Avoiding M.carrier) :
    ∃ N : CTM.{u}, RemovesQSets M.carrier N.carrier ∧ ¬ClosedPartitionIn N.carrier := by
  obtain ⟨S, T, hS, hT, hSS, hTT, hc⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic M (b3SouslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
  exact ⟨M.extend _ hG, {
    ch := souslinTree_chIn_iff M hS hSS hG
    power := souslinTree_powerAleph1EqContinuumIn_iff M hS hSS hG
    splitting := souslinTree_splittingNumberEqAleph1In_iff M hS hSS hG
    tower := souslinTree_towerNumberEqAleph1In M hS hSS hG
    bounding := souslinTree_boundingNumberEqAleph1In_iff M hS hSS hG
    dominating := souslinTree_dominatingNumberEqAleph1In_iff M hS hSS hG
    covering := souslinTree_meagreCoveringEqAleph1In_iff M hS hSS hG
    uniformity := souslinTree_meagreUniformityEqAleph1In_iff M hS hSS hG
    noQSet := souslinTree_not_existsQSetIn M hS hSS hG
    not_borel := fun h h' ↦ h (borelIn_of_souslinTree M hS hSS hG h')
    borel := fun hb h ↦ souslinTree_borelIn M hS hSS hG h hb
    souslin := ⟨T, subset_genericExtension _ hG.one_mem hT,
      b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hT hTT hc hG⟩
    partition := souslinTree_closedPartitionIn M hS hSS hG }, ha.not_closedPartitionIn M hS hSS hG⟩

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` with `2^ℵ₁ = 𝔠 > ℵ₁`, and Cantor space is not a union of
`ℵ₁` disjoint nonempty closed sets. -/
theorem realised_noPartition :
    (withTree false true false false false false false false).Realised.{u} := by
  obtain ⟨M, hT, ha, hc, hp, hd, hn⟩ := exists_ctm_avoiding.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  obtain ⟨N, hN, hP⟩ := hT.exists_extension_noPartition M ha
  have hsN := hN.splitting.mpr hs
  have hbN := hN.bounding.mpr hb
  have hdN := hN.dominating.mpr hd
  have hcN := hN.covering.mpr hcov
  have hnN := hN.uniformity.mpr hn
  have h0N := mt hN.ch.mp h0
  have hpN := hN.power.mpr hp
  have hBN := hN.not_borel hB
  refine ⟨N, Cell.holds ?_ hN.souslin hN.noQSet (tower hN.noQSet) rfl rfl rfl rfl⟩
  constructor <;> simp [withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
