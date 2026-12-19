/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.MetaLindelofPoints

/-!
# Adherence to open expansions of a family

The closed set where every open expansion of each term accumulates
controls refinements of open covers on compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TailDimension

variable {X ι : Type*} [TopologicalSpace X]

/-- The points adhering to every open set containing some member of the family. -/
@[expose] def Core (D : ι → Set X) : Set X :=
  {x | ∀ n, ∀ V : Set X, IsOpen V → D n ⊆ V → x ∈ closure V}

/-- The core is closed, as an intersection of closures. -/
theorem isClosed_core (D : ι → Set X) : IsClosed (Core D) := by
  have he : Core D = ⋂ n, ⋂ V : Set X, ⋂ (_ : IsOpen V), ⋂ (_ : D n ⊆ V), closure V := by
    ext x
    simp only [Core, mem_ofPred_eq, mem_iInter]
  rw [he]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure

end TopologyByExample.TailDimension
