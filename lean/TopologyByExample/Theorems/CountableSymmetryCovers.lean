/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExceptionalClosedPoints
public import TopologyByExample.Theorems.MetaLindelofPoints
import all TopologyByExample.Theorems.ExceptionalClosedPoints

/-!
# Meta-Lindelöf spaces with countable homeomorphism groups

A compact point closure either contains a closed point or meets the finite set
of points with indistinguishable partners. Apply the resulting closed-point test
to point-countable refinements of open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter

namespace TopologyByExample.ExceptionalClosedPoints

universe u

variable {X : Type u} [TopologicalSpace X] [CountableHomeomorphismGroup X]
  [MetaLindelofSpace X]

private theorem metaLindelof_compact_point_closures
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints HomeoGroups.finite_inseparable_points.countable
    (fun x ↦ testHomeo x (hc x)) he

/-- In an R₀ space, each point closure is indiscrete. -/
public theorem lindelof_of_meta_r0 [R0Space X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  metaLindelof_compact_point_closures (fun _ ↦ isCompact_closure_singleton) he

/-- Local relative compactness gives compact point closures. -/
public theorem lindelof_of_meta_local [LocallyRelativelyCompactSpace X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  metaLindelof_compact_point_closures isCompact_closure_singleton_of_locallyRelativelyCompact he

variable [CountablyMetacompactSpace X]

/-- Countable metacompactness suffices for the closed-point argument. -/
public theorem lindelof_of_meta_countablyMetacompact
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  metaLindelof_compact_point_closures isCompact_closure_singleton_of_meta_countablyMetacompact he

/-- In the absence of closed points a finite set already controls every open cover. -/
public theorem compact_of_meta_countablyMetacompact_no_closed_point (hn : ¬ HasClosedPoint X) :
    CompactSpace X :=
  compact_of_no_closed_point isCompact_closure_singleton_of_meta_countablyMetacompact hn

/-- Limit point compactness here implies compactness. -/
public theorem compact_of_meta_countablyMetacompact
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CompactSpace X := by
  have : CountablyCompactSpace X :=
    countablyCompact_of_limitPointCompact_closedPoints HomeoGroups.finite_inseparable_points
      (fun x ↦ testHomeo x (isCompact_closure_singleton_of_meta_countablyMetacompact x)) hl
  exact compactSpace_of_meta

end TopologyByExample.ExceptionalClosedPoints
