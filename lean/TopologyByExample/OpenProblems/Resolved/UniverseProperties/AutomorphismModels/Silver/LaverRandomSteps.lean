/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Borel
public import TopologyByExample.Forcing.SilverModels.Models
public import TopologyByExample.Forcing.TrivialGluing.RandomSpec
public import TopologyByExample.Forcing.TrivialMiller.Systems
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperModels.TreeIterand
import TopologyByExample.Forcing.SuppliedRates.Large
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.LaverPoints
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.RandomPoint
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.SplittingPoints
import all TopologyByExample.Forcing.TrivialMiller.Systems

/-!
# Iterations with Laver forcing and random forcing

We consider countable support iterations of length `ω₂` whose iterands have two one-step
properties: they keep the points of the ground model random over submodels, and they keep each
point of the model at their stage off narrow lists of strings. By the first property the splitting
number of the last model is `ℵ₁`. By the second property, Borel's conjecture holds in the last
model if Laver forcing occurs at arbitrarily late stages. Random forcing for one real, Laver
forcing, Silver forcing and the poset destroying Souslin trees have both properties.

* `splittingNumber_of_steps`: the splitting number.
* `borelIn_of_steps`: Borel's conjecture.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomPoint

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess RandomGuess.IsGround
open ProperIteration TrivialGluing MeasuredModel TrivialMiller Silver TreePoset ProperPreservation
open RowHitting (TotallyProper)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-! ### The points of the ground model -/

