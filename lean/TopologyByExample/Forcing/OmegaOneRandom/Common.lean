/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.MillerModels.RandomModels
public import TopologyByExample.Forcing.Principles.NullCovering
public import TopologyByExample.Forcing.RandomTrees.NoTree
public import TopologyByExample.Forcing.RandomTrees.Frame
public import TopologyByExample.Forcing.RankedSplitting.Internal
public import TopologyByExample.Forcing.SupportSeparation.Random
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond
import TopologyByExample.Forcing.RankedSplitting.LastStep
import TopologyByExample.Forcing.RankedSplitting.Random
import TopologyByExample.Forcing.Unpredictable.LastStep

/-!
# Random reals over models of the principle for directed ideals

Let `W` be a countable transitive model of the principle for directed ideals on `ω₁` in which
`𝔠 = ℵ₂ < 2^ℵ₁`. After adding `ℵ₁` or `ℵ₂` random reals to `W` there are no Souslin trees, the
splitting diamond holds and still `𝔠 = ℵ₂ < 2^ℵ₁`. A collapse of the power set of `ω₁` to `ω₂` adds
no functions on `ω₁` and gives the same with `2^ℵ₁ = 𝔠`. So the cardinal invariants of the random
extension determine the full profile of the last model. Adding `ℵ₁` random reals gives ranked
splitting, and adding `ℵ₂` gives `𝔠` splitting reals with countable supports.
In both extensions, separation and
unpredictability follow by changing individual random bits. The same witnesses work after
the collapse.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile SplittingCompacta RandomTrees CoherentNormality

/-- The poset adding `ℵ₁` random reals to `W`. -/
noncomputable abbrev randomAleph1 (W : CTM.{u}) : ForcingPoset W.carrier :=
  randomPoset W.carrier (aleph1In W.carrier) aleph1In_mem omega_subset_aleph1In

/-- Adding `ℵ₁` random reals keeps `𝔠 = ℵ₂`. -/
theorem randomAleph1_continuum (W : CTM.{u}) (hc : ContinuumEqAleph2In W.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomAleph1 W) G) :
    ContinuumEqAleph2In (W.extend _ hG).carrier :=
  randomPoset_continuum_of_le_aleph2 W hc
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)) hG

/-- Adding `ℵ₁` random reals keeps `𝔠 = ℵ₂ < 2^ℵ₁`. -/
theorem randomAleph1_not_powerAleph1EqContinuumIn (W : CTM.{u})
    (hc : ContinuumEqAleph2In W.carrier) (hp : ¬ PowerAleph1EqContinuumIn W.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomAleph1 W) G) :
    ¬ PowerAleph1EqContinuumIn (W.extend _ hG).carrier :=
  not_powerAleph1EqContinuumIn_of_extension W _ hG
    (ccc_alephNatIn_eq W _ (randomPoset_hasCCC _ _) hG) (randomAleph1_continuum W hc hG).2
    fun h ↦ hp ((power_iff_of_continuum hc).mp h)

section

/-- The common additional conclusions in the models obtained with `ℵ₁` random reals. -/
abbrev RandomAleph1PropertiesIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ContinuumEqAleph2In V ∧ SplittingDiamondIn V ∧ BorelGuessesMissedIn V ∧
  RankedSplittingIn V ∧ SeparationPrincipleIn V ∧ UnpredictabilityPrincipleIn V

/-- The common additional conclusions in the models obtained with `ℵ₂` random reals. -/
abbrev RandomAleph2PropertiesIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ContinuumEqAleph2In V ∧ SupportedSplittingIn V ∧ SplittingDiamondIn V ∧
  NullCoveringEqContinuumIn V ∧ ¬ MillerGroupingIn V ∧ ¬ MillerApproximationIn V ∧
  ¬ SmallHittingIn V ∧ BorelGuessesMissedIn V ∧ SeparationPrincipleIn V ∧
  UnpredictabilityPrincipleIn V

