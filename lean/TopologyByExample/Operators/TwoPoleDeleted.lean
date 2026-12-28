/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TwoPoleDensity
public import TopologyByExample.Theorems.LindelofDeleted

/-!
# Deleted square of a two-pole extension

The two ordered pairs of distinct poles suffice to test any
open cover of the deleted square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TwoPoleExtension

variable {X : Type*} [TopologicalSpace X]

private theorem to_poles {x y : TwoPoleExtension X} (h : x ≠ y) :
    ∃ b : Bool, (x, y) ⤳ (pole b, pole (!b)) := by
  rcases x with x | a <;> rcases y with y | b
  · exact ⟨true, (specializes_pole x true).prod (specializes_pole y false)⟩
  · exact ⟨!b, (specializes_pole x _).prod (by rw [Bool.not_not])⟩
  · exact ⟨a, (specializes_refl _).prod (specializes_pole y _)⟩
  refine ⟨a, (specializes_refl _).prod ?_⟩
  cases a <;> cases b <;> first | exact (specializes_refl _) | exact (h rfl).elim

/-- The deleted square is compact for arbitrary input. -/
theorem compact_deleted : IsCompact (diagonal (TwoPoleExtension X))ᶜ := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  have hv (b : Bool) : ∃ i, (pole b, pole (!b)) ∈ U i := by
    apply mem_iUnion.mp
    apply hc
    change (pole b : TwoPoleExtension X) ≠ pole (!b)
    cases b <;> simp
  choose i hi using hv
  refine ⟨Finset.univ.image i, ?_⟩
  rintro ⟨x, y⟩ h
  obtain ⟨b, hb⟩ := to_poles (show x ≠ y from h)
  exact mem_iUnion₂.mpr ⟨i b, Finset.mem_image_of_mem _ (Finset.mem_univ b),
    hb.mem_open (ho (i b)) (hi b)⟩

/-- Every two-pole extension has a Lindelöf deleted square. -/
theorem lindelofDeletedSquare : LindelofDeletedSquare (TwoPoleExtension X) :=
  compact_deleted.isLindelof

end TopologyByExample.TwoPoleExtension
