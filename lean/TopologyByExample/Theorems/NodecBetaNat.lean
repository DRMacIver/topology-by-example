/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecSequences
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.StoneCechNaturals
import Mathlib.Tactic.TypeStar

/-!
# Excluding the Stone–Čech compactification of the natural numbers

The principal ultrafilters have no convergent subsequence, whereas every
compact subspace of a nodec space is sequentially compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.NodecSpace

/-- A nodec space cannot contain a copy of βℕ. -/
theorem not_containsBetaNat {X : Type*} [TopologicalSpace X] (h : NodecSpace X) :
    ¬ ContainsBetaNat X := by
  intro hb
  obtain ⟨_, hf⟩ := hb.out
  have : CountablyCompactSpace (Ultrafilter ℕ) :=
    ⟨isCompact_univ.isCountablyCompact⟩
  exact StoneCechNaturals.not_seqCompactSpace (h.of_isEmbedding hf).seqCompact

end TopologyByExample.NodecSpace
