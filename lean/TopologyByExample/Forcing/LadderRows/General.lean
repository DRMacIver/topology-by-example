/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.LadderRows.Hits
import TopologyByExample.Forcing.LadderRows.Collapse
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.LadderRows.Stationary
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate

/-!
# Models with ladder uniformisation

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, fix a ladder system on a stationary
set of indices disjoint from another stationary set. The countable support iteration of length
`ω₂` mixes uniformisation with one or two posets satisfying the isomorphism condition. These
posets preserve Souslin trees and systems with hits of some common width. The first adds
reals. One can either retain a Souslin tree
of the ground model or destroy all Souslin trees at cofinally many stages. Finally an optional
collapse of `2^ℵ₁` adds no sequences of length `ω₁`, so uniformisation persists along with
the ground model countably compact dense system.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel ProperIteration ProperPreservation RowHitting UniverseProfile
  PartitionForcing.Different SubOstaszewski

variable {M : CTM.{u}} {E L T : ZFSet.{u}} {A B : CSIterSpec M (aleph2In M.carrier)}
  {tree : Bool}

/-- The choice of the remaining odd stages decides Souslin's hypothesis. -/
theorem System.mixedTwo_tree (S : System M.carrier E L) (hM : DiamondIn M.carrier)
    (hA : Supplies A PreservesSouslin) (hB : Supplies B PreservesSouslin)
    (hTM : T ∈ M.carrier) (hT : IsStationaryIn M.carrier T) (hd : ∀ δ ∈ T, δ ∉ E)
    (hAll : CHStages (S.mixedTwo tree A B)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (S.mixedTwo tree A B) (ZFSet.mem_insert _ _)) G) :
    tree ↔ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  cases tree
  · refine iff_of_false Bool.false_ne_true (hAll.not_existsBinarySouslinTreeIn hG ?_)
    intro α hα
    obtain ⟨β, hβ, hαβ, h⟩ := (supplies_treePoset_destroys A.κ_mem A.κ_ord).cofinally_not_limitSucc
      (A := S.spec A.κ_mem A.κ_ord) (C := limitMix A B) α hα
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ h hβ _ hK
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  · obtain ⟨W, hW, hWS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM
    refine iff_of_true rfl ⟨W, subset_genericExtension _ hG.one_mem hW,
      souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦ ?_) hW hWS _
        (ZFSet.mem_insert _ _) G hG⟩
    have hS := S.supplies_preservesSouslin A.κ_mem A.κ_ord hd
    exact PartitionPromise.alternate_stage
      (Φ := fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier →
        IsStationaryIn N.carrier T → PreservesSouslin N Q)
      ((supplies_limitMix hA hB).mono fun _ _ h _ _ ↦ h) (supplies_limitSuccMix hS hS) hγ hK
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hγ) hK)
      (hT.extend hTM (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hγ)) hK)
      H hH W (subset_genericExtension _ hK.one_mem hW)

