/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HittingRows.Models
public import TopologyByExample.Forcing.HitSystems.Rows
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.OstaszewskiFull.TreeRows
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.HittingRows.Iteration
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.HitSystems.StemKeeps

/-!
# The Hechler model has a countably compact dense system

Hechler forcing keeps the systems of neighbourhoods on `ω₁` which are hit by single points. So the
countable support iteration of Hechler forcing over a model of the diamond principle, alone or
alternating with the poset destroying Souslin trees, has a countably compact dense system of
neighbourhoods. We state this together with the profiles of these models, with `𝔠 = ℵ₂` and with
small `ω`-hitting subfamilies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile SubOstaszewski
open PartitionForcing PartitionForcing.Different

/-- The Hechler iterands keep systems which are hit by single points. -/
theorem SubOstaszewski.supplies_hechler_keepsHit {M : CTM.{u}} {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (hechlerSpec M hκ ho) (KeepsHit 1) :=
  (hechlerBounded M _ _).supplies hκ ho fun N hN T hT hd hf H hH ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_hechler (pairCode_mem M) (isInjection_pairCode M) hN
    exact isHitIn_hechler he hc (hasCCC_hechler _ _ hN) hT hd hf hH

/-- **The Hechler model with a Souslin tree and a countably compact dense system.** The model has
`𝔰 = ℵ₁` and larger `𝔟`, `cov(ℳ)`, `non(ℳ)`, a Souslin tree and no uncountable `Q`-sets. It has
`𝔠 = ℵ₂`, small `ω`-hitting subfamilies and a countably compact dense system of neighbourhoods on
`ω₁`, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_hechler_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      SmallHittingIn N.carrier := by
  obtain ⟨M, G, hG, N, hCH, hN, h, hc, hd⟩ := exists_tree_hitSystem
    (fun M ↦ hechlerSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_hechler_isPicIn M _ _) (fun M ↦ supplies_hechler_addsReal M _ _)
    (fun _ ↦ supplies_hechler_preservesSouslin _ _) (fun _ ↦ supplies_hechler_keepsHit _ _)
    (fun M hCH hAll G hG ↦ by
      have hcov := hAll.not_meagreCovering hCH hG (supplies_hechler_addsCohen M _ _).cofinally
      have hb := hAll.not_bounding hCH hG (supplies_hechler_addsDominating M _ _).cofinally
      exact .of_large (iff_of_true rfl (csIter_splittingNumberEqAleph1In hCH hAll.proper
          isLimitOrdinal_aleph2In.2.2 (supplies_hechler_rowPreservingFor _ _).stage
          (ZFSet.mem_insert _ _) hG))
        (iff_of_true rfl hb) (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
        (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)) power
  have hAll : AllPic (hechlerSpec M aleph2In_mem isOrdinal_aleph2In) :=
    (supplies_hechler_isPicIn M _ _).stage
  exact ⟨N, h, hc, hd, (hN.smallHittingIn_iff (hAll.continuumEqAleph2In hCH hG
    (supplies_hechler_addsReal M _ _).cofinally)).mpr
      (hAll.smallHittingIn hCH (supplies_hechler_rowPreservingFor _ _).stage hG)⟩

/-- **The Hechler model without Souslin trees and with a countably compact dense system.** The
model has `𝔰 = ℵ₁` and larger `𝔟`, `cov(ℳ)`, `non(ℳ)`, no Souslin trees and no uncountable
`Q`-sets. It has `𝔠 = ℵ₂`, small `ω`-hitting subfamilies and a countably compact dense system of
neighbourhoods on `ω₁`, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_hechler_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      SmallHittingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_hechler_souslinFree.{u} power
  have hA := supplies_hechler_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA
    (supplies_hechler_addsReal M _ _) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_rfl
    (existsHitSystemIn_souslinFree le_rfl hM.diamond hA (supplies_hechler_keepsHit _ _)
      hG)).existsCompactDenseSystemIn le_rfl, (hN.smallHittingIn_iff hc).mpr
    (souslinFree_smallHittingIn hM.ch hA (supplies_hechler_rowPreservingFor _ _) hG)⟩

end TopologyByExample.Forcing
