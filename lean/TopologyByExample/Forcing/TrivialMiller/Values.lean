/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionLocalization.SplittingMiller
public import TopologyByExample.Forcing.SilverModels.Models
public import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
public import TopologyByExample.Forcing.TrivialGluing.RandomSpec
public import TopologyByExample.Forcing.TrivialMiller.Systems
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.CreatureModel.LocalTests
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.TrivialMiller.Covering

/-!
# Random reals together with unbounded reals

We consider countable support iterations of length `ω₂` whose iterands have the one-step property
for the points of the ground model and preserve the sets of intervals which are closed under
shrinking. If iterands which make the points of the ground model meagre and iterands which add
unbounded functions occur at arbitrarily late stages, then `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡` and
`non(ℳ)` are larger than `ℵ₁` in the last model.

* `meagreCovering_of_pointSteps` gives the covering bound for any such sequence.
* `invariantValues_of_intervals` computes the other values with cofinally many random stages.
* `supplies_random_pointSteps`, `supplies_random_intervals` and the like: random forcing for one
  real, Miller forcing, Silver forcing and the poset destroying Souslin trees have both properties.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess
open PartitionPromise PartitionForcing.Different ProperIteration ProperPreservation CreatureModel
open UniverseProfile TrivialGluing Silver TreePoset BranchingTower

variable {M : CTM.{u}} {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-! ### The one-step property -/

section Steps

variable (h : RandomGuess.IsGround M.carrier ι r U)
  (hm : ∀ T ∈ pointSystems M.carrier U, T.Merges O J)

include h

/-- Totally proper posets destroying Souslin trees have the one-step property. -/
theorem supplies_treePoset_pointSteps {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (iterSpec M hκ ho) (PointSteps M.carrier U O J) :=
  (supplies_treePoset_totallyProper hκ ho).mono fun _ _ hQ ↦ pointSteps_totallyProper h hQ

include hm

/-- Random forcing for one real has the one-step property. -/
theorem supplies_random_pointSteps :
    Supplies (randomSpec M) (PointSteps M.carrier U O J) :=
  (supplies_random M).mono fun N _ hQ ↦ hQ ▸ pointSteps_random h hm N

/-- Miller forcing has the one-step property. -/
theorem supplies_miller_pointSteps :
    Supplies (millerIterSpec M) (PointSteps M.carrier U O J) :=
  supplies_miller.mono fun N _ hQ ↦ hQ ▸ pointSteps_miller h hm N

/-- Silver forcing has the one-step property. -/
theorem supplies_silver_pointSteps :
    Supplies (silverSpec M) (PointSteps M.carrier U O J) :=
  supplies_silver_finitelyDecisive.mono fun _ _ hQ ↦ pointSteps_finitelyDecisive h hm hQ

end Steps

/-! ### Sets of intervals -/

/-- Random forcing for one real preserves the sets of intervals closed under shrinking. -/
theorem supplies_random_intervals : Supplies (randomSpec M) (PreservesIntervals M) :=
  fun β hβ P ho Q h₁ h₂ h₃ K hK _ hpM hp ↦
    rowPreservingOn_intervals (supplies_random_isPicIn M β hβ P ho Q h₁ h₂ h₃ K hK).proper
      (supplies_random_givesBounding M β hβ P ho Q h₁ h₂ h₃ K hK)
      (subset_genericExtension P hK.one_mem hpM) hp

/-- Miller forcing preserves the sets of intervals closed under shrinking. -/
theorem supplies_miller_intervals : Supplies (millerIterSpec M) (PreservesIntervals M) :=
  supplies_miller.mono fun _ _ h _ _ _ ↦
    h ▸ RowHitting.RowPreservingFor.on (RowHitting.rowPreserving_miller _)

/-- Silver forcing preserves the sets of intervals closed under shrinking. -/
theorem supplies_silver_intervals : Supplies (silverSpec M) (PreservesIntervals M) :=
  supplies_silver_rowPreserving.mono fun _ _ h p _ _ ↦
    RowHitting.RowPreservingFor.on (h (intervalRows p))

/-- The posets destroying Souslin trees preserve the sets of intervals closed under shrinking. -/
theorem supplies_treePoset_intervals {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (iterSpec M hκ ho) (PreservesIntervals M) :=
  (supplies_treePoset_rowPreserving hκ ho).mono fun _ _ h p _ _ ↦
    RowHitting.RowPreservingFor.on (h (intervalRows p))

/-! ### The last model -/

/-- Ground point systems alone suffice for the covering number. This conclusion
is shared by the iterations with small and large uniformity. -/
theorem meagreCovering_of_pointSteps {S : CSIterSpec M (aleph2In M.carrier)} (hCH : CHIn M.carrier)
    (hAll : AllPic S)
    (hstep : ∀ {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}, RandomGuess.IsGround M.carrier ι r U →
      (∀ T ∈ pointSystems M.carrier U, T.Merges O J) → ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
        (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
        PointSteps M.carrier U O J (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨ι, r, U, h⟩ := RandomGuess.exists_isGround hCH
  obtain ⟨O, hO, J, hJ, hm⟩ := exists_merges_points M.carrier U
  exact meagreCovering_of_points (W := (M.extend _ hG).carrier) h
    (subset_genericExtension _ hG.one_mem)
    (supplied_points h hO hJ hm hAll.proper (hstep h hm) (ZFSet.mem_insert _ _) hG)
    (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG).symm

/-- **Values of the invariants.** In the last model `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`, and `𝔡` and `non(ℳ)`
are larger than `ℵ₁`. -/
theorem invariantValues_of_intervals {S : CSIterSpec M (aleph2In M.carrier)} (hCH : CHIn M.carrier)
    (hAll : AllPic S)
    (hr : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      PreservesIntervals M (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hn : Cofinally S MakesMeagre) (hu : Cofinally S AddsUnbounded) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MeagreCoveringEqAleph1In (M.extend _ hG).carrier →
      InvariantValues (M.extend _ hG).carrier true false true false true false false := by
  intro hc
  have := (M.extend _ hG).model
  have hf := Bool.false_ne_true
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  obtain ⟨hbd, hsp⟩ := csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2 hpM hp
    (fun γ hγ K hK ↦ hr γ hγ K hK p hpM hp) (ZFSet.mem_insert _ _) hG
  exact .of_large (iff_of_true rfl hsp) (iff_of_false hf (not_not_intro hbd))
    (iff_of_false hf (not_not_intro hc)) (iff_of_true rfl (hAll.not_meagreUniformity hCH hG hn))
    (hAll.not_dominating hCH hG hu) (not_borelIn_of_boundingNumberEqAleph1In hbd)

end TopologyByExample.Forcing.TrivialMiller