variable {s b d c n B P : Bool} (W : CTM.{u}) (hW : IsIdealGround W.carrier)

include hW

/-- Obtain the two principles together with the complete profile at either power of
`ℵ₁`. Keep the last step available for transporting further properties. -/
theorem random_noTree_principles {κ : ZFSet.{u}} (hκ : κ ∈ W.carrier) (hw : ZFSet.omega ⊆ κ)
    (hu : ¬ IsCountableIn W.carrier κ) (hi : HasInjectionIn W.carrier κ (aleph2In W.carrier))
    (hv : ∀ G (hG : IsGeneric (randomPoset W.carrier κ hκ hw) G),
      InvariantValues (W.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ G, ∃ hG : IsGeneric (randomPoset W.carrier κ hκ hw) G, ∃ N : CTM.{u},
      LastStep (W.extend _ hG) N ∧ NoNewAleph1Sequences (W.extend _ hG).carrier N.carrier ∧
      (withoutTree power s b d c n B P).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      BorelGuessesMissedIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  let R := randomPoset W.carrier κ hκ hw
  obtain ⟨G, hG, -⟩ := exists_generic W R R.one_mem_P
  have hc := randomPoset_continuum_of_le_aleph2 W hW.continuum hi hG
  have hp := not_powerAleph1EqContinuumIn_of_extension W R hG
    (ccc_alephNatIn_eq W R (randomPoset_hasCCC hκ hw) hG) hc.2
    fun h ↦ hW.power ((power_iff_of_continuum hW.continuum).mp h)
  have h : (withoutTree true s b d c n B P).Holds (W.extend _ hG).carrier :=
    (hv G hG).holds_withoutTree (continuumEqAleph2In_implies_not_chIn hc) (iff_of_true rfl hp)
      (randomPoset_not_existsBinarySouslinTreeIn_of_idealPrincipleIn W hκ hw hW.principle hG)
      fun h ↦ hp h.powerAleph1EqContinuumIn
  obtain ⟨N, hN, hNN, hh, hcN, hB⟩ := exists_borelGuessesMissedIn_of_power power _ rfl h hc
  exact ⟨G, hG, N, hN, hNN, hh, hcN, hB,
    hNN.separationPrincipleIn (randomPoset_separationPrincipleIn hκ hw hu hG),
    hNN.unpredictabilityPrincipleIn (randomPoset_unpredictabilityPrincipleIn hκ hw hu hG)⟩

/-- Adding `ℵ₁` random reals also gives the splitting diamond and ranked splitting. -/
theorem randomAleph1_noTree_principles (hv : ∀ G (hG : IsGeneric (randomAleph1 W) G),
    InvariantValues (W.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n B P).Holds N.carrier ∧
      RandomAleph1PropertiesIn N.carrier := by
  obtain ⟨_, hG, N, hN, hNN, h, hc, hb, more⟩ := random_noTree_principles W hW
    aleph1In_mem omega_subset_aleph1In not_isCountableIn_aleph1In
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)) hv power
  exact ⟨N, h, hc, hN.splittingDiamondIn (randomAleph1_splittingDiamondIn W hG), hb,
    hNN.rankedSplittingIn (randomAleph1_rankedSplittingIn W hG), more⟩

/-- Adding `ℵ₂` random reals gives a splitting family with supports, the splitting
diamond, large null covering and failures of the Miller principles. -/
theorem randomAleph2_noTree_principles (hv : ∀ G (hG : IsGeneric (randomAleph2 W) G),
    InvariantValues (W.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n B P).Holds N.carrier ∧
      RandomAleph2PropertiesIn N.carrier := by
  have hu : ¬ IsCountableIn W.carrier (aleph2In W.carrier) := fun h ↦
    not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) h)
  obtain ⟨_, hG, N, hN, hNN, h, hc, more⟩ := random_noTree_principles W hW
    aleph2In_mem (omega_subset_alephNatIn 2) hu (hasInjectionIn_refl aleph2In_mem) hv power
  have hcG := randomAleph2_continuum W hG hW.continuum.2
  have hm := hN.noMillerPrinciplesIn hcG (randomPoset_aleph2_noMillerPrinciplesIn W hG hcG)
  exact ⟨N, h, hc, hNN.supportedSplittingIn (randomPoset_aleph2_supportedSplittingIn W hG hcG),
    hN.splittingDiamondIn (randomAleph2_splittingDiamondIn W hG),
    hN.nullCoveringEqContinuumIn_of_random hcG, hm.grouping, hm.approximation, hm.hitting, more⟩

