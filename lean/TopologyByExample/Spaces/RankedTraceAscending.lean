/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceHereditary
public import TopologyByExample.Spaces.RankedTraceGradedSamples
public import TopologyByExample.Spaces.RankedTraceCofinal
public import TopologyByExample.Spaces.RankedTraceHomogeneous

/-!
# Ascending trace extensions

The analytic line with cofinal countable grades is countable dense homogeneous,
hereditarily separable and fails to be Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem no_lindelof (hr : Continuous r) (h : ¬ LindelofSpace X) :
    ¬ LindelofSpace (Space r) :=
  fun _ ↦ h (closed_embedding hr Motion.unit).LindelofSpace

theorem ascending {a : Branch → OmegaOne} (ha : Surjective a) :
    CountableDenseHomogeneousSpace (Space (Graded.forget a)) ∧
    HereditarilySeparableSpace (Space (Graded.forget a)) ∧
    ¬ LindelofSpace (Space (Graded.forget a)) := by
  have := Graded.hs a
  exact ⟨cdh, hs (Graded.continuous a),
    no_lindelof (Graded.continuous a) (Graded.no_lindelof ha)⟩

end TopologyByExample.RankedTrace
