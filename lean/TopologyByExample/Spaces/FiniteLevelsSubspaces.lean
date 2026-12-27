/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsFailures
public import TopologyByExample.Theorems.OrderExtra

/-!
# Hereditary obstructions from singletons and pairs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D X : Type} [Uncountable D] [TopologicalSpace X] {n : ℕ}

/-- A copy of the two lowest positive levels rules out complete normality. -/
theorem excludes_complete {f : Point D 1 2 → X} (hf : IsEmbedding f) :
    ¬CompletelyNormalSpace X := by
  intro h
  have := hf.isInducing.completelyNormalSpace
  exact not_normal (D := D) (k := 1) (n := 2) (by decide) (by decide) inferInstance

/-- A copy of the two lowest positive levels rules out hereditary realcompactness. -/
theorem excludes_realcompact {f : Point D 1 2 → X} (hf : IsEmbedding f) :
    ¬HereditarilyRealcompactSpace X := by
  intro h
  exact not_realcompact (by decide) (by decide) (realcompact_of_embedding hf)

omit [Uncountable D] in
/-- Enlarge the upper bound and allow the empty set. -/
def includePairs (h : 2 ≤ n) (x : Point D 1 2) : Point D 0 n :=
  ⟨x.val, Nat.zero_le _, x.upper.trans h⟩

omit [Uncountable D] in
theorem pairs_embedding (h : 2 ≤ n) : IsEmbedding (includePairs (D := D) h) :=
  (IsEmbedding.of_comp_iff embedding).mp embedding

theorem not_completelyNormal (h : 2 ≤ n) : ¬CompletelyNormalSpace (Point D 0 n) :=
  excludes_complete (pairs_embedding h)

theorem not_hereditaryRealcompact (h : 2 ≤ n) :
    ¬HereditarilyRealcompactSpace (Point D 0 n) :=
  excludes_realcompact (pairs_embedding h)

end Point

end TopologyByExample.FiniteLevels
