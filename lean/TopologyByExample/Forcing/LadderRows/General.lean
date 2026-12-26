/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Last
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.LadderRows.Collapse
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints

/-!
# Models with ladder uniformisation and without Souslin trees

Let `A` be an iterand which adds reals and satisfies the isomorphism condition. Over a model of the
diamond principle with `2^ℵ₁ > ℵ₂` we fix a ladder system with a stationary set of indices disjoint
from another stationary set. The countable support iteration of length `ω₂` which uses `A`, the
poset uniformising the ladder system and the poset destroying Souslin trees gives a model of
`𝔠 = ℵ₂ < 2^ℵ₁` without Souslin trees in which ladder uniformisation holds. The collapse of `2^ℵ₁`
gives a model with `2^ℵ₁ = 𝔠` and the same invariants.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel ProperIteration ProperPreservation RowHitting UniverseProfile

variable {M : CTM.{u}} {E L : ZFSet.{u}} {A : CSIterSpec M (aleph2In M.carrier)}

/-- What the three iterands supply holds at every stage of the mixed iteration. -/
theorem System.mixed_stage (S : System M.carrier E L)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ)
    (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (S.mixed A) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (S.mixed A) hγ).eval hK) :=
  PartitionPromise.alternate_stage
    (supplies_limitMix hA ((S.supplies_totallyProper _ _).mono h))
    ((supplies_treePoset_totallyProper _ _).mono h) hγ hK

/-- **Ladder uniformisation in models without Souslin trees.** Mix the iterands `A M` with the
posets uniformising a ladder system and destroying Souslin trees. The invariants of the last models
over models of CH give a model with the corresponding profile, in which ladder uniformisation
holds. -/
theorem exists_noTree {s b d c n B P : Bool}
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (h : ∀ (M : CTM.{u}) (E L : ZFSet.{u}) (S : System M.carrier E L), CHIn M.carrier →
      CHStages (S.mixed (A M)) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixed (A M)) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ (M : CTM.{u}) (E L : ZFSet.{u}) (S : System M.carrier E L) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixed (A M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      CHIn M.carrier ∧ CHStages (S.mixed (A M)) ∧ LastStep (M.extend _ hG) N ∧
      (withoutTree power s b d c n B P).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      LadderUniformisationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨E, L, l, T, S, hL, hl, hE, hTM, hT, hd⟩ := exists_ground hM.diamond
  have hAll := S.mixed_tame hM.ch (hA M) hTM hT hd
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (S.mixed (A M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hG (hAr M).cofinally_limit
  have hS := hAll.not_existsBinarySouslinTreeIn hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := (supplies_treePoset_destroys (A M).κ_mem
      (A M).κ_ord).cofinally_right (A := limitMix (A M) (S.spec (A M).κ_mem (A M).κ_ord)) α hα
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ h hβ _ hK
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  obtain ⟨N, hN, hh⟩ := exists_withoutTree_of_power power _
    ((h M E L S hM.ch hAll G hG).cell_withoutTree true hc
      (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hG (hM.large rfl)))) hS hc
  have := (M.extend _ hG).model
  exact ⟨M, E, L, S, G, hG, N, hM.ch, hAll, hN, hh, hN.continuumEqAleph2In hc,
    (hN.noNewAleph1Sequences hS).ladderUniformisationIn (ladderUniformisationIn_last hAll
      (S.supplies_uniformisesStep _ _).cofinally_nonlimit S.index_mem hl hE hL hG)⟩

end TopologyByExample.Forcing.LadderPoset
