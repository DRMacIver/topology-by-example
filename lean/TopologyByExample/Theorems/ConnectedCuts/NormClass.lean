/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Fill
public import TopologyByExample.Theorems.ConnectedCuts.NormHull

/-!
# Descriptive complexity of the norm hulls

Each forbidden set and witnessing finite subspace give a closed
condition. All parameters come from countable types.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

theorem fullHull_FSigmaDelta : IsFSigmaDeltaSet (fullHull : Set Full) := by
  let U := fun (D : Finset V) (W : Window) ↦
    {f : Full | 0 ∉ D → Disjoint (W.val : Set V) (D : Set V) ∧ W.norm f = 0}
  apply IsFSigmaDeltaSet.of_closed U
  · intro D W
    by_cases hd : 0 ∈ D
    · simp [U, hd]
    by_cases he : Disjoint (W.val : Set V) (D : Set V)
    · simpa [U, hd, he] using W.closed_kernel
    · simp [U, hd, he]
  · intro f
    constructor
    · intro hf D
      by_cases h0 : 0 ∈ D
      · exact ⟨Window.trivial, fun h ↦ False.elim (h h0)⟩
      obtain ⟨W, hw⟩ := mem_fullHull.mp hf _ D.finite_toSet h0
      exact ⟨W, fun _ ↦ hw⟩
    · intro h D hD h0
      obtain ⟨W, hw⟩ := h hD.toFinset
      refine ⟨W, ?_⟩
      simpa only [Set.Finite.coe_toFinset] using hw (fun h ↦ h0 (hD.mem_toFinset.mp h))

theorem hull_FSigmaDelta : IsFSigmaDeltaSet (hull : Set Bits) :=
  restriction_FSigmaDelta fullHull_FSigmaDelta

end TopologyByExample.ConnectedCuts.Boolean
