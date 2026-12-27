/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Tactic.TypeStar

/-!
# Sequentially compact strongly KC spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- In a sequentially compact space a sequentially closed set is sequentially compact,
so the strong KC property makes it closed. -/
theorem sequentialSpace_of_seqCompactSpace_stronglyKC {X : Type*} [TopologicalSpace X]
    [SeqCompactSpace X] [StronglyKCSpace X] : SequentialSpace X where
  isClosed_of_seq s hs := by
    have h : IsSeqCompact s := by
      intro u hu
      obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq u
      exact ⟨x, hs (fun n ↦ hu (φ n)) ht, φ, hφ, ht⟩
    exact StronglyKCSpace.out _ h.isCountablyCompact

end TopologyByExample
