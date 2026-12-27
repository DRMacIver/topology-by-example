/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceBasic
public import TopologyByExample.Spaces.EscapingTraceComplete
public import Mathlib.Topology.Separation.Regular

/-!
# Open covers avoiding the escaping ultrafilters

Complete developments yield countably many open covers so that
each escaping ultrafilter misses a whole cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Filter

variable {X : Type} [TopologicalSpace X] (M : Data X)

/-- Countably many open covers, chosen by centres, suffice to avoid every
ultrafilter giving rise to an extra point. -/
def Avoidance : Prop :=
  ∃ V : ℕ → X → Set X, (∀ n x, IsOpen (V n x) ∧ x ∈ V n x) ∧
    ∀ a : Subtype M.Escapes, ∃ n, ∀ x, V n x ∉ M.point a.val

theorem avoids_of_complete [RegularSpace X] {G : ℕ → Set (Set X)}
    (h : IsCompleteDevelopment G) : M.Avoidance := by
  have aux (n : ℕ) (x : X) :
      ∃ V, (IsOpen V ∧ x ∈ V) ∧ ∃ U ∈ G n, closure V ⊆ U := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp
      (show x ∈ ⋃₀ G n by rw [(h.covers n).2]; exact mem_univ _)
    obtain ⟨V, hv, hp, hs⟩ := M.core.basis.exists_closure_subset
      (((h.covers n).1 U hu).mem_nhds hx)
    exact ⟨V, ⟨M.core.basis.isOpen hv, hp⟩, U, hu, hs⟩
  choose V hv hs using aux
  refine ⟨V, hv, fun a ↦ ?_⟩
  by_contra! hn
  apply a.property.2
  refine h.converges _ fun n ↦ ?_
  obtain ⟨x, hx⟩ := hn n
  exact ⟨V n x, hx, hs n x⟩

end TopologyByExample.EscapingTraces.Data
