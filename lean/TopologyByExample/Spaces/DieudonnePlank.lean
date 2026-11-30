/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.DeletedProduct

/-!
# The Dieudonné plank

The *Dieudonné plank* is the product of the fortissimo space on an uncountable set (here `ℝ`)
with the ordinal space `ω + 1`, modelled as `Set.Iio (ω + 1)`. Its *corner* is the pair of the new
point of the fortissimo space and `ω`. Removing the corner leaves an open subspace that is not
normal, by the general argument for deleted products
(`TopologyByExample.not_normalSpace_compl_singleton_prod`); hence the plank is not completely
normal.

## Main statements

* `TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace`: the plank without its
  corner is open and not normal.
* `TopologyByExample.DieudonnePlank.not_completelyNormalSpace`: the plank is not completely normal.

## Tags

Dieudonné plank, fortissimo space, completely normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint
open scoped Ordinal

namespace TopologyByExample

namespace OrdinalSpace

/-- The point `ω` of the ordinal space `ω + 1 = Set.Iio (ω + 1)`. -/
noncomputable def omegaPoint : Set.Iio (ω + 1 : Ordinal.{0}) :=
  ⟨ω, OrdinalSpace.omega0_lt_omega0_add_one⟩

/-- In the ordinal space `ω + 1`, the natural numbers form an injective sequence of points other
than `ω` converging to `ω`. -/
theorem exists_injective_tendsto_omegaPoint :
    ∃ y : ℕ → Set.Iio (ω + 1 : Ordinal.{0}), y.Injective ∧ (∀ n, y n ≠ omegaPoint) ∧
      Tendsto y atTop (𝓝 omegaPoint) := by
  have hq : TychonoffPlank.natHomeomorphIio ∞ = omegaPoint :=
    Subtype.ext TychonoffPlank.natHomeomorphIio_infty
  refine ⟨fun n ↦ TychonoffPlank.natHomeomorphIio n,
    TychonoffPlank.natHomeomorphIio.injective.comp coe_injective, fun n h ↦ ?_, ?_⟩
  · exact coe_ne_infty n (TychonoffPlank.natHomeomorphIio.injective (h.trans hq.symm))
  · rw [← hq]
    exact (TychonoffPlank.natHomeomorphIio.continuous.tendsto ∞).comp
      TychonoffPlank.tendsto_coe_nat_infty

end OrdinalSpace

namespace DieudonnePlank

/-- The corner of the Dieudonné plank: the new point of the fortissimo space, and `ω`. -/
noncomputable def corner : Fortissimo ℝ × Set.Iio (ω + 1 : Ordinal.{0}) :=
  (Fortissimo.point, OrdinalSpace.omegaPoint)

/-- **The deleted Dieudonné plank is an open subspace of the plank that is not normal.** The plank
without its corner is open, as the complement of a point of a Hausdorff space, and not normal: the
right edge and the top edge cannot be separated. -/
theorem isOpen_deleted_and_not_normalSpace :
    IsOpen ({corner}ᶜ : Set (Fortissimo ℝ × Set.Iio (ω + 1 : Ordinal.{0}))) ∧
      ¬NormalSpace ({corner}ᶜ : Set (Fortissimo ℝ × Set.Iio (ω + 1 : Ordinal.{0}))) := by
  refine ⟨isClosed_singleton.isOpen_compl, ?_⟩
  obtain ⟨y, -, hyq, hy⟩ := OrdinalSpace.exists_injective_tendsto_omegaPoint
  exact not_normalSpace_compl_singleton_prod Fortissimo.exists_ne_point_forall_mem hyq hy

/-- **The Dieudonné plank is not completely normal**: its subspace without the corner is not
normal. -/
theorem not_completelyNormalSpace :
    ¬CompletelyNormalSpace (Fortissimo ℝ × Set.Iio (ω + 1 : Ordinal.{0})) := fun _ ↦
  isOpen_deleted_and_not_normalSpace.2
    Topology.IsInducing.subtypeVal.completelyNormalSpace.toNormalSpace

end DieudonnePlank

end TopologyByExample
