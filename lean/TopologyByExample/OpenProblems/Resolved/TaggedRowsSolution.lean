/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsExample
public import TopologyByExample.Forcing.Examples.TaggedRowsConsistency
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Failure of stability at the second uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

open RecentProgress2 TaggedRows PLotsSpace

/-- TBE-OP-4581. A large family of tagged rows gives a counterexample at ℵ₂. -/
theorem taggedRows4581 : Principle → ¬ TkachenkoRFactorizablePGroupTauStableBelowAlephOmega := by
  intro h hall
  obtain ⟨D, A, hr, ⟨Y, _, f, hy, hf, hb, hw⟩, hn⟩ := example_obstruction h
  have hk := aleph0_le_mk OmegaTwo
  obtain ⟨_, _, hs⟩ := hall A.Space inferInstance inferInstance hr
    (fun U ho ↦ PSpace.isOpen_iInter U ho) _ hk below_limit
  obtain ⟨N, hN, hc⟩ := hs A.Space (MonoidHom.id _) Y f inferInstance inferInstance
    continuous_id Function.surjective_id hy hf hb ((le_max_right _ _).trans hw)
  exact hn.not_ge ((Cardinals.networkWeight_le_iff hk).mpr
    ⟨N, fun x U ho ↦ hc U ho x, hN⟩)

end TopologyByExample.OpenProblems.Solutions
