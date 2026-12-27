/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecializationCover
public import TopologyByExample.Theorems.OpenMarks
import Mathlib.Tactic.TypeStar

/-!
# Compactness tests on spaces with marked points

Pair a map whose image contains a specialization of almost every point
with a map back on a closed set of isolated marks. This links three
sequence tests in one space to three tests on open sets in the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If every compact set is closed, compact containment gives compact closures. -/
theorem OpenMarks.omegaBounded (M : OpenMarks X Y) (h : CompactBoundedSpace Y)
    [KCSpace X] (A : Set X) (ha : A.Countable) : IsCompact (closure A) := by
  rcases A.eq_empty_or_nonempty with rfl | hn
  · rw [closure_empty]
    exact isCompact_empty
  obtain ⟨u, rfl⟩ := ha.exists_eq_range hn
  obtain ⟨K, hk, hs⟩ := M.compact_range h u
  exact hk.of_isClosed_subset isClosed_closure
    (closure_minimal hs (KCSpace.isClosed_of_isCompact _ hk))

/-- The compactness implications obtained from a specialization cover and isolated marks. -/
def MarkedCompactness (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  (CountablyCompactSpace X → CountablyCompactSpace Y) ∧
  (FeeblyCompactSpace Y → CountablyCompactSpace X) ∧
  (SeqCompactSpace X → SeqCompactSpace Y) ∧
  (SequentiallyPseudocompactSpace Y → SeqCompactSpace X) ∧
  (TotallyCountablyCompactSpace X → TotallyCountablyCompactSpace Y) ∧
  (WeaklyCompactBoundedSpace Y → TotallyCountablyCompactSpace X) ∧
  ((∀ A : Set X, A.Countable → IsCompact (closure A)) → CompactBoundedSpace Y) ∧
  (CompactBoundedSpace Y → KCSpace X → ∀ A : Set X, A.Countable → IsCompact (closure A))

/-- Transfer the sequence tests in one direction and the open-set tests in the other. -/
theorem MarkedCompactness.of_marks {f : X → Y} (h : SpecializationCover f)
    (M : OpenMarks X Y) : MarkedCompactness X Y := by
  refine ⟨fun _ ↦ h.countablyCompact, M.countablyCompact, fun _ ↦ h.seqCompact, M.seqCompact,
    h.totallyCountablyCompact, M.totallyCountablyCompact, ?_, fun hc _ ↦ M.omegaBounded hc⟩
  intro hx U _ hn
  choose u hu using hn
  obtain ⟨K, hk, hs⟩ := h.compact_containment hx u
  exact ⟨K, hk, fun n ↦ ⟨u n, hu n, hs (mem_range_self n)⟩⟩

end TopologyByExample
