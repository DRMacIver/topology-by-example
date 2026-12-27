/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraTrace
public import TopologyByExample.Spaces.LeftExtraSymmetry
public import TopologyByExample.Theorems.LeafBundle006

/-!
# The reflected trace in the square of a deletion line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

open CoverGames

variable {I : Rule}

/-- The closed trace paired with its reflection about one half. -/
def graph (I : Rule) : Set (Line I × Line I) :=
  {p | p.1.val ∈ trace ∧ p.2.val = 1 - p.1.val}

theorem square_obstruction (h : TraceSmall I) :
    IsClosed (graph I) ∧ IsDiscrete (graph I) ∧ ¬(graph I).Countable := by
  have he : IsClosed (graph I) :=
    (compact_trace.isClosed.preimage (continuous_val.comp continuous_fst)).inter
      (isClosed_eq (continuous_val.comp continuous_snd)
        (continuous_const.sub (continuous_val.comp continuous_fst)))
  refine ⟨he, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, ?_⟩
  · rintro ⟨x, y⟩ hp
    obtain ⟨hx, hy⟩ := hp
    change y.val = 1 - x.val at hy
    obtain ⟨U, hu, hx', hU⟩ := left_cut_of_small compact_trace.isClosed h (x := x) hx
    obtain ⟨V, hv, hy', hV⟩ := left_cut_of_small compact_trace.isClosed h (x := y)
      (by rw [hy]; exact reflection hx)
    refine ⟨U ×ˢ V, hu.prod hv, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨⟨hx', hy'⟩, hx, hy⟩)⟩
    rintro ⟨a, b⟩ ⟨⟨ha, hb⟩, ha', hb'⟩
    change b.val = 1 - a.val at hb'
    have h₁ := hU a ha ha'
    have h₂ := hV b hb (by rw [hb']; exact reflection ha')
    exact mem_singleton_iff.mpr (Prod.ext (Line.ext (by dsimp; linarith))
      (Line.ext (by dsimp; linarith)))
  · intro hc
    apply uncountable
    apply (hc.image (fun p : Line I × Line I ↦ p.1.val)).mono
    intro x hx
    exact ⟨(⟨x⟩, ⟨1 - x⟩), ⟨hx, rfl⟩, rfl⟩

theorem not_omega (h : TraceSmall I) : ¬CountableSubcover .omega (Line I) := by
  intro ho
  have := MengerMore.lindelof_square ho
  obtain ⟨hc, hd, hu⟩ := square_obstruction h
  exact hu (hc.isLindelof.countable_of_isDiscrete hd)

end TopologyByExample.LeftDeletion.Line
