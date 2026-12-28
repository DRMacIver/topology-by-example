/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Spaces.HalfSolenoid.Flexible
import TopologyByExample.Spaces.HalfSolenoid.Mesh

/-!
# Nadler's question on two orbits in an indecomposable circle-like continuum

The positive answer is recorded by P. Pyrih and B. Vejnar, Topology Appl. 160 (2013),
56–58. We construct an example using a continuous interval of terminal pseudo-arcs
and the dyadic solenoid.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open TopologicalSpace

/-- TBE-OP-1634. Collapse the endpoint levels in a family over the dyadic solenoid. -/
theorem nadlerHalfHomogeneousIndecomposableCircleLike :
    Opit2Ch18To37.NadlerHalfHomogeneousIndecomposableCircleLike := by
  let := metrizableSpaceMetric HalfSolenoid.Space
  have hc : IsContinuum HalfSolenoid.Space :=
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  refine ⟨HalfSolenoid.Space, inferInstance, ⟨⟨hc, inferInstance⟩, HalfSolenoid.circle_like⟩,
    ⟨hc, ?_⟩, HalfSolenoid.half_homogeneous⟩
  rintro ⟨-, A, B, ha, hp, hA, hb, hq, hB, he⟩
  exact (HalfSolenoid.indecomposable A B ha hp.2 hb hq.2 he).elim hA hB

end TopologyByExample.OpenProblems.Solutions
