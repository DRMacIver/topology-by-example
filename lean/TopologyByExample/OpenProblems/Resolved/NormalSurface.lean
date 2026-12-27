/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Surface
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# The CH counterexample for TBE-OP-0526

Rudin and Zenor proved that CH permits a perfectly normal nonmetrizable
manifold. Here the example is a path-connected surface. This establishes
the negative consistency direction for the universal assertion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.NormalSurface

open Cardinal EncyclopediaAndHandbook TopologyByExample.NormalSurface

/-- CH permits a path-connected, hereditarily separable, perfectly normal
surface which is not metrizable. -/
theorem example_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ t : TopologicalSpace Point, letI := t
      IsGeneralNManifold 2 Point ∧ PathConnectedSpace Point ∧
        HereditarilySeparableSpace Point ∧ PerfectlyNormalSpace Point ∧
        ¬TopologicalSpace.MetrizableSpace Point := by
  obtain ⟨e⟩ := plan h
  let _ := e.space
  exact ⟨e.space, ⟨e.hausdorff rfl, e.local_plane rfl⟩, e.paths rfl, e.hereditary rfl,
    e.perfect rfl, e.not_metric rfl⟩

/-- Under CH the universal assertion fails already in dimension two. -/
theorem op0526 (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ConsistentHereditarilyNormalManifoldDimGtOneMetrizable := by
  obtain ⟨t, hm, -, -, hn, he⟩ := example_of_ch h
  let _ := t
  exact fun hu ↦ he (hu 2 le_rfl Point hm fun S ↦ inferInstance)

end TopologyByExample.OpenProblems.Solutions.NormalSurface
