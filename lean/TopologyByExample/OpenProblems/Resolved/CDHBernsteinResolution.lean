/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.Spaces.CDHBernsteinPartition

/-!
# Countable dense homogeneous Bernstein sets under CH

Apply the two-color construction to the real line. This is a consistency
answer to the ZFC question.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BernsteinColors

/-- TBE-OP-2207. Under CH there exists a countable dense homogeneous
Bernstein subset of the real line. -/
theorem cdhBernstein (ch : continuum.{0} = ℵ₁) :
    RecentProgress3Part1.ZfcCdhBernsteinSubspaceReal := by
  obtain ⟨X, hX, hc, _⟩ := CDHBernstein.cdh_partition (V := ℝ) ch
  exact ⟨X, hX, inferInstance, hc.out⟩

end TopologyByExample.OpenProblems.Resolved.BernsteinColors
