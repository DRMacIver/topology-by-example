/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Witness
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.Forcing.Tracked.Bridge

/-!
# A clopen basis witness against compactness

The countable subcovers of complements of closures give perfect normality
on the terminal points. A point of the compactification omitted by this
subspace witnesses failure of compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

/-- The internal witness of the path construction suffices to refute `N`. -/
theorem not_N_of_noncompactIn
    (h : Forcing.Tracked.NoncompactIn (Set.univ : Set ZFSet.{0})) : ¬N := by
  obtain ⟨X, _, hp, hc, hn⟩ := h.exists_space
  exact fun hN ↦ hn (hN X hp hc)

end TopologyByExample.UniverseProperty
