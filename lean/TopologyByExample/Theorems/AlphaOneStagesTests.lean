/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneStagesStars
public import TopologyByExample.Theorems.RelativeClosedPoints
public import TopologyByExample.Theorems.THalfClosedPoints
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Relative compactness from a weak base at infinity

In several classes the countable stages give enough point stars to
recover the Lindelöf property. Taking saturations then yields a countable
cover by relatively compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OnePointTests

open RadialMore CoverGames StarCover CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [Weak (OnePoint X)]

/-- Point closures are compact in an R₀ space. -/
theorem strong_star_r0 [R0Space X] : StronglyStarLindelof X :=
  strong_star_of_points fun _ ↦ isCompact_closure_singleton

/-- Compact neighbourhood closures suffice for the point star conclusion. -/
theorem strong_star_relative [LocallyRelativelyCompactSpace X] :
    StronglyStarLindelof X :=
  strong_star_of_points isCompact_closure_singleton_of_locallyRelativelyCompact

/-- In a Lindelöf R₀ space the relative stages already cover. -/
theorem sigma_lindelof_r0 [LindelofSpace X] [R0Space X] : SigmaRelative X :=
  sigma_of_points fun _ ↦ isCompact_closure_singleton

/-- In a submetacompact space use a different countable star selection
at each level of an open refinement. -/
theorem lindelof_submeta [h : SubmetacompactSpace X] : LindelofSpace X := by
  apply lindelof_of_stars (countable_compact_finite isCompact_closure_singleton_of_submetacompact)
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

/-- Submetacompactness implies compact point closures. -/
theorem sigma_submeta [SubmetacompactSpace X] : SigmaRelative X := by
  have : LindelofSpace X := lindelof_submeta
  exact sigma_of_points isCompact_closure_singleton_of_submetacompact

/-- Use a single point-countable open refinement. -/
theorem sigma_meta [CountablyMetacompactSpace X] [h : MetaLindelofSpace X] :
    SigmaRelative X := by
  have hc := countable_compact_finite (X := X)
    isCompact_closure_singleton_of_meta_countablyMetacompact
  have : LindelofSpace X := by
    apply lindelof_of_stars hc
    constructor
    intro U ho hu
    obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
    exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩
  exact sigma_of_points isCompact_closure_singleton_of_meta_countablyMetacompact

/-- A D-space of countable extent is Lindelöf. -/
theorem lindelof_dSpace (h : VanDouwenDSpace X) : LindelofSpace X :=
  Classical.byContradiction (ForbiddenTriples.k5_1 X extent_of_weak h)

/-- Saturate the stages to cover points specialising to closed points. -/
theorem sigma_of_closed_points [LindelofSpace X]
    (h : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    SigmaRelative X := by
  apply sigma_of_stages
  intro x
  obtain ⟨p, hp, hc⟩ := h x
  exact ⟨p, hp, by rw [hc.closure_eq]; exact isCompact_singleton⟩

/-- A D-space has a closed point in each nonempty closed set. -/
theorem sigma_dSpace (h : VanDouwenDSpace X) : SigmaRelative X := by
  have : LindelofSpace X := lindelof_dSpace h
  exact sigma_of_closed_points (ClosureCriteria.dSpace h).pts

/-- Every point specialises to a closed point in a T₁⁄₂ space. -/
theorem sigma_tHalf [LindelofSpace X] (h : THalfSpace X) : SigmaRelative X :=
  sigma_of_closed_points h.closedPoint

end TopologyByExample.OnePointTests
