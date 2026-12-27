/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoAvoidance
public import TopologyByExample.Theorems.UnstablePoint

/-!
# Homotopic instability implies pseudo-instability

On a compact metric space a small homotopy gives a small connected
family of self-maps with the same final avoidance.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

/-- A homotopically unstable point of a compact metric space is pseudo-unstable. -/
theorem SmallPushes.pseudoAvoids {X : Type*} [MetricSpace X] [CompactSpace X]
    {a : X} (h : SmallPushes a) : PseudoAvoids {a} := by
  apply SmallPseudoAvoidance.pseudoAvoids _ isClosed_singleton (singleton_nonempty _)
  intro ε he
  obtain ⟨H, hc, h₀, hs, h₁⟩ := h ε he
  let F (t : I) : C(X, X) := ⟨fun x ↦ H (x, t), hc.comp (continuous_id.prodMk continuous_const)⟩
  have hf : Continuous F :=
    ContinuousMap.continuous_of_continuous_uncurry _ (hc.comp continuous_swap)
  refine ⟨range F, ?_, isCompact_range hf, isConnected_range hf,
    ⟨0, ContinuousMap.ext h₀⟩, F 1, mem_range_self _, ?_⟩
  · rintro _ ⟨t, rfl⟩
    rw [mem_ball, dist_comm]
    exact (ContinuousMap.dist_lt_iff he).mpr fun x ↦ hs x t
  rintro _ ⟨x, rfl⟩
  exact h₁ x

end TopologyByExample.UnstablePoint
