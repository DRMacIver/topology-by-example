/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.SmallSplitting.ManySplit
public import TopologyByExample.Forcing.SmallSplitting.Power
import TopologyByExample.Forcing.Layer023
import all TopologyByExample.Forcing.SmallSplitting.Power
import all TopologyByExample.Forcing.Examples.LargeMAModel

/-!
# A long iteration giving a splitting family and a power bound

Retain the stronger splitting conclusion for the next forcing. The
continuum of each generic extension is at least ℵ_ω, which already
witnesses strictness. This adapts the iteration in `SmallSplitting.Power`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

theorem builds_manySplit_power :
    CTM.Builds Ground.{u} fun N ↦ MartinAxiomAleph1In N.carrier ∧ ManySplitIn N.carrier ∧
      PowerAleph2LeContinuumIn N.carrier ∧ ContinuumGeAlephOmegaIn N.carrier := by
  refine CTM.Builds.single fun M hg ↦ ?_
  obtain ⟨book, hB, hF, hH⟩ := lma_exists_bookkeeping_of_gch (M := M.carrier) hg.1
  let P := lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier) (ZFSet.mem_insert _ _)
  have hcc : HasCCC M.carrier P := lmaIter_hasCCC M hB hF _ _
  refine CTM.Next.of_change M P
    (fun h ↦ continuumGeAlephOmegaIn_implies_not_chIn h.2.2.2 (gchIn_implies_chIn hg.1))
    fun G hG ↦ ?_
  have hMA := lmaIter_satisfies_MA_aleph1 M hB hF hH hG
  have hs := LargeMASplitting.manySplitIn M hB hF hH hG
  have hr := lmaIter_adds_lambda_reals M hB hF hH hG
  have hc : ContinuumGeAlephOmegaIn (M.extend P hG).carrier := by
    unfold ContinuumGeAlephOmegaIn
    rw [ccc_alephOmegaIn_eq M P hcc hG]
    have hsub := subset_genericExtension P hG.one_mem
    exact hasInjectionIn_trans (hsub alephOmegaIn_mem) (hsub lmaLambda_mem)
      (powersetIn_mem omega_mem) (hasInjectionIn_of_subset (hsub alephOmegaIn_mem)
        (fun _ hx ↦ isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda hx)) hr
  exact ⟨hMA, hs, power_bound M hg.1 P hcc lma_hasInjectionIn_fsDomain hG hr, hc⟩

theorem builds_model10_splitting_power :
    CTM.Builds Ground.{u} fun N ↦ UniverseProfile.martinAxiom.Holds N.carrier ∧
      MartinAxiomAleph1In N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
      PowerAleph2LeContinuumIn N.carrier ∧ ContinuumGeAlephOmegaIn N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ SplittingNumberSmallIn N.carrier := by
  refine builds_manySplit_power.mono fun N h ↦ ?_
  obtain ⟨hMA, hS, hp, hc⟩ := h
  have hs := hS.splittingNumberLeAleph2In
  exact ⟨UniverseProfile.holds_martinAxiom hMA, hMA, hs, hp, hc,
    continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hc,
    hs.splittingNumberSmallIn (continuumGeAlephOmegaIn_implies_continuumGtAleph2In hc)⟩

/-- Martin's axiom at `ℵ₁`, a splitting family of size at most `ℵ₂`, and as few subsets of `ω₂` as
reals, in the same extension. -/
theorem _root_.TopologyByExample.Forcing.exists_ctm_model10_splitting_power :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      MartinAxiomAleph1In N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
      PowerAleph2LeContinuumIn N.carrier ∧ ContinuumGeAlephOmegaIn N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ SplittingNumberSmallIn N.carrier :=
  (byRecipe builds_model10_splitting_power).exists_model

end TopologyByExample.Forcing.Signed
