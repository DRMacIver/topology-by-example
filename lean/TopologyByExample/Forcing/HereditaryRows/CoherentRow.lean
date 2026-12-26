/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.FiniteSupport
public import TopologyByExample.Forcing.HereditaryRows.Principle
import TopologyByExample.Forcing.HereditaryRows.Martin

/-!
# Large cardinal characteristics, no Souslin tree, and free or bounded sets

* `exists_all_large_noTree_freeOrBounded`: a model in which `𝔠 = 2^ℵ₁ = ℵ₂`, the numbers `𝔰`, `𝔟`,
  `𝔡`, `cov(ℳ)` and `non(ℳ)` are greater than `ℵ₁`, there are no Souslin tree and no uncountable
  `Q`-set, and for each relation on `ω₁` there is an uncountable set which is free or all of whose
  finite subsets have upper bounds. Under the last statement perfectly normal compact Hausdorff
  spaces are separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- **All invariants large, no Souslin tree and no uncountable `Q`-set, with free or bounded sets.**
Force with a coherent Souslin tree `S` over a model of Martin's axiom for the posets whose product
with `S` is ccc. -/
theorem exists_all_large_noTree_freeOrBounded :
    ∃ N : CTM.{u}, (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨V, S, hS, hT, G, hG, hco, hMA, hc, hL, h⟩ := exists_all_large_noTree.{u}
  exact ⟨_, h, hL.continuumEqAleph2In hc, CoherentTree.freeOrBoundedIn_extend V hS hT hco hMA hG⟩

end TopologyByExample.Forcing.UniverseProfile
