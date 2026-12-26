/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CoverSelection

/-!
# Coordinates, evaluation and the Kolmogorov quotient

Projections and evaluations are continuous surjections when the remaining factor
or the domain is nonempty. The Kolmogorov quotient is also inducing, so the
cover properties are equivalent on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nonempty second factor makes projection onto the first surjective. -/
theorem Hurewicz.factor [Nonempty Y] (h : Hurewicz (X × Y)) : Hurewicz X :=
  h.image continuous_fst fun x ↦ ⟨(x, Classical.arbitrary Y), rfl⟩

/-- A factor of a nonempty product inherits Hurewicz selection in finite powers. -/
theorem OmegaHurewicz.factor [Nonempty Y] (h : OmegaHurewicz (X × Y)) : OmegaHurewicz X :=
  h.image continuous_fst fun x ↦ ⟨(x, Classical.arbitrary Y), rfl⟩

/-- A factor of a nonempty product of spaces inherits the γ property. -/
theorem OmegaGamma.factor [Nonempty Y] (h : OmegaGamma (X × Y)) : OmegaGamma X :=
  h.of_surjective continuous_fst fun x ↦ ⟨(x, Classical.arbitrary Y), rfl⟩

/-- A factor of a nonempty product of spaces inherits the δ property. -/
theorem GerlitsNagyDelta.factor [Nonempty Y] (h : GerlitsNagyDelta (X × Y)) :
    GerlitsNagyDelta X :=
  h.image continuous_fst fun x ↦ ⟨(x, Classical.arbitrary Y), rfl⟩

/-- Evaluation reflects Hurewicz selection to the target. -/
theorem Hurewicz.target [Nonempty X] (h : Hurewicz (PointwiseFunctionSpace X Y)) :
    Hurewicz Y :=
  h.image (PointwiseFunctionSpace.continuous_eval (Classical.arbitrary X))
    fun y ↦ ⟨⟨ContinuousMap.const X y⟩, rfl⟩

/-- Evaluation reflects Hurewicz selection in all finite powers to the target. -/
theorem OmegaHurewicz.target [Nonempty X] (h : OmegaHurewicz (PointwiseFunctionSpace X Y)) :
    OmegaHurewicz Y :=
  h.image (PointwiseFunctionSpace.continuous_eval (Classical.arbitrary X))
    fun y ↦ ⟨⟨ContinuousMap.const X y⟩, rfl⟩

/-- Evaluation reflects the γ property to the target. -/
theorem OmegaGamma.target [Nonempty X] (h : OmegaGamma (PointwiseFunctionSpace X Y)) :
    OmegaGamma Y :=
  h.of_surjective (PointwiseFunctionSpace.continuous_eval (Classical.arbitrary X))
    fun y ↦ ⟨⟨ContinuousMap.const X y⟩, rfl⟩

/-- Evaluation reflects the δ property to the target. -/
theorem GerlitsNagyDelta.target [Nonempty X]
    (h : GerlitsNagyDelta (PointwiseFunctionSpace X Y)) : GerlitsNagyDelta Y :=
  h.image (PointwiseFunctionSpace.continuous_eval (Classical.arbitrary X))
    fun y ↦ ⟨⟨ContinuousMap.const X y⟩, rfl⟩

/-- Evaluating at zero reflects the γ property from a countable power. -/
theorem OmegaGamma.of_countable_power (h : OmegaGamma (ℕ → X)) : OmegaGamma X :=
  h.of_surjective (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- Evaluating at zero reflects the δ property from a countable power. -/
theorem GerlitsNagyDelta.of_countable_power (h : GerlitsNagyDelta (ℕ → X)) :
    GerlitsNagyDelta X :=
  h.image (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩

open SeparationQuotient

/-- The Kolmogorov quotient preserves and reflects Hurewicz selection. -/
theorem Hurewicz.quotient_iff : Hurewicz (SeparationQuotient X) ↔ Hurewicz X :=
  ⟨fun h ↦ h.of_isInducing isInducing_mk (by rw [surjective_mk.range_eq]; exact isClosed_univ),
    fun h ↦ h.image isInducing_mk.continuous surjective_mk⟩

/-- The quotient preserves and reflects Hurewicz selection in all finite powers. -/
theorem OmegaHurewicz.quotient_iff :
    OmegaHurewicz (SeparationQuotient X) ↔ OmegaHurewicz X :=
  ⟨fun h ↦ h.of_isInducing isInducing_mk (by rw [surjective_mk.range_eq]; exact isClosed_univ),
    fun h ↦ h.image isInducing_mk.continuous surjective_mk⟩

/-- The Kolmogorov quotient preserves and reflects the γ property. -/
theorem OmegaGamma.quotient_iff : OmegaGamma (SeparationQuotient X) ↔ OmegaGamma X :=
  ⟨fun h ↦ h.of_isInducing isInducing_mk (by rw [surjective_mk.range_eq]; exact isClosed_univ),
    fun h ↦ h.of_surjective isInducing_mk.continuous surjective_mk⟩

/-- The Kolmogorov quotient preserves and reflects the δ property. -/
theorem GerlitsNagyDelta.quotient_iff :
    GerlitsNagyDelta (SeparationQuotient X) ↔ GerlitsNagyDelta X :=
  ⟨fun h ↦ h.of_isInducing isInducing_mk (by rw [surjective_mk.range_eq]; exact isClosed_univ),
    fun h ↦ h.image isInducing_mk.continuous surjective_mk⟩

end TopologyByExample.SelectionPrinciples
