/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Tactic.TypeStar

/-!
# Ultraconnected spaces have one-point star selections

Any two singletons have intersecting closures, so they belong to
a common member of any open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every point of an ultraconnected space has full star in each open cover. -/
theorem star_singleton_of_ultraconnected [UltraconnectedSpace X] (p : X)
    {𝒰 : Set (Set X)} (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
    star {p} 𝒰 = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p x
  obtain ⟨U, hu, hm⟩ := covered hc z
  obtain ⟨_, hp, rfl⟩ := mem_closure_iff.mp hz U (ho _ hu) hm
  obtain ⟨_, hx, rfl⟩ := mem_closure_iff.mp hz' U (ho _ hu) hm
  exact mem_star.mpr ⟨_, hu, hx, _, rfl, hp⟩

/-- Every ultraconnected space is strongly star-compact. -/
theorem StronglyStarCompact.of_ultraconnected [UltraconnectedSpace X] :
    StronglyStarCompact X := by
  intro 𝒰 ho hc
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨∅, finite_empty, eq_univ_of_forall isEmptyElim⟩
  | inr h =>
    obtain ⟨p⟩ := h
    exact ⟨{p}, finite_singleton _, star_singleton_of_ultraconnected p ho hc⟩

end TopologyByExample.StarCover
