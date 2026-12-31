/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledClosedSelection

/-!
# Hyperconnectedness of the labelled closed-set example

The other label provides a common convergent set at all points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.LabelledClosed

/-- Every two nonempty opens contain almost all of the same infinite set. -/
theorem hyperconnected : PreirreducibleSpace Point := by
  have h := Alpha.Slice.pair (m := 0) (n := 1) zero_ne_one
  obtain ⟨A, ha⟩ := h.many.nonempty
  have hs := h.orthogonal _ ha
  constructor
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  obtain ⟨z, hz, hm⟩ := (h.infinite _ ha).exists_notMem_finite
    ((missed_of_avoids hs hu ⟨x, hx⟩).union (missed_of_avoids hs hv ⟨y, hy⟩))
  exact ⟨z, trivial, by_contra fun hn ↦ hm (.inl ⟨hz, hn⟩),
    by_contra fun hn ↦ hm (.inr ⟨hz, hn⟩)⟩

end TopologyByExample.LabelledClosed
