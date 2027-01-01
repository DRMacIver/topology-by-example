/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.JointProfiles.Category
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.ForestNodes.Schedule
import TopologyByExample.Forcing.TraceForest.Model

/-!
# Power-gap profiles with covered nodes

All the profiles here have large `cov(ℳ)` and `non(ℳ)`. The specialisation schedule handles
trees, the ground model supplies the power gap, and the companion orders determine the
characteristics of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel FreeTower GenericLSpace UniverseProfile
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {A ρ S : ZFSet.{u}} {B : Book M} {L R : Book.Rule M}

/-- Read off the profile and covered nodes in the same extension. -/
theorem ForestSchedule.profile (h : ForestSchedule B A ρ L R)
    (hground : TraceForest.Ground M A) (hS : IsGroundNodes M.carrier S)
    (hs : IsSplittingNodes M.carrier S) (hc : CatchesTasks M.carrier S)
    (hcentred : ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      Uses B L hα ∨ Uses B R hα → CentredAt B hα)
    {s b : Bool} (hvalues : ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
      InvariantValues (M.extend _ hG).carrier s b true true true false false) :
    ∃ N : CTM.{u}, (withoutTree true s b true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ CoveredNodesIn N.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  obtain ⟨hp, h2⟩ := hground.profile h.special hG (hvalues G hG)
  exact ⟨_, hp, h2, h.covered hS hs hc hcentred hG⟩

end TopologyByExample.Forcing.PnRows
