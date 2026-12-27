/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.Classification

/-!
# Products and projections of Fréchet spaces

For an infinite-dimensional first factor, the density bound that
characterizes absorption also characterizes when the projection can be
approximated by homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open Cardinal

/-- Change both models in a homeomorphism problem. -/
theorem nonempty_homeomorph_congr {A B C D : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [TopologicalSpace C] [TopologicalSpace D] (a : A ≃ₜ B) (b : C ≃ₜ D) :
    Nonempty (A ≃ₜ C) ↔ Nonempty (B ≃ₜ D) :=
  ⟨fun ⟨e⟩ ↦ ⟨(a.symm.trans e).trans b⟩, fun ⟨e⟩ ↦ ⟨(a.trans e).trans b.symm⟩⟩

variable {X : Type u} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X]
variable {Y : Type v} [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y]
  [IsTopologicalAddGroup Y] [ContinuousSMul ℝ Y] [LocallyConvexSpace ℝ Y]
  [IsCompletelyMetrizableSpace Y]

/-- Positive countable powers of an infinite-dimensional real Fréchet
space preserve its homeomorphism type. -/
theorem frechet_homeomorph_power (hx : ¬ FiniteDimensional ℝ X)
    (I : Type*) [Countable I] [Nonempty I] : Nonempty ((I → X) ≃ₜ X) := by
  obtain ⟨E, _, _, _, hi, ⟨e⟩⟩ := infinite_banach_model hx
  exact (nonempty_homeomorph_congr (Homeomorph.piCongrRight fun _ ↦ e) e).mpr
    (banach_homeomorph_power hi I)

theorem frechet_near_fst_self (hx : ¬ FiniteDimensional ℝ X) :
    IsNearHomeomorphism (@Prod.fst X X) :=
  near_fst_self_of_sequences (frechet_homeomorph_power hx ℕ).some.symm

/-- Absorption of any Fréchet factor is decided by density. -/
theorem frechet_homeomorph_prod_iff (hx : ¬ FiniteDimensional ℝ X) :
    Nonempty ((X × Y) ≃ₜ X) ↔ lift.{u} (density Y) ≤ lift.{v} (density X) := by
  obtain ⟨E, _, _, _, hi, ⟨a⟩⟩ := infinite_banach_model hx
  obtain ⟨F, _, _, _, ⟨b⟩⟩ := frechet_banach_model Y
  rw [nonempty_homeomorph_congr (a.prodCongr b) a, banach_homeomorph_prod_iff hi,
    density_homeomorph a, density_homeomorph b]

/-- Approximation with arbitrary variable precision holds under the
same density bound as absorption. -/
theorem frechet_near_fst_iff (hx : ¬ FiniteDimensional ℝ X) :
    IsNearHomeomorphism (@Prod.fst X Y) ↔ lift.{u} (density Y) ≤ lift.{v} (density X) := by
  rw [← frechet_homeomorph_prod_iff hx]
  constructor
  · intro h
    obtain ⟨e, -⟩ := h univ isOpen_univ fun _ ↦ mem_univ _
    exact ⟨e⟩
  rintro ⟨e⟩
  let := metrizableSpaceMetric X
  exact (frechet_near_fst_self hx).fst_of_absorbs e

theorem frechet_homeomorph_square (hx : ¬ FiniteDimensional ℝ X) :
    Nonempty ((X × X) ≃ₜ X) :=
  (frechet_homeomorph_prod_iff hx).mpr le_rfl

end TopologyByExample.Banach
