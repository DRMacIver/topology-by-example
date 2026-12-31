/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitPair.Cohen
public import TopologyByExample.Forcing.OrbitPair.Halves
public import TopologyByExample.Forcing.OrbitTree.Result
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The symmetric first coordinate with a reserved tree

Use the even half of a merging tree for the first coordinate and reserve
its odd half as a Souslin tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitPair

open TransitiveModel OrbitTree

/-- Diamond supplies the first coordinate and a Souslin tree independent of it. -/
theorem exists_start_pair {M : CTM.{u}} (hd : DiamondIn M.carrier) :
    ∃ R D π X z j S, Start M.carrier R D π X z j ∧
      ∃ hS : S ∈ M.carrier, ∃ hT : IsBinarySouslinTreeIn M.carrier S,
        ∀ P : ForcingPoset M.carrier, P.P = aleph1In M.carrier → P.le = R →
          HasCCC M.carrier (prodPoset P (souslinTreePoset S hS hT)) := by
  obtain ⟨T, c, e, S, hc, hp⟩ := exists_codes_pair hd
  obtain ⟨D, π, X, z, j, h⟩ := hc.exists_start
  exact ⟨_, D, π, X, z, j, S, h, hp⟩

assert_standard_axioms exists_start_pair
assert_standard_axioms start_cohen

end TopologyByExample.Forcing.OrbitPair
