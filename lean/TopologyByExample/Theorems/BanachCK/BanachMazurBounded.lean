/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachMazurC0
public import TopologyByExample.Theorems.BanachCK.StoneCech

/-!
# Isometric universality of bounded continuous functions

A space of bounded real continuous functions contains every separable
real normed space linearly and isometrically exactly when the Stone–Čech
compactification is nonscattered. The coefficient space in the sufficient
condition can be any nonzero real normed space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace
open scoped BoundedContinuousFunction

namespace TopologyByExample.BanachCK

variable {X : Type*} [TopologicalSpace X]

/-- A nonscattered Stone–Čech compactification gives isometric embeddings
into the bounded continuous functions with nonzero coefficients. -/
theorem nonempty_linearIsometry_bounded_of_not_scattered (h : ¬ ScatteredSpace (StoneCech X))
    (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [Nontrivial F] :
    Nonempty (E →ₗᵢ[ℝ] (X →ᵇ F)) := by
  obtain ⟨T⟩ := nonempty_vector_linearIsometry_of_not_scattered h E F
  exact ⟨stoneCechRestriction.comp T⟩

/-- The interval function space as a test for bounded functions. -/
theorem nonempty_linearIsometry_interval_bounded_iff :
    Nonempty (C(unitInterval, ℝ) →ₗᵢ[ℝ] (X →ᵇ ℝ)) ↔ ¬ ScatteredSpace (StoneCech X) := by
  refine ⟨fun ⟨T⟩ ↦ ?_, fun h ↦ nonempty_linearIsometry_bounded_of_not_scattered h _ _⟩
  exact nonempty_linearIsometry_interval_iff.mp ⟨stoneCechEquiv.symm.toLinearIsometry.comp T⟩

/-- Characterization of the isometrically universal bounded continuous function spaces. -/
theorem universal_bounded_iff_not_scattered :
    (∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E],
      Nonempty (E →ₗᵢ[ℝ] (X →ᵇ ℝ))) ↔ ¬ ScatteredSpace (StoneCech X) :=
  ⟨fun h ↦ nonempty_linearIsometry_interval_bounded_iff.mp (h _),
    fun h _ _ _ _ ↦ nonempty_linearIsometry_bounded_of_not_scattered h _ _⟩

end TopologyByExample.BanachCK
