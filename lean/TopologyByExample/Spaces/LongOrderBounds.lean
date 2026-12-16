/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Theorems.SparseTwin003

/-!
# Countable closures in the long line and the long ray

Every countable subset lies in a compact closed interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- The long line is ω-bounded. -/
theorem LongLine.omegaBounded (s : Set LongLine) (hs : s.Countable) :
    IsCompact (closure s) := by
  obtain ⟨⟨b, hb⟩, ⟨a, ha⟩⟩ := LongLine.bddAbove_bddBelow_of_countable hs
  exact (isCompact_Icc (a := a) (b := b)).of_isClosed_subset isClosed_closure
    (closure_minimal (fun _ hx ↦ ⟨ha hx, hb hx⟩) isClosed_Icc)

/-- The long ray is ω-bounded. -/
theorem LongRay.omegaBounded : ∀ s : Set LongRay, s.Countable → IsCompact (closure s) :=
  omegaBounded_of_countable_bddAbove fun _ hs ↦ LongRay.bddAbove_of_countable hs

end TopologyByExample
