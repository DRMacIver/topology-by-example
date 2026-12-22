/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# The fixed-ambient Rosenthal extension problem

As noted in the catalogue, taking the full ambient space leaves an empty complement.
In a singleton space the constant enumeration and the identity subsequence give the
analytic presentation directly.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Topology TopologicalSpace Filter Set

namespace TopologyByExample.OpenProblems.Resolved.RosenthalFixedAmbient

open RecentProgress3Part1

/-- TBE-OP-4088. Even a one-point space obstructs the fixed-ambient extension. -/
public theorem disproved :
    ¬ AnalyticRosenthalSubcompactHasCountableDiscreteDenseComplementInside := by
  intro h
  have hr : IsRosenthalCompact Unit :=
    ⟨inferInstance, inferInstance, ℝ, inferInstance, fun _ _ ↦ 0, inferInstance,
      IsEmbedding.of_subsingleton _, fun _ ↦ ⟨fun _ ↦ ContinuousMap.const ℝ 0,
        fun _ ↦ tendsto_const_nhds⟩⟩
  have ha : IsAnalyticRosenthalCompact ↥(univ : Set Unit) := by
    refine ⟨inferInstance, inferInstance, Unit, inferInstance, fun _ ↦ (), {id},
      Subtype.val, hr, (show Function.Surjective (fun _ : ℕ ↦ ()) from
        fun _ ↦ ⟨0, rfl⟩).denseRange, Or.inr ⟨fun _ ↦ id, continuous_const, ?_⟩,
      IsEmbedding.subtypeVal, ?_, ?_⟩
    · simp
    · rintro _ rfl
      exact ⟨strictMono_id, (), tendsto_const_nhds⟩
    · intro y
      exact iff_of_true ⟨⟨y, trivial⟩, rfl⟩ ⟨id, rfl, tendsto_const_nhds⟩
  obtain ⟨T, _, hs, _, hd, _⟩ := h Unit univ hr inferInstance isClosed_univ ha
  have hz := hd ⟨(), hs trivial⟩
  simp at hz

end TopologyByExample.OpenProblems.Resolved.RosenthalFixedAmbient
