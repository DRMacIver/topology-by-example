/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Stars
public import TopologyByExample.Spaces.SeifertOrder.Ends
public import TopologyByExample.Spaces.SeifertOrder.Pairs
public import TopologyByExample.Spaces.SeifertOrder.Links
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Asphericity of the 80-point Seifert order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open Dual.PairCheck Dual.LinkCheck

/-- The archived order has contractible universal cover up to weak equivalence. -/
theorem sphere_aspherical : AsphericalSpace sphere.Space := by
  let o : sphere.Space := cellsTree.rootPoint cellsTree_check
  have : Infinite (FundamentalGroup sphere.Space o) :=
    Infinite.of_injective (fun n : ℤ ↦ presentation.symm (fibre ^ n))
      (presentation.symm.injective.comp (injective_zpow_iff_not_isOfFinOrder.mpr fibre_infinite))
  obtain ⟨D, d, opp⟩ := assemble valid_flags pairs_checked sphere_covered
  exact Dual.aspherical_of_links o sphere_one_end height D d
    (search_sound d valid_flags sphere_stars)
    (fun t ↦ colour positive (mask t)) (fun _ ↦ unit _ _) opp links_resolved

assert_standard_axioms sphere_aspherical

end TopologyByExample.FinitePoset.SmallOrders.Seifert
