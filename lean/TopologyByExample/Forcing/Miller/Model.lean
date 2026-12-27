/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Cardinals
public import TopologyByExample.Forcing.Miller.CardinalsReaping
public import TopologyByExample.Forcing.Miller.Category
public import TopologyByExample.Forcing.Miller.IterationReaping
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.MillerModels.GroupingIterands
import TopologyByExample.Forcing.MillerModels.IterationApproximation
import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.Model

/-!
# The three Miller principles in the Miller model

Consider the countable support iteration of Miller forcing of length `ω₂` over a model of CH. Miller
forcing has the Laver property and adds a predicting real, so the last model satisfies the
approximation principle. It adds a real which groups the families of the ground model, so the last
model satisfies the grouping principle. The iteration preserves a P-point, which gives the
reaping principle.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ProperIteration ProperPreservation

/-- The Miller iteration over CH satisfies the approximation principle. -/
theorem millerApproximationIn_miller (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) :
    MillerApproximationIn (M.extend _ hG).carrier :=
  AllPic.millerApproximationIn (S := millerIterSpec M) allPic_miller
    supplies_miller_hasLaverProperty.stage hCH supplies_miller_addsPredictor.atLimits hG

/-- The Miller iteration over CH satisfies the grouping principle. -/
theorem millerGroupingIn_miller (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) :
    MillerGroupingIn (M.extend _ hG).carrier :=
  AllPic.millerGroupingIn (S := millerIterSpec M) allPic_miller hCH
    (supplies_miller.mono fun N _ h ↦ h ▸ addsGrouping_miller N).atLimits hG

/-- All three principles hold in the same Miller extension of any ground
model of CH. -/
theorem millerPrinciplesIn_miller (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) :
    MillerReapingIn (M.extend _ hG).carrier ∧ MillerGroupingIn (M.extend _ hG).carrier ∧
      MillerApproximationIn (M.extend _ hG).carrier :=
  ⟨millerReapingIn_miller M hCH hG, millerGroupingIn_miller M hCH hG,
    millerApproximationIn_miller M hCH hG⟩

/-- A countable transitive model of the joint Miller principles. -/
theorem exists_ctm_millerPrinciples : ∃ N : CTM.{u}, MillerReapingIn N.carrier ∧
    MillerGroupingIn N.carrier ∧ MillerApproximationIn N.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, millerPrinciplesIn_miller M hCH hG⟩

/-- The joint principles hold with 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, failure of CH and failure
of Martin's axiom at ℵ₁, all in the same extension. -/
theorem exists_ctm_model13_miller :
    ∃ N : CTM.{u}, (MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier) ∧ ¬ CHIn N.carrier ∧
        BoundingNumberEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
          ¬ MartinAxiomAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨N, h⟩ := exists_ctm_millerPrinciples.{u}
  exact ⟨N, h, h.2.2.not_chIn, h.1.boundingNumberEqAleph1In,
    h.2.2.not_dominatingNumberEqAleph1In, h.1.not_martinAxiomAleph1In,
    h.1.meagreCoveringEqAleph1In⟩

end TopologyByExample.Forcing
