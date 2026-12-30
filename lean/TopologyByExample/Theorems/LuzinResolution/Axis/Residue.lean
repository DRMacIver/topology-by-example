/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Survivors

/-!
# The residual set is closed on the axis

Along every finite branch, a point in the closure of the
residual set must remain strictly inside a surviving interval.
Thus it cannot lie in any of the closed gaps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Gaps

variable {E : Set ℝ} (h : Throughout E)

private theorem children (s : Span E) :
    closure (residue h s) ⊆ closure (residue h (left h s)) ∪
      closure (residue h (right h s)) := by
  rw [← closure_union]
  exact closure_mono (preimage_mono (divide h s))

private theorem avoids (p : Points E) (s : Span E) (hp : p ∈ closure (residue h s))
    (w : List Bool) : pos p ∉ gap h (follow h s w) := by
  induction w generalizing s with
  | nil =>
    intro hx
    rcases children h s hp with hl | hr
    · exact (strict h _ p hl).2.not_ge hx.1
    exact (strict h _ p hr).1.not_ge hx.2
  | cons b w ih =>
    rcases children h s hp with hl | hr
    · cases b
      · exact ih _ hl
      intro hx
      exact (strict h _ p hl).2.not_ge
        ((cutAt h s).cd.le.trans (below h (right h s) w hx).1.le)
    cases b
    · intro hx
      exact (strict h _ p hr).1.not_ge
        ((below h (left h s) w hx).2.le.trans (cutAt h s).cd.le)
    exact ih _ hr

theorem closed_residue (s : Span E) : IsClosed (residue h s) := by
  refine isClosed_of_closure_subset fun p hp ↦ ⟨strict h s p hp, fun hn ↦ ?_⟩
  obtain ⟨w, hw⟩ := mem_iUnion.mp hn
  exact avoids h p s hp w hw

/-- The outside tails together, followed by one closed set per gap. -/
noncomputable def part (s : Span E) : Option (List Bool) → Set (Points E)
  | none => pos ⁻¹' (Ioo s.l s.r)ᶜ
  | some w => pos ⁻¹' gap h (follow h s w)

theorem closed_part (s : Span E) (i : Option (List Bool)) : IsClosed (part h s i) := by
  cases i
  · exact isOpen_Ioo.isClosed_compl.preimage (continuous_pos _)
  exact isClosed_Icc.preimage (continuous_pos _)

theorem unique_part (s : Span E) {p : Points E} {i j : Option (List Bool)}
    (hi : p ∈ part h s i) (hj : p ∈ part h s j) : i = j := by
  cases i <;> cases j
  · rfl
  · exact (hi (below h s _ hj)).elim
  · exact (hj (below h s _ hi)).elim
  exact congrArg some (by_contra fun hn ↦ disjoint_left.mp (disjoint h s _ _ hn) hi hj)

theorem open_parts (s : Span E) : IsOpen (⋃ i, part h s i) := by
  have he : (⋃ i, part h s i) = (residue h s)ᶜ := by
    ext p
    constructor
    · intro hp hr
      obtain ⟨i, hi⟩ := mem_iUnion.mp hp
      cases i with
      | none => exact hi hr.1
      | some w => exact hr.2 (mem_iUnion.mpr ⟨w, hi⟩)
    intro hp
    by_cases hi : pos p ∈ Ioo s.l s.r
    · have hh : pos p ∈ holes h s := by_contra fun hn ↦ hp ⟨hi, hn⟩
      obtain ⟨w, hw⟩ := mem_iUnion.mp hh
      exact mem_iUnion.mpr ⟨some w, hw⟩
    exact mem_iUnion.mpr ⟨none, hi⟩
  rw [he]
  exact (closed_residue h s).isOpen_compl

end Gaps

end Axis

end TopologyByExample.LuzinResolution
