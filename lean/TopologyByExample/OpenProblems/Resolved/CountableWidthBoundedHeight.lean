/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Resolved.CardinalInvariantsAndPartitions

/-!
# A bound on the heights of countable-width scattered spaces

The unbounded formulation fails at the initial ordinal of the successor of
the continuum. Indeed, for regular scattered spaces the countability of the
zeroth level already bounds the cardinality of every nonempty rank by the
continuum. This applies the rank bound from the work on the Weiss question
to the formulation issue reported in issue 46.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CountableWidthBoundedHeight

/-- TBE-OP-3387 fails in ZFC. This argument leaves the specific height ω₃ open. -/
theorem disproved : ¬ CardinalInvariantsAndPartitions.LcsSpaceCountableWidthUnboundedHeight := by
  intro h
  obtain ⟨X, t, hc, ht, hs, hw, hn⟩ := h (Order.succ (𝔠 : Cardinal.{0})).ord
  have hb := Weiss.card_le_continuum hn (hw 0)
  rw [Cardinal.card_ord] at hb
  exact (Order.lt_succ _).not_ge hb

end TopologyByExample.OpenProblems.Resolved.CountableWidthBoundedHeight
