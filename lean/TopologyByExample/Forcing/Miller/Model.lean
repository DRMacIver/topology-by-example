/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.IterationReaping
public import TopologyByExample.Forcing.Miller.Grouping
public import TopologyByExample.Forcing.Miller.IterSuccessor
public import TopologyByExample.Forcing.Miller.Approximation
public import TopologyByExample.Forcing.Miller.Cardinals
public import TopologyByExample.Forcing.Miller.CardinalsReaping
public import TopologyByExample.Forcing.Miller.Category
public import TopologyByExample.Forcing.Constructible.Axioms

/-!
# Joint realization of the three principles in a Miller iteration

The one-step generics needed for grouping are obtained by splitting the
iteration at successor stages. For approximation, schedule a successful
extension at each finite node. Reaping uses preservation of a P-point
along the same iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- The Miller iteration over CH satisfies the grouping principle. -/
theorem millerGroupingIn_miller (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) :
    MillerGroupingIn (M.extend _ hG).carrier := by
  refine millerIter_grouping M hCH hG fun α hα ↦ ?_
  obtain ⟨H, hH, hs, -⟩ := millerIter_stage M hG hα
  exact ⟨H, hH, hs⟩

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
