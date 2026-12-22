/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ForkGroup

/-!
# Finite point closures and products with a finite space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- In an Alexandrov space with finite point closures, adjoining a finite product
factor preserves the hypotheses for continuity of the compact-open group operations. -/
theorem compactOpen_prod_of_finite_point_closures {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [AlexandrovDiscrete X] [Finite Y]
    (h : ∀ x : X, (closure {x}).Finite) : CompactOpenHomeoGroup (X × Y) := by
  apply compactOpen_of_finite_point_closures
  rintro ⟨x, y⟩
  apply ((h x).prod (finite_univ (α := Y))).subset
  exact closure_minimal (singleton_subset_iff.mpr ⟨subset_closure (mem_singleton _), mem_univ _⟩)
    (isClosed_closure.prod isClosed_univ)

end TopologyByExample