/-- **Ladder uniformisation over a given ground model.** The choice of companions may
depend on parameters constructed in the model using the continuum hypothesis. -/
theorem exists_ladder_two_of_ground {s b d c n P Q : Bool} {w : ℕ∞} (tree : Bool)
    (hM : IsGround M.carrier true)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hAr : Supplies A AddsReal)
    (hAs : Supplies A PreservesSouslin) (hBs : Supplies B PreservesSouslin)
    (hw : 1 ≤ w) (hAk : Supplies A (KeepsHit w)) (hBk : Supplies B (KeepsHit w))
    (h : ∀ (E L : ZFSet.{u}) (S : System M.carrier E L),
      CHStages (S.mixedTwo tree A B) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo tree A B) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n P Q) (power : Bool) :
    ∃ (E L : ZFSet.{u}) (S : System M.carrier E L) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo tree A B) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}), CHStages (S.mixedTwo tree A B) ∧ LastStep (M.extend _ hG) N ∧
      (withoutQSet power tree s b d c n P Q).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨E, L, l, T, S, hL, hl, hE, hTM, hT, hd⟩ := exists_ground hM.diamond
  have hAll := S.mixedTwo_tame tree hM.ch hA hB hTM hT hd
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (S.mixedTwo tree A B)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hG hAr.cofinally_limit
  have ht := S.mixedTwo_tree hM.diamond hAs hBs hTM hT hd hAll hG
  obtain ⟨N, hN, hWN, hh⟩ := (h E L S hAll G hG).exists_withoutQSet hc
    (hAll.not_powerAleph1EqContinuumIn hG (hM.large rfl)) ht power
  have := (M.extend _ hG).model
  exact ⟨E, L, S, G, hG, N, hAll, hN, hh, hN.continuumEqAleph2In hc,
    hWN.ladderUniformisationIn (ladderUniformisationIn_last hAll
      (S.supplies_uniformisesStep _ _).cofinally_limitSucc S.index_mem hl hE hL hG),
    (hWN.existsHitSystemIn hw (existsHitSystemIn_iteration hw hM.diamond hAll.proper
      (S.mixedTwo_keepsHit hAk hBk hTM hT hd hAll) hG)).existsCompactDenseSystemIn hw⟩

/-- **Ladder uniformisation with two companion forcings.** The invariant calculation works
uniformly for the two choices of Souslin's hypothesis and the two sizes of `2^ℵ₁`. -/
theorem exists_ladder_two {s b d c n P Q : Bool} {w : ℕ∞} (tree : Bool)
    (A B : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hAr : ∀ M, Supplies (A M) AddsReal)
    (hAs : ∀ M, Supplies (A M) PreservesSouslin) (hBs : ∀ M, Supplies (B M) PreservesSouslin)
    (hw : 1 ≤ w) (hAk : ∀ M, Supplies (A M) (KeepsHit w)) (hBk : ∀ M, Supplies (B M) (KeepsHit w))
    (h : ∀ (M : CTM.{u}) (E L : ZFSet.{u}) (S : System M.carrier E L), CHIn M.carrier →
      CHStages (S.mixedTwo tree (A M) (B M)) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo tree (A M) (B M)) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n P Q) (power : Bool) :
    ∃ (M : CTM.{u}) (E L : ZFSet.{u}) (S : System M.carrier E L) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo tree (A M) (B M)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}), CHIn M.carrier ∧ CHStages (S.mixedTwo tree (A M) (B M)) ∧
      LastStep (M.extend _ hG) N ∧
      (withoutQSet power tree s b d c n P Q).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨E, L, S, G, hG, N, h⟩ := exists_ladder_two_of_ground tree hM (hA M) (hB M)
    (hAr M) (hAs M) (hBs M) hw (hAk M) (hBk M) (fun E L S ↦ h M E L S hM.ch) power
  exact ⟨M, E, L, S, G, hG, N, hM.ch, h⟩

/-- **Ladder uniformisation with one companion forcing** at every even stage. -/
theorem exists_ladder {s b d c n B P : Bool} {w : ℕ∞} (tree : Bool)
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (hAs : ∀ M, Supplies (A M) PreservesSouslin)
    (hw : 1 ≤ w) (hAk : ∀ M, Supplies (A M) (KeepsHit w))
    (h : ∀ (M : CTM.{u}) (E L : ZFSet.{u}) (S : System M.carrier E L), CHIn M.carrier →
      CHStages (S.mixedTwo tree (A M) (A M)) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo tree (A M) (A M)) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ (M : CTM.{u}) (E L : ZFSet.{u}) (S : System M.carrier E L) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo tree (A M) (A M)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}), CHIn M.carrier ∧ CHStages (S.mixedTwo tree (A M) (A M)) ∧
      LastStep (M.extend _ hG) N ∧
      (withoutQSet power tree s b d c n B P).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      LadderUniformisationIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier :=
  exists_ladder_two tree A A hA hA hAr hAs hAs hw hAk hAk h power

end TopologyByExample.Forcing.LadderPoset
