/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveWitness
public import TopologyByExample.Spaces.JonesGraphStudy
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# The consistency of a countable dense homogeneous Jones group

Under CH there is an additive Jones graph which is countable
dense homogeneous. Its defining function is discontinuous and
its graph is connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.JonesAdditive

open Cardinal Opit1GeneralContinuaAlgCp

/-- TBE-OP-2191, the affirmative consistency direction. -/
theorem op2191 (ch : continuum.{0} = ℵ₁) : HeathJonesGroupIsCdh := by
  obtain ⟨A, ha, hc⟩ := JonesAdditive.exists_cdh ch
  refine ⟨A.value, JonesGraph.Example.additive ha, A.not_continuous, ?_⟩
  have he : {p : JonesGraph.Plane | p.2 = A.value p.1} = A.graph :=
    Set.ext fun _ ↦ A.mem_iff_value.symm
  dsimp only
  rw [he]
  exact ⟨inferInstance, inferInstance, hc.out⟩

end TopologyByExample.OpenProblems.Resolved.JonesAdditive
