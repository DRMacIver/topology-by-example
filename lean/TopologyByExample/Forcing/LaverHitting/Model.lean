/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.Iteration
public import TopologyByExample.Forcing.Principles.SmallHitting
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps

/-!
# Small ω-hitting subfamilies and dominating reals in the Laver model

Laver forcing preserves the sets which meet all infinite sets of a countable elementary submodel.
So every ω-hitting family of the Laver model has an ω-hitting subfamily of size at most ℵ₁. The
Laver reals show that the bounding number is greater than ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

/-- In the Laver model every ω-hitting family has an ω-hitting subfamily of size at most ℵ₁. -/
theorem smallHittingIn_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    SmallHittingIn (M.extend _ hG).carrier :=
  allPic_laver.smallHittingIn hCH supplies_laver_rowPreservingFor.stage hG

/-- Every family of at most ℵ₁ functions is bounded by a later Laver real. -/
theorem not_boundingNumberEqAleph1In_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  allPic_laver.not_bounding hCH hG supplies_laver_addsDominating.cofinally

/-- The two principles hold in every Laver extension of the indicated form. -/
theorem laverPrinciplesIn_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    SmallHittingIn (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  ⟨smallHittingIn_laver M hCH hG,
    not_boundingNumberEqAleph1In_laver M hCH hG⟩

/-- A countable transitive model of the joint hypotheses. -/
theorem exists_ctm_laverPrinciples : ∃ N : CTM.{u},
    SmallHittingIn N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, laverPrinciplesIn_laver M hCH hG⟩

end TopologyByExample.Forcing
