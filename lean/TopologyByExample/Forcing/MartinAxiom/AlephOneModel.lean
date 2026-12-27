/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry

/-!
# A model of Martin's axiom at `ℵ₁`

An iteration of length `ω₂` over a model of the generalized continuum hypothesis gives a countable
transitive model of ZFC with Martin's axiom at `ℵ₁` (`exists_ctm_martinAxiomAleph1`). In this model
`𝔱 > ℵ₁` and `𝔟 > ℵ₁`, there is no Souslin tree, and the principle `♣*` fails.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- There is a countable transitive model of ZFC which satisfies Martin's axiom at `ℵ₁`. -/
theorem exists_ctm_martinAxiomAleph1 : ∃ M : CTM.{u}, MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, _⟩ := exists_generic M P₂ P₂.one_mem_P
  exact ⟨M.extend P₂ hG, fsIter_satisfies_MA_aleph1 M hBookM hBookFunc hBookHit hG⟩

/-- There is a countable transitive model of ZFC with `𝔱 > ℵ₁`. -/
theorem exists_ctm_not_towerNumberEqAleph1 :
    ∃ M : CTM.{u}, ¬ TowerNumberEqAleph1In M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA⟩

/-- There is a countable transitive model of ZFC with `𝔟 > ℵ₁`. -/
theorem exists_ctm_not_boundingNumberEqAleph1 :
    ∃ M : CTM.{u}, ¬ BoundingNumberEqAleph1In M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA⟩

/-- There is a countable transitive model of ZFC without Souslin trees. -/
theorem exists_ctm_not_existsBinarySouslinTree :
    ∃ M : CTM.{u}, ¬ ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA⟩

/-- The principle `♣*` fails in some countable transitive model of ZFC. -/
theorem exists_ctm_not_clubGuessingStar :
    ∃ M : CTM.{u}, ¬ ClubGuessingStarIn M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA⟩

end TopologyByExample.Forcing
