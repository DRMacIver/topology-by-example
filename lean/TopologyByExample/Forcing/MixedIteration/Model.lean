/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Axiom
public import TopologyByExample.Forcing.MixedIteration.Base
public import TopologyByExample.Forcing.MixedIteration.Posets
public import TopologyByExample.Forcing.MixedIteration.Souslin
public import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.MixedIteration.Output

/-!
# No Souslin trees and Martin's axiom for `σ`-centred posets without Martin's axiom

Start from a model of GCH with a filling family of functions `ω → ω` in which initial segments
recur. Iterate filling posets with finite supports in `ω₂` steps. The family is filling in the
final model, so Martin's axiom fails at `ℵ₁`. On the other hand `σ`-centred posets and Souslin
trees are filling. The final model therefore satisfies Martin's axiom for `σ`-centred posets and
has no Souslin tree. It also has `2^ℵ₀ = 2^ℵ₁ = ℵ₂`.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- There is a model with Martin's axiom for `σ`-centred posets and continuum `ℵ₂`, without
Souslin trees, in which Martin's axiom fails at `ℵ₁`. -/
theorem exists_ctm_martinAxiomSigmaCentred_noSouslin_notMartinAxiom :
    ∃ N : CTM.{u}, MartinAxiomSigmaCentredIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ MartinAxiomAleph1In N.carrier ∧
      ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn (gchIn_implies_chIn hGCH)
  have hfi := isFunction_of_isFunc hff
  obtain ⟨B, hB⟩ := Filling.exists_output
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    hf (isFunction_of_isFunc hff) hfill hrec
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have h := hB G hG
  exact ⟨M.extend _ hG, h.sigma, h.noTree, h.not_martin,
    continuumEqAleph2In_implies_not_chIn h.continuum, h.continuum, h.power⟩

/-- There is a model without Souslin trees in which Martin's axiom fails at `ℵ₁`, the tower
number and the covering number of the meagre ideal are greater than `ℵ₁`, and
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_noTower_noSouslin_notMartinAxiom :
    ∃ N : CTM.{u}, ¬ TowerNumberEqAleph1In N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      ¬ MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨N, hsc, hST, hMA, hCH, hc, hp⟩ :=
    exists_ctm_martinAxiomSigmaCentred_noSouslin_notMartinAxiom.{u}
  exact ⟨N, fun h ↦ not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hsc)),
    hST, hMA, hc, hp, martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hsc hCH⟩

end TopologyByExample.Forcing
