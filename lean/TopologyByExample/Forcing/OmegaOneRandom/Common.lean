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
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond

/-!
# Random reals over models of the principle for directed ideals

Let `W` be a countable transitive model of the principle for directed ideals on `ω₁` in which
`𝔠 = ℵ₂ < 2^ℵ₁`. After adding `ℵ₁` or `ℵ₂` random reals to `W` there are no Souslin trees, the
splitting diamond holds and still `𝔠 = ℵ₂ < 2^ℵ₁`. A collapse of the power set of `ω₁` to `ω₂` adds
no functions on `ω₁` and gives the same with `2^ℵ₁ = 𝔠`. So the cardinal invariants of the random
extension determine the full profile of the last model. After adding `ℵ₂` random reals there are
also `𝔠` splitting reals with countable supports.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile SplittingCompacta RandomTrees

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
  obtain ⟨G, hG, -⟩ := exists_generic W (randomAleph1 W) (randomAleph1 W).one_mem_P
  have hcG := randomAleph1_continuum W hc hG
  have hpG := randomAleph1_not_powerAleph1EqContinuumIn W hc hp hG
  have h : (withoutTree true s b d c n B P).Holds (W.extend _ hG).carrier :=
    (hv G hG).holds_withoutTree (continuumEqAleph2In_implies_not_chIn hcG) (iff_of_true rfl hpG)
      (randomPoset_not_existsBinarySouslinTreeIn_of_idealPrincipleIn W _ _ hI hG)
      fun h ↦ hpG h.powerAleph1EqContinuumIn
  obtain ⟨N, hN, -, hh, hcN, hB⟩ := exists_borelGuessesMissedIn_of_power power _ rfl h hcG
  exact ⟨N, hh, hcN, hN.splittingDiamondIn (randomAleph1_splittingDiamondIn W hG), hB⟩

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
  obtain ⟨G, hG, -⟩ := exists_generic W (randomAleph2 W) (randomAleph2 W).one_mem_P
  have hcG := randomAleph2_continuum W hG hc.2
  have hpG : ¬ PowerAleph1EqContinuumIn (W.extend _ hG).carrier := fun h ↦
    hp ((power_iff_of_continuum hc).mp ((randomAleph2_power_iff W hG hc.2).mp h))
  have h : (withoutTree true s b d c n B P).Holds (W.extend _ hG).carrier :=
    (hv G hG).holds_withoutTree (continuumEqAleph2In_implies_not_chIn hcG) (iff_of_true rfl hpG)
      (randomPoset_not_existsBinarySouslinTreeIn_of_idealPrincipleIn W _ _ hI hG)
      fun h ↦ hpG h.powerAleph1EqContinuumIn
  obtain ⟨N, hN, hNN, hh, hcN, hB⟩ := exists_borelGuessesMissedIn_of_power power _ rfl h hcG
  exact ⟨N, hh, hcN, hNN.supportedSplittingIn (randomPoset_aleph2_supportedSplittingIn W hG hcG),
    hN.splittingDiamondIn (randomAleph2_splittingDiamondIn W hG),
    hN.nullCoveringEqContinuumIn_of_random hcG, hN.noMillerPrinciplesIn hcG
      (randomPoset_aleph2_noMillerPrinciplesIn W hG hcG), hB⟩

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
