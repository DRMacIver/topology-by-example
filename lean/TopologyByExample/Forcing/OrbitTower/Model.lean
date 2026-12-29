/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Tree
public import TopologyByExample.Forcing.Orbit.Profile
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.OrbitPair.Result
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# A nontrivial automorphism and a moving Q-set

Both extensions have small tower number and large splitting and bounding
numbers. In the first, free sets exclude Souslin trees. In the second
a ground model Souslin tree survives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel UniverseProfile

/-- The free set principle and a nontrivial automorphism in the same extension. -/
theorem exists_noTree :
    ∃ N : CTM.{u}, (withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨_, _, _, _, _, _, h⟩ := OrbitTree.exists_start hd
  obtain ⟨p, D, -, s⟩ := exists_setup hg h
  obtain ⟨B, ht, hr⟩ := s.exists_regular
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨hc, h₂, hf⟩ := hr.profile hG
  exact ⟨_, hc, h₂, hf, s.nontrivial ht hG⟩

/-- A nontrivial automorphism with the second Souslin tree preserved. -/
theorem exists_tree :
    ∃ N : CTM.{u}, (withQSet false true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨_, _, _, _, _, _, S, h, hm, hs, hi⟩ := OrbitPair.exists_start_pair hd
  obtain ⟨p, D, he, s⟩ := exists_setup hg h
  obtain ⟨B, r⟩ := s.exists_padded
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have ht : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
    ⟨S, B.subset_ext _ hG hm, r.keeps_tree s hm hs (hi _ rfl he) hG⟩
  obtain ⟨hc, h₂⟩ := r.core.profile_of_tree hG (sh := false) (by simp [ht])
  exact ⟨_, hc, h₂, s.nontrivial r.tower hG⟩

assert_standard_axioms exists_noTree
assert_standard_axioms exists_tree

end TopologyByExample.Forcing.OrbitTower
