/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import TopologyByExample.Theorems.Connectedness

/-!
# Unique path classes, including in the empty space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism preserves emptiness. -/
theorem Homeomorph.isEmpty_iff (e : X ≃ₜ Y) : IsEmpty X ↔ IsEmpty Y :=
  e.toEquiv.isEmpty_congr

/-- Each pair of points has exactly one path class iff the space is empty or simply connected. -/
theorem uniquePathClass_iff :
    (∀ x y : X, Nonempty (Unique (Path.Homotopic.Quotient x y))) ↔
      IsEmpty X ∨ SimplyConnectedSpace X := by
  rw [simply_connected_iff_unique_homotopic]
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨fun _ ↦ .inl h, fun _ x ↦ isEmptyElim x⟩
  · exact ⟨fun hp ↦ .inr ⟨h, hp⟩, fun hp ↦ (hp.resolve_left (not_isEmpty_iff.mpr h)).2⟩

/-- A homeomorphism preserves the unique path class condition. -/
theorem Homeomorph.uniquePathClass_iff (e : X ≃ₜ Y) :
    (IsEmpty X ∨ SimplyConnectedSpace X) ↔ (IsEmpty Y ∨ SimplyConnectedSpace Y) :=
  or_congr e.toEquiv.isEmpty_congr e.toHomotopyEquiv.simplyConnectedSpace_iff

/-- A simply connected space is nonempty. -/
theorem not_isEmpty_of_simplyConnectedSpace [SimplyConnectedSpace X] : ¬ IsEmpty X :=
  not_isEmpty_iff.mpr inferInstance

/-- A simply connected space has a unique path class for each pair of points. -/
theorem uniquePathClass_of_simplyConnectedSpace [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
  .inr inferInstance

/-- The empty space has no pairs of points. -/
theorem uniquePathClass_of_isEmpty [IsEmpty X] : IsEmpty X ∨ SimplyConnectedSpace X :=
  .inl inferInstance

/-- The nonempty case of the unique path class condition is simple connectedness. -/
theorem simplyConnectedSpace_of_uniquePathClass
    (h : IsEmpty X ∨ SimplyConnectedSpace X) (hne : ¬ IsEmpty X) : SimplyConnectedSpace X :=
  h.resolve_left hne

/-- The unique path class condition entails path preconnectedness. -/
theorem pathPreconnectedSpace_of_uniquePathClass
    (h : IsEmpty X ∨ SimplyConnectedSpace X) : PathPreconnectedSpace X := by
  rcases h with h | h <;> infer_instance

end TopologyByExample
