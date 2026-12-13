/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0DualSearch
public import TopologyByExample.Wip.FiniteT0SeifertEnds
public import TopologyByExample.Wip.FiniteT0SeifertPairs
public import TopologyByExample.Wip.FiniteT0SeifertLinks
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Asphericity of the 80-point Seifert order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open Dual.PairCheck Dual.LinkCheck

set_option maxRecDepth 10000 in
theorem sphere_covered : covered sphere = true := by decide +kernel

set_option maxRecDepth 10000 in
theorem sphere_stars : connected sphere 60 = true := by decide +kernel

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
