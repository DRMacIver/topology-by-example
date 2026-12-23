/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.StationMarker
public import TopologyByExample.Forcing.CaptureWideModels.Endpoints
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.CreatureTower.Covering

/-!
# Cardinal-characteristic endpoint for `6 Q S`

Mirroring `CaptureWideModels.Endpoints.realised_qset_noTree_of_directSystem`,
we replace `not_splitting_omega2` with `SplittingNumberEqAleph1In` (obtained
from `StationMarker.splittingNumberEqAleph1In_of_signBalanced_family`) to
assemble all 13 properties of the cell `6 Q S`:
`(UniverseProfile.withQSet true true true false true false false true).Realised.{u}`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel CaptureTheta CaptureWideModels CaptureBranch

/-- Complete `6 Q S` cell assembly from a `DirectSystem` over `ω₂` given
`SplittingNumberEqAleph1In` directly. -/
theorem realised_small_qset_noTree_of_splitting
    {M : CTM.{u}} {δ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (S : DirectSystem M δ)
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hdom : ∀ γ (hγ : γ ∈ δ),
      ∃ g ∈ omegaFunsIn (M.extend S.poset hG).carrier,
        ∀ x ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
          EventuallyLe x g)
    (hs : SplittingNumberEqAleph1In (M.extend S.poset hG).carrier)
    (hBorel : ¬ BorelIn (M.extend S.poset hG).carrier)
    (hQ : ExistsQSetIn (M.extend S.poset hG).carrier)
    (hcov : MeagreCoveringEqAleph1In (M.extend S.poset hG).carrier)
    (hnoTree : ∀ X ∈ (M.extend S.poset hG).carrier,
      X ⊆ CaptureBranch.slots (aleph1In (M.extend S.poset hG).carrier) →
      ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
        V ⊆ (M.extend S.poset hG).carrier ∧
        aleph1In (M.extend S.poset hG).carrier = aleph1In V ∧
        X ∈ V ∧ TreeKilled V (M.extend S.poset hG).carrier X) :
    (UniverseProfile.withQSet true true true false true false false true).Realised.{u} := by
  have hb := not_bounding_omega2 S hδ hccc hG hdom
  have hc := mt chIn_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hT := no_tree_wide hnoTree
  have hpow := hQ.powerAleph1EqContinuumIn
  have ht := CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov
  refine UniverseProfile.realised_withQSet (M.extend S.poset hG) ?_ (by simp [hT]) hQ ht
  constructor <;> simp [UniverseProfile.withQSet, UniverseProfile.withTree,
    hb, hc, hd, hn, hP, hs, hBorel, hcov, hpow]

/-- Complete `6 Q S` cell assembly from a `DirectSystem` over `ω₂`:
replaces `not_splitting_omega2` in `CaptureWideModels.Endpoints` with
`StationMarker.splittingNumberEqAleph1In_of_signBalanced_family`, yielding
`(UniverseProfile.withQSet true true true false true false false true).Realised.{u}`. -/
theorem realised_small_qset_noTree_of_directSystem
    {M : CTM.{u}} {δ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (S : DirectSystem M δ)
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hdom : ∀ γ (hγ : γ ∈ δ),
      ∃ g ∈ omegaFunsIn (M.extend S.poset hG).carrier,
        ∀ x ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
          EventuallyLe x g)
    {𝒮 : ZFSet.{u}} (h𝒮_mem : 𝒮 ∈ (M.extend S.poset hG).carrier)
    (h𝒮_inf : ∀ A ∈ 𝒮, IsInfiniteSubOmega A)
    (h𝒮_inj : HasInjectionIn (M.extend S.poset hG).carrier 𝒮
      (aleph1In (M.extend S.poset hG).carrier))
    (hcover : ∀ A ∈ powersetIn (M.extend S.poset hG).carrier ZFSet.omega,
      IsInfiniteSubOmega A → ∃ Z : ℕ → Bool, SignBalanced Z ∧ zfSetOfBool.{u} Z ∈ 𝒮)
    (hBorel : ¬ BorelIn (M.extend S.poset hG).carrier)
    (hQ : ExistsQSetIn (M.extend S.poset hG).carrier)
    (hcov : MeagreCoveringEqAleph1In (M.extend S.poset hG).carrier)
    (hnoTree : ∀ X ∈ (M.extend S.poset hG).carrier,
      X ⊆ CaptureBranch.slots (aleph1In (M.extend S.poset hG).carrier) →
      ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
        V ⊆ (M.extend S.poset hG).carrier ∧
        aleph1In (M.extend S.poset hG).carrier = aleph1In V ∧
        X ∈ V ∧ TreeKilled V (M.extend S.poset hG).carrier X) :
    (UniverseProfile.withQSet true true true false true false false true).Realised.{u} :=
  realised_small_qset_noTree_of_splitting S hδ hccc hG hdom
    (splittingNumberEqAleph1In_of_signBalanced_family h𝒮_mem h𝒮_inf h𝒮_inj hcover)
    hBorel hQ hcov hnoTree

end TopologyByExample.Forcing.CaptureSmallTransfer
