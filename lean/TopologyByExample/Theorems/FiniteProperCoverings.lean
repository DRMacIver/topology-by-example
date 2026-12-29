/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.LocalAtTarget
import Mathlib.Tactic.Choose
import Mathlib.Tactic.TypeStar

/-!
# Coverings with finite fibres

Over a trivializing open set the covering is projection away from a finite
space, hence closed. Closedness can be checked on this cover of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A covering with finite fibres is proper. The number of sheets may vary. -/
theorem IsCoveringMap.isProperMap_of_finite_fibers (hf : IsCoveringMap f)
    (h : ∀ y, (f ⁻¹' {y}).Finite) : IsProperMap f := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨hf.continuous, ?_, fun y ↦ (h y).isCompact⟩
  choose U hy ho _ e he using fun y ↦ (hf y).2
  have hc : ⋃ y, U y = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hy y⟩
  refine (IsOpenCover.of_sets ho hc).isClosedMap_iff_restrictPreimage.mpr fun y ↦ ?_
  have : Finite (f ⁻¹' {y}) := h y
  have heq : (U y).restrictPreimage f = Prod.fst ∘ e y :=
    funext fun x ↦ Subtype.ext (he y x).symm
  change IsClosedMap ((U y).restrictPreimage f)
  rw [heq]
  exact isClosedMap_fst_of_compactSpace.comp (e y).isClosedMap

/-- In a quotient covering by a finite group every fibre is finite. -/
theorem IsQuotientCoveringMap.isProperMap_of_finite {G : Type*} [Group G] [Finite G]
    [MulAction G X] (hf : IsQuotientCoveringMap f G) : IsProperMap f := by
  refine hf.isCoveringMap.isProperMap_of_finite_fibers fun y ↦ ?_
  obtain ⟨x, hx⟩ := hf.surjective y
  exact Finite.of_injective _ (hf.fiberEquivGroup ⟨x, hx⟩).injective
