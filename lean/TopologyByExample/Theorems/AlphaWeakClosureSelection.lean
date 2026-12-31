/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakClosureCs
public import TopologyByExample.Theorems.AlphaWeakClosureRank
public import TopologyByExample.Theorems.AlphaWeakClosureTrace

/-!
# Weak bases and discrete layers without uncountable Q-sets

Counting the sequential limits on each discrete layer suffices for
both selection principles, independently of the size of the closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X]

/-- Two selection upgrades from countability of the first sequential
closure of every countable set. -/
theorem of_countable_limits (h : ∀ C : Set X, C.Countable → (seqClosure C).Countable) :
    (FanTightness .fin X → StrictlyFrechetUrysohn X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) :=
  ⟨fun _ ↦ strict_of_seqClosure h, fun _ ↦ Alpha.one_of_seqClosure h⟩

/-- No separation axiom beyond complete normality is required. -/
theorem of_no_largeQ [CompletelyNormalSpace X] [SigmaDiscreteSpace X]
    (hq : ¬ GammaTowers.LargeQ) :
    (FanTightness .fin X → StrictlyFrechetUrysohn X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) :=
  of_countable_limits (GammaTowers.countable_seqClosure hq)

end TopologyByExample.RadialMore.Weak
