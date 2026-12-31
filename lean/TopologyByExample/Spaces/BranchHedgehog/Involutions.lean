/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.MovingSupport
public import TopologyByExample.Spaces.BranchHedgehog.MovingTests
public import TopologyByExample.Spaces.BranchHedgehog.ExchangeInjection

/-!
# Involutions near the identity with few passing tests

Send the moving support injectively into a sufficiently late
tail of the zero branch and exchange it with its image. These
involutions can approach the identity but move a point of
almost every compact test out of the fixed open window.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Binary

/-- The compact-open topology on the homeomorphism group. -/
local instance involutionsTopology : TopologicalSpace (Space ≃ₜ Space) :=
  compactOpenHomeoTopology Space

/-- Involutions sending a point of all but finitely many marked tests
outside the window. -/
def exchanges : Set (Space ≃ₜ Space) := {f | Involutive (f : Space → Space) ∧
  {r : Code | MapsTo f (markedTest r) window}.Finite}

theorem closure_exchanges : Homeomorph.refl Space ∈ closure exchanges := by
  rw [mem_closure_iff_nhds]
  intro W hw
  obtain ⟨K, hk, V, hv, ht⟩ := moving_tests hw
  obtain ⟨D⟩ := moving_support hk hv
  obtain ⟨N, hn⟩ := eventually_atTop.mp (late_arms full_zero hk hv)
  let e (w) := cut zeroBranch (N + number w)
  have hi : Injective e := fun _ _ h ↦ number_injective
    (Nat.add_left_cancel (cut_injective zeroBranch h))
  have hd (w) (_ : w ∈ D.arms) : e w ∉ D.arms :=
    fun h ↦ D.separate _ h (mem_range_self _)
  obtain ⟨p, hp, he, hm⟩ := exchange_injection hi hd
  have hc : Controlled p := by
    refine ⟨insert zeroBranch (parameter '' D.codes), (D.finite.image _).insert _,
      fun w hw ↦ ?_⟩
    rcases hm w hw with hx | ⟨v, -, rfl⟩
    · obtain ⟨r, hr, h⟩ := D.visible w hx
      exact ⟨_, mem_insert_of_mem _ (mem_image_of_mem parameter hr), h⟩
    exact ⟨_, mem_insert _ _, full_zero _⟩
  let f := armInvolution hp hc
  refine ⟨f, ht p hp hc ?_, ?_, D.finite.subset ?_⟩
  · intro w hw
    rcases hm w hw with hx | ⟨v, -, rfl⟩
    · exact D.small w hx
    exact hn _ (Nat.le_add_right N _)
  · intro x
    exact f.left_inv x
  intro r hr
  by_contra h
  obtain ⟨w, hw, hx⟩ := D.hits r h
  have hh : armInvolution hp hc (arm w 1) ∈ window := hr hx
  rw [involution_arm, he w hw] at hh
  exact excluded _ hh

/-- The marked tests are compact subsets of one open set, and the identity is in the closure
of the involutions passing only finitely many of them. -/
theorem involution_tests :
    (∀ r, IsCompact (markedTest r) ∧ markedTest r ⊆ window) ∧ IsOpen window ∧
      Homeomorph.refl Space ∈ closure exchanges :=
  ⟨fun r ↦ ⟨compact_marked r, marked_in_window r⟩, open_window, closure_exchanges⟩

end Binary

end TopologyByExample.BranchHedgehog
