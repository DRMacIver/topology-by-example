/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Axis
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite unions of compacta on chart axes

The axes may be given in unrelated charts. One can separate
such compacta from one another in arbitrary ambient coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open ArcAvoidance

variable {X : Type} [MetricSpace X] {A B : Set X}

/-- A finite nonempty family of compact subsets of chart axes, given
by its union. The union itself is allowed to be empty. -/
inductive Axes : Set X → Prop
  /-- A single compact part of an axis. -/
  | of_axis {A : Set X} (ha : IsCompact A) (h : OnAxis A) : Axes A
  /-- Combine two families. -/
  | union {A B : Set X} (ha : Axes A) (hb : Axes B) : Axes (A ∪ B)

namespace Axes

theorem compact (h : Axes A) : IsCompact A := by
  induction h with
  | of_axis ha _ => exact ha
  | union _ _ ha hb => exact ha.union hb

theorem point (h : Axes A) {x : X} (hx : x ∈ A) : OnAxis {x} := by
  induction h with
  | of_axis _ ha =>
    obtain ⟨j, hj, hs⟩ := ha
    exact ⟨j, hj, singleton_subset_iff.mpr (hs hx)⟩
  | union _ _ ha hb => exact hx.elim ha hb

theorem separate (h : Axes A) (hb : IsCompact B) (hB : OnAxis B) :
    SeparablePair A B := by
  induction h with
  | of_axis ha hA => exact OnAxis.separablePair ha hb hA hB
  | union h _ h₁ h₂ => exact h₁.union h₂ h.compact hb

theorem separablePair (ha : Axes A) (hb : Axes B) : SeparablePair A B := by
  induction ha with
  | of_axis ha hA => exact (hb.separate ha hA).symm
  | union h _ h₁ h₂ => exact h₁.union h₂ h.compact hb.compact

assert_standard_axioms separablePair

end Axes

end TopologyByExample.FixedPointIndex.PanelContact
