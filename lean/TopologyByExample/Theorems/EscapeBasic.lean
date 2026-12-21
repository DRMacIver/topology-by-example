/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DimensionSheets

/-!
# Local bounds on closures of images

The derivative retains points where every neighbourhood has image closure
meeting each of a sequence of closed sets. The neighbourhoods belong to the
source, so a countable basis there suffices even for a large target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Escape

variable {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]

/-- Points of a set near which there is no bound for the image closure. -/
@[expose] def bad (f : M → X) (D : ℕ → Set X) (H : Set M) : Set M :=
  {t | t ∈ H ∧ ∀ O : Set M, IsOpen O → t ∈ O → ∀ n, (closure (f '' (H ∩ O)) ∩ D n).Nonempty}

/-- The derivative of a closed set is closed. -/
theorem closed_bad {f : M → X} {D : ℕ → Set X} {H : Set M} (hc : IsClosed H) :
    IsClosed (bad f D H) := by
  refine isClosed_of_closure_subset fun t ht ↦
    ⟨closure_minimal (show bad f D H ⊆ H from fun _ h ↦ h.1) hc ht, fun O ho hO n ↦ ?_⟩
  obtain ⟨s, hs, h⟩ := mem_closure_iff.mp ht O ho hO
  exact h.2 O ho hs n

end TopologyByExample.Escape
