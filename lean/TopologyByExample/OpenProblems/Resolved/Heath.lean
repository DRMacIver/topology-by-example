/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Spaces.Krzempek.Projection

/-!
# Heath's Question 7 on two-to-one maps (TBE-OP-0495)

Krzempek's example gives an affirmative answer. We use the variant with
three inverse branches and explicit odd cosine folds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.HoustonAndNadlerContinua

open Krzempek

/-- An indecomposable chainable metric continuum can map exactly two-to-one
onto another metric continuum. -/
theorem heathIndecomposableArcLikeAdmitsExactlyTwoToOneMap :
    HeathIndecomposableArcLikeAdmitsExactlyTwoToOneMap := by
  let := spaceMetric
  have hc : IsContinuum Space := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  refine ⟨Space, Target, spaceMetric, inferInstance, projection, ⟨⟨hc, inferInstance⟩, ?_⟩,
    ⟨hc, ?_⟩, ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    projection.continuous, exactly_two_to_one⟩
  · intro ε hε
    obtain ⟨n, hn⟩ := diagonal_fine ε hε
    exact ⟨diagonal n, (diagonal n).continuous, diagonal_surjective n,
      fun _ x y hx hy ↦ hn n le_rfl x y (hx.trans hy.symm)⟩
  · rintro ⟨_, A, B, hcA, hA, ha, hcB, hB, hb, he⟩
    exact (indecomposable hcA hA.isPreconnected hcB hB.isPreconnected he).elim ha hb

end TopologyByExample.OpenProblems.HoustonAndNadlerContinua
