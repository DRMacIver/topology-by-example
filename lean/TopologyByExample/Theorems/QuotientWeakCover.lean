/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.UpperHomotopy
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Algebra.Group.Equiv.Opposite

/-!
# Homotopy groups from a covering with nullhomotopic compact inclusions

Every sphere map to the total space factors through its compact image.
Consequently the total space is weakly contractible, so passage to the
quotient leaves the higher homotopy groups trivial and gives the acting
group as fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample

universe u v

/-- A quotient covering of a space in which every compact inclusion contracts
gives a path connected aspherical base with fundamental group the acting group. -/
public theorem homotopy_of_quotient_cover {E X : Type u} [TopologicalSpace E]
    [TopologicalSpace X] {G : Type v} [Group G] [MulAction G E] {p : E → X}
    (hp : IsQuotientCoveringMap p G)
    (hc : ∀ {K : Set E}, IsCompact K → (ContinuousMap.subtypeVal K).Nullhomotopic) :
    PathConnectedSpace X ∧ AsphericalSpace X ∧ ∀ x : X, Nonempty (FundamentalGroup X x ≃* G) := by
  obtain ⟨hpath, hsimple, hasph⟩ := homotopy_of_null_inclusions hc
  refine ⟨hp.surjective.pathConnectedSpace hp.continuous,
    CWComplexes.isCoveringMap_aspherical_of_aspherical hp.isCoveringMap hp.surjective, fun x ↦ ?_⟩
  obtain ⟨y, hy⟩ := hp.surjective x
  exact ⟨(hp.fundamentalGroupEquiv (x := x) ⟨y, hy⟩).trans (MulEquiv.inv' G).symm⟩

end TopologyByExample