assert_standard_axioms randomAleph1_noTree_principles
assert_standard_axioms randomAleph2_noTree_principles

end

variable {s b d c n B P : Bool} (W : CTM.{u})

/-- **Profiles after adding `ℵ₁` random reals.** Let `W` be a model of the principle for directed
ideals with `𝔠 = ℵ₂ < 2^ℵ₁`. The invariants of the extension by `ℵ₁` random reals give a model with
the corresponding profile, without Souslin trees, in which the splitting diamond holds. The
parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_randomAleph1_noTree (hI : IdealPrincipleIn W.carrier)
    (hc : ContinuumEqAleph2In W.carrier) (hp : ¬ PowerAleph1EqContinuumIn W.carrier)
    (hv : ∀ G (hG : IsGeneric (randomAleph1 W) G),
      InvariantValues (W.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingDiamondIn N.carrier ∧
      BorelGuessesMissedIn N.carrier := by
  obtain ⟨N, h, hc, hd, hb, _⟩ := randomAleph1_noTree_principles W ⟨hI, hc, hp⟩ hv power
  exact ⟨N, h, hc, hd, hb⟩

/-- **Profiles after adding `ℵ₂` random reals.** Let `W` be a model of the principle for directed
ideals with `𝔠 = ℵ₂ < 2^ℵ₁`. The invariants of the extension by `ℵ₂` random reals give a model with
the corresponding profile, without Souslin trees, in which the splitting diamond holds and there are
`𝔠` splitting reals with countable supports. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_randomAleph2_noTree (hI : IdealPrincipleIn W.carrier)
    (hc : ContinuumEqAleph2In W.carrier) (hp : ¬ PowerAleph1EqContinuumIn W.carrier)
    (hv : ∀ G (hG : IsGeneric (randomAleph2 W) G),
      InvariantValues (W.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ BorelGuessesMissedIn N.carrier := by
  obtain ⟨N, h, hc, hs, hd, hn, hg, ha, hh, hb, _⟩ :=
    randomAleph2_noTree_principles W ⟨hI, hc, hp⟩ hv power
  exact ⟨N, h, hc, hs, hd, hn, ⟨hg, ha, hh⟩, hb⟩

/-- After adding `ℵ₂` random reals to a model of `𝔡 = ℵ₁`, the uniformity number of the ideal of
meagre sets is larger than `ℵ₁` and the other invariants are `ℵ₁`. -/
theorem randomAleph2_values_of_dominating (hd : DominatingNumberEqAleph1In W.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomAleph2 W) G)
    (hP : P ↔ ClosedPartitionIn (W.extend _ hG).carrier) :
    InvariantValues (W.extend _ hG).carrier true false false false true false P :=
  .of_dominating ((randomPoset_dominatingNumberEqAleph1In_iff W _ _ hG).mpr hd)
    (iff_of_true rfl (randomPoset_not_meagreUniformityEqAleph1In W aleph2In_mem
      (omega_subset_alephNatIn 2) (fun _ h ↦ h)
      (hasInjectionIn_infinite_ord_prod_omega aleph2In_mem isOrdinal_aleph2In
        (omega_subset_alephNatIn 2)) hG)) hP

assert_standard_axioms exists_randomAleph1_noTree
assert_standard_axioms exists_randomAleph2_noTree
assert_standard_axioms randomAleph2_values_of_dominating

end TopologyByExample.Forcing
