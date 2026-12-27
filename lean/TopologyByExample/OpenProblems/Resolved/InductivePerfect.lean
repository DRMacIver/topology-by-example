/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InductivePerfect.Example
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Michael's compact-covering problem

The same subspace of a product with the interval answers Question 1.1(b)
and the corresponding case of Remark 1.3. The projection admits no closed
surjective restriction, so in particular no perfect restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

open MichaelMaps.Restriction

/-- Michael's compact-covering problem with compact fibers, TBE-OP-0613. -/
theorem tbeOp0613 :
    ¬Opit1GeneralContinuaAlgCp.MichaelCompactCoveringCompactFibersInductivelyPerfect := by
  intro h
  obtain ⟨Y, hb⟩ := exists_base
  obtain ⟨_, S, _, hc, hs, _⟩ := h (strip Y) Y inferInstance inferInstance inferInstance
    (fun x ↦ x.val.1) ⟨projection_continuous Y, projection_surjective Y, lift_compact hb⟩
    (compact_vertical Y)
  exact closed_surjection_absent hb S ⟨hc, hs⟩

/-- The projection form of the problem, TBE-OP-2665. -/
theorem tbeOp2665 :
    ¬Opit1GeneralContinuaAlgCp.MichaelSubspaceOfProductProjectionCompactCovering := by
  intro h
  obtain ⟨Y, hb⟩ := exists_base
  obtain ⟨_, S, _, hc, hs, _⟩ := h Y (strip Y) (compact_vertical Y)
    ⟨projection_continuous Y, projection_surjective Y, lift_compact hb⟩
  exact closed_surjection_absent hb S ⟨hc, hs⟩

end TopologyByExample.OpenProblems.Solutions
