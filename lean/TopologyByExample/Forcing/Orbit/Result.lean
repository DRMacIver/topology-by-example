/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Characteristics
public import TopologyByExample.Forcing.Orbit.Free
public import TopologyByExample.Forcing.Orbit.Separation
public import TopologyByExample.Forcing.OrbitDow.Result
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.FreeHechler.Souslin
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.Universe.Partition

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
  have hQ := s.existsQSetIn hG
  have hF := s.freeOrBoundedIn hG
  have hT := hF.not_existsBinarySouslinTreeIn
  obtain ⟨hbound, hcov, hsplit⟩ := s.cardinals hG
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering p.gch hG hcov
  have h₀ := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbound
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbound
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨holds_of_cell ?_ (by simp [withQSet, hT]) (by simp [withQSet, hQ])
    (s.tower hG) rfl rfl, hc, hF⟩
  constructor <;> simp [withQSet, withTree, *]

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
