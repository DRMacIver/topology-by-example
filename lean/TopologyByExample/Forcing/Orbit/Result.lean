/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Profile
public import TopologyByExample.Forcing.Orbit.Free
public import TopologyByExample.Forcing.OrbitDow.Result
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.FreeHechler.Souslin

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

variable {M : CTM.{u}} {B : Book M} {p : Plan M} {G : Set ZFSet.{u}}

/-- The profile follows from the regular stages alone. -/
theorem Plan.Regular.profile (s : p.Regular B) (hG : IsGeneric (B.poset B.index_top) G) :
    (withQSet false true true true true false false true).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ FreeOrBoundedIn (M.extend _ hG).carrier := by
  have hf := s.freeOrBoundedIn hG
  have ht := hf.not_existsBinarySouslinTreeIn
  obtain ⟨h, hc⟩ := s.profile_of_tree hG (sh := true) (by simp [ht])
  exact ⟨h, hc, hf⟩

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
