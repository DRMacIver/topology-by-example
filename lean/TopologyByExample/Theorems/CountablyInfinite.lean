/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Basic
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Countably infinite spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

variable {X Y : Type*}

/-- A set has cardinality aleph-null precisely when it is countable and not finite. -/
theorem cardinalityAleph0_iff_countable_not_finite :
    #X = ℵ₀ ↔ Countable X ∧ ¬ Finite X := by
  rw [le_antisymm_iff, mk_le_aleph0_iff, ← mk_lt_aleph0_iff, not_lt]

/-- A countably infinite set is countable. -/
theorem countable_of_cardinalityAleph0 (h : #X = ℵ₀) : Countable X :=
  (cardinalityAleph0_iff_countable_not_finite.mp h).1

/-- A countably infinite set cannot be finite. -/
theorem not_finite_of_cardinalityAleph0 (h : #X = ℵ₀) : ¬ Finite X :=
  (cardinalityAleph0_iff_countable_not_finite.mp h).2

/-- An infinite countable set has cardinality aleph-null. -/
theorem cardinalityAleph0_of_countable_not_finite [Countable X] (h : ¬ Finite X) : #X = ℵ₀ :=
  cardinalityAleph0_iff_countable_not_finite.mpr ⟨inferInstance, h⟩

/-- Countable infinity is invariant under homeomorphism. -/
theorem Homeomorph.cardinalityAleph0_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = ℵ₀ ↔ #Y = ℵ₀ := by
  rw [cardinalityAleph0_iff_countable_not_finite, cardinalityAleph0_iff_countable_not_finite,
    Homeomorph.countable_iff e, Homeomorph.finite_iff e]

end TopologyByExample
