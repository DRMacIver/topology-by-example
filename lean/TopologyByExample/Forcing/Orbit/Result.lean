/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Profile
public import TopologyByExample.Forcing.OrbitDow.Result
public import TopologyByExample.Forcing.OrbitTower.Model
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# Free sets, a Q-set and a Dow compactum with small tower number

A single generic extension has all three objects and large splitting,
bounding and meagre covering numbers. The negative Q-set test on a
fixed list keeps the tower number small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel UniverseProfile

/-- The Dow construction uses the intervening stages of this very iteration. -/
theorem exists_tower_qset :
    ∃ N : CTM.{u}, (withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      DowCompacta.PrincipleIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨_, B, s, h⟩ := OrbitDow.exists_regular hg hd
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨h₁, h₂, h₃⟩ := s.profile hG
  exact ⟨_, h₁, h₂, h₃, h G hG⟩

assert_standard_axioms exists_tower_qset

end TopologyByExample.Forcing.Orbit
