/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Partial
public import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Preserving the partial transversal dichotomy with an α₃ factor

First obtain infinite intersections in infinitely many rows, with the
first coordinate converging. Apply α₃ in the second coordinate to
those infinite intersections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}

/-- A partial transversal test at a pair of points, with α₃ in one factor. -/
theorem PartialAt.prod_of_three (hx : PartialAt x) (hy : Space .three Y) :
    PartialAt (x, y) := by
  intro s hs hd ht
  obtain ⟨A, ha, hm⟩ := PartialAt.capture_coordinate (x := (x, y))
    hx continuous_fst hs hd ht
  obtain ⟨C, hc, he⟩ := refine_rows (.inr rfl) hy continuous_snd hs ⟨A, hm⟩
  refine ⟨A ∩ C.val, converges_prod_inter ha he, ?_⟩
  rw [inter_eq_self_of_subset_right (show C.val ⊆ A from hc)]
  exact C.property

/-- Any α₃ factor preserves the partial dichotomy. -/
theorem PartialTransversalDichotomy.prod_of_three (hx : PartialTransversalDichotomy X)
    (hy : Space .three Y) : PartialTransversalDichotomy (X × Y) :=
  ⟨fun p ↦ (hx.out p.1).prod_of_three hy⟩

/-- A nonempty α₃ factor preserves and reflects the partial dichotomy. -/
theorem partial_prod_iff_of_three [Nonempty Y] (hy : Space .three Y) :
    PartialTransversalDichotomy (X × Y) ↔ PartialTransversalDichotomy X :=
  ⟨fun h ↦ h.of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    fun h ↦ h.prod_of_three hy⟩

end TopologyByExample.Alpha