/-- The one-step property for the points of the ground model `V`, for all parameters which give
the set `p`, in models with the same `ω₁`. -/
@[expose] def GroundSteps (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ)
    (O J p : ZFSet.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  V ⊆ N.carrier → aleph1In N.carrier = aleph1In V → ∀ T ∈ pointSystems V U, ∀ z,
    Suits V U O J p N.carrier z → OneStep N T Q z

/-- The property without a parameter implies the property with a parameter. -/
theorem groundSteps_of_pointSteps {p : ZFSet.{u}} {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TrivialMiller.PointSteps V U O J N Q) : GroundSteps V U O J p N Q :=
  fun hVN _ T hT z hz ↦ h hVN T hT z fun θ K hm hzK ↦
    let ⟨⟨h1, h2, h3, _⟩, h4⟩ := hz θ K hm hzK
    ⟨⟨h1, h2, h3, (ArithModel.mk hm h3).nat 0⟩, h4⟩

/-- There is a parameter in the ground model such that Laver forcing has the one-step property for
the points of the ground model. -/
theorem exists_groundSteps_laver (h : RandomGuess.IsGround V ι r U) (O J : ZFSet.{u}) : ∃ p ∈ V,
    ∀ N : CTM.{u}, GroundSteps V U O J p N (laverPoset N.carrier) := by
  obtain ⟨p, hp, hs⟩ := exists_oneStep_laver V
  refine ⟨p, hp, fun N hVN h1 T hT z hz ↦ ?_⟩
  obtain ⟨δ, hδ, rfl⟩ := hT
  have hU : row (U δ) 0 ∈ reals V := row_mem arithClosed_reals (h.real δ hδ).1 0
  have hy : {i | ptY (U δ) i = true} = row (U δ) 0 := by
    ext i
    simp [ptY, pt]
  intro θ K D r g c n
  exact hs N hVN h1 (ptY (U δ)) δ z (hy ▸ hVN hU) fun θ K hm hzK ↦ (hz θ K hm hzK).1.2.2.2

/-- **The splitting number.** -/
theorem splittingNumber_of_steps {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
    {p : ZFSet.{u}} (h : RandomGuess.IsGround M.carrier ι r U) (hO : O ∈ M.carrier)
    (hJ : J ∈ M.carrier) (hp : p ∈ M.carrier)
    (hm : ∀ T ∈ pointSystems M.carrier U, T.Merges O J) (hprop : CSIterAllProper M S)
    (hstep : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      GroundSteps M.carrier U O J p (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨z₀, hz₀, C, hC, hz⟩ := exists_suits (p₀ := p) h hO hJ hp
  obtain ⟨F, g, z₁, hF⟩ := exists_family h hO hJ hm
  refine splittingNumber_of_points h (subset_genericExtension _ hG.one_mem)
    (supplied_iterate hF hprop hz₀ hC (fun γ hγ K hK _ T hT ↦ ?_) (ZFSet.mem_insert _ _) hG)
    (ProperIteration.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG).symm
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  intro θ N D r g c n
  exact hstep γ hγ K hK hsub (ProperIteration.iter_aleph1 hprop _ hK) T hT _ (hz _ hsub)

/-! ### All points -/

/-- The parameter for the one-step property for all points. -/
@[expose] noncomputable def lineParam : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair codedIndices primSet) PointKept.inclusions

/-- The one-step property for all points and all sequences of lengths. -/
@[expose] def StageSteps (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ l ∈ N.carrier, IsRegularCardinalIn N.carrier l → aleph1In N.carrier ∈ l →
    ∀ (k : ℕ → ℕ) (y : ℕ → Bool), {i | y i = true} ∈ reals N.carrier →
      OneStepR N (PointKept.pointSystem y) (PointKept.rates k) Q
        (ZFSet.pair lineParam (heredCardLtIn N.carrier l))

/-- Proper posets with the Laver property have the one-step property for all points. -/
theorem stageSteps_of_hasLaverProperty {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : HasLaverProperty Q) (hQ : IsProperIn N.carrier Q) : StageSteps N Q :=
  fun _ hl hr h1 _ _ hy ↦ oneStepR_point_pair h hQ hy hl hr h1

/-- Random forcing for one real has the one-step property for all points. -/
theorem stageSteps_random (N : CTM.{u}) : StageSteps N (randomTrees N.carrier) := by
  intro l hl hr h1 k y hy θ K Y D r g c n
  refine oneStepR_randomTrees hy fun θ K hm hz ↦ ?_
  have hp {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ K) :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  have h2 := hp (hp hz).1
  exact ⟨h2.2, hp h2.1⟩

/-- **Borel's conjecture.** -/
theorem borelIn_of_steps {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
    (hCH : CHIn M.carrier) (hS : AllPic S)
    (hlav : Cofinally S fun N Q ↦ Q = laverPoset N.carrier)
    (hstep : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      StageSteps (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier := by
  have h0 := empty_mem M.carrier
  obtain ⟨l, hl, -, h1, -, hlarge⟩ := SuppliedRates.exists_large_power S h0 h0
  have hz : lineParam.{u} ∈ M.carrier :=
    pair_mem (pair_mem codedIndices_mem primSet_mem) PointKept.inclusions_mem
  refine borelIn_of_laverStages hS (fun α hα ↦ ?_) hCH hz hl (fun γ hγ _ K hK ↦ ?_) hG
  · obtain ⟨β, hβ, hαβ, h⟩ := hlav α hα
    exact ⟨β, hβ, hαβ, fun K hK ↦ h hβ K hK⟩
  · have hr := (hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hK).1
    have h1' : aleph1In (M.extend _ hK).carrier ∈ l :=
      (ProperIteration.iter_aleph1 hS.proper _ hK).symm ▸ h1
    exact ⟨hr, h1', fun k y _ hy ↦ hstep γ hγ K hK l
      (subset_genericExtension _ hK.one_mem hl) hr h1' k y hy⟩

/-! ### The iterands -/

section Iterands

variable {M : CTM.{u}}

/-- Random forcing has the one-step property for all points. -/
theorem supplies_random_stageSteps : Supplies (randomSpec M) StageSteps :=
  (supplies_random M).mono fun N _ h ↦ h ▸ stageSteps_random N

/-- Laver forcing has the one-step property for all points. -/
theorem supplies_laver_stageSteps : Supplies (laverIterSpec M) StageSteps :=
  supplies_laver.mono fun _ _ h ↦
    h ▸ stageSteps_of_hasLaverProperty hasLaverProperty_laver laverPoset_isProper

/-- Silver forcing has the one-step property for all points. -/
theorem supplies_silver_stageSteps : Supplies (silverSpec M) StageSteps :=
  (supplies_silver_hasLaverProperty.and supplies_silver_isPicIn).mono fun _ _ h ↦
    stageSteps_of_hasLaverProperty h.1 h.2.proper

/-- The posets destroying Souslin trees have the one-step property for all points. -/
theorem supplies_treePoset_stageSteps {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (iterSpec M hκ ho) StageSteps :=
  ((supplies_treePoset_hasLaverProperty hκ ho).and (supplies_treePoset_isPicIn hκ ho)).mono
    fun _ _ h ↦ stageSteps_of_hasLaverProperty h.1 h.2.proper

end Iterands

end TopologyByExample.Forcing.RandomPoint
