/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalOrder
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Closed points and dispersion sets from a small diagonal

The points outside the countable support of specialization
are closed, and in an Alexandrov space they are isolated as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

/-- In an uncountable space there is a point outside the support. -/
theorem hasClosedPoint (h : SmallDiagonal X) (hu : ¬ Countable X) : HasClosedPoint X := by
  obtain ⟨A, hc, hs⟩ := h.countable_support
  obtain ⟨x, hx⟩ := Set.nonempty_compl.mpr (show A ≠ univ from fun he ↦
    hu (countable_univ_iff.mp (he ▸ hc)))
  refine ⟨x, isClosed_of_closure_subset fun y hy ↦ ?_⟩
  exact Eq.symm (by_contra fun hn ↦ hx (hs x y hn (specializes_iff_mem_closure.mpr hy)).1)

/-- Deleting the countably many exceptional points leaves a discrete space. -/
theorem countableDispersion [AlexandrovDiscrete X] (h : SmallDiagonal X) :
    HasCountableDispersionSet X := by
  obtain ⟨A, hc, -, hs⟩ := h.countable_open
  have hd : IsDiscrete Aᶜ := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, hs x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have := isDiscrete_iff_discreteTopology.mp hd
  exact ⟨A, hc, totallyDisconnectedSpace_subtype_iff.mp inferInstance⟩

end TopologyByExample.SmallDiagonal
