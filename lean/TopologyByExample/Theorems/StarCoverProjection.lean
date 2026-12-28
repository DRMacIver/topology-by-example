/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverImages
import Mathlib.Tactic.TypeStar

/-!
# Reflection of star covering properties by products and powers

The projection maps onto nonempty factors preserve each form of star covering.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

/-- Both factors of a nonempty product inherit point selections. -/
theorem PointStar.factors [Nonempty X] [Nonempty Y] :
    (PointStar b (X × Y) → PointStar b X) ∧ (PointStar b (X × Y) → PointStar b Y) :=
  ⟨fun h ↦ h.image continuous_fst Prod.fst_surjective,
    fun h ↦ h.image continuous_snd Prod.snd_surjective⟩

/-- Both factors of a nonempty product inherit family selections. -/
theorem FamilyStar.factors [Nonempty X] [Nonempty Y] :
    (FamilyStar b (X × Y) → FamilyStar b X) ∧ (FamilyStar b (X × Y) → FamilyStar b Y) :=
  ⟨fun h ↦ h.image continuous_fst Prod.fst_surjective,
    fun h ↦ h.image continuous_snd Prod.snd_surjective⟩

/-- Evaluation at zero preserves the point selection condition. -/
theorem PointStar.of_power (h : PointStar b (ℕ → X)) : PointStar b X :=
  h.image (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- Evaluation at zero preserves the family selection condition. -/
theorem FamilyStar.of_power (h : FamilyStar b (ℕ → X)) : FamilyStar b X :=
  h.image (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩

end TopologyByExample.StarCover
