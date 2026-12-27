/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionCardinals
public import TopologyByExample.Spaces.ThinDeletionNoGDelta
public import TopologyByExample.Spaces.ThinDeletionNodec

/-!
# The continuum threshold

Over any uncountable Polish space four conditions detect
whether the deletion bound has reached the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [Uncountable X]
  {κ : Cardinal.{0}}

theorem all_discrete_bound :
    (∃ D : Set (Space X κ), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) ↔ 𝔠 ≤ κ :=
  ⟨fun h ↦ le_of_not_gt fun hn ↦ discrete_below hn h, discrete_full⟩

theorem consequences :
    (CountablyTightSpace (Space X κ) ↔ 𝔠 ≤ κ) ∧
    (NodecSpace (Space X κ) ↔ 𝔠 ≤ κ) ∧
    (GDeltaSpace (Space X κ) ↔ 𝔠 ≤ κ) ∧
    ((∃ D : Set (Space X κ), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) ↔ 𝔠 ≤ κ) :=
  ⟨tightness_bound, nodec_bound, gdelta_bound, all_discrete_bound⟩

theorem at_aleph_one :
    (CountablyTightSpace (Space X ℵ₁) ↔ (𝔠 : Cardinal.{0}) = ℵ₁) ∧
    (NodecSpace (Space X ℵ₁) ↔ (𝔠 : Cardinal.{0}) = ℵ₁) ∧
    (GDeltaSpace (Space X ℵ₁) ↔ (𝔠 : Cardinal.{0}) = ℵ₁) ∧
    ((∃ D : Set (Space X ℵ₁), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) ↔ (𝔠 : Cardinal.{0}) = ℵ₁) := by
  have h : (𝔠 : Cardinal.{0}) ≤ ℵ₁ ↔ (𝔠 : Cardinal.{0}) = ℵ₁ :=
    ⟨fun h ↦ h.antisymm aleph_one_le_continuum, fun h ↦ h.le⟩
  exact ⟨tightness_bound.trans h, nodec_bound.trans h, gdelta_bound.trans h,
    all_discrete_bound.trans h⟩

end TopologyByExample.ThinDeletion
