/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TwoPoleDensity
public import TopologyByExample.Operators.DecoratedSuspension
public import TopologyByExample.Theorems.ClosureIntersections

/-!
# Superconnected suspensions

When the original space is nonempty, every adjoined point belongs
to the closure of every nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [Nonempty X]

/-- Both poles belong to the closure of every nonempty open set. -/
theorem TwoPoleExtension.superconnected : SuperconnectedSpace (TwoPoleExtension X) := by
  refine ⟨fun S _ _ h ↦ ⟨pole false, fun U hu ↦ ?_⟩⟩
  have hd : Dense (range (base : X → TwoPoleExtension X)) := dense_base
  obtain ⟨_, hm, x, rfl⟩ := hd.inter_open_nonempty _ (h U hu).1 (h U hu).2
  exact (specializes_pole x false).mem_closed isClosed_closure (subset_closure hm)

/-- The ordinal sum of a nonempty space with any nonempty preorder
has a common point of closure for its nonempty open sets. -/
theorem OrdinalSumLeft.superconnected {P : Type*} [Preorder P] [Nonempty P] :
    SuperconnectedSpace (OrdinalSumLeft P X) := by
  obtain ⟨p⟩ := ‹Nonempty P›
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨fun S _ _ h ↦ ⟨top p, fun U hu ↦ ?_⟩⟩
  obtain ⟨ho, (y | q), hy⟩ := h U hu
  · exact (base_specializes_top y p).mem_closed isClosed_closure (subset_closure hy)
  · exact (base_specializes_top x p).mem_closed isClosed_closure
      (subset_closure (ho.2.2 q hy x))

end TopologyByExample
