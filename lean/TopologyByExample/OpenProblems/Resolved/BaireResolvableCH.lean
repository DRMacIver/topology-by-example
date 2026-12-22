/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Topology.Instances.Irrational

/-!
# Open subspaces of the real line in the resolvability question

Under CH the real line has the required cardinality. Rationals and irrationals remain
dense when restricted to any open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.BaireResolvableCH

/-- The positive consistency direction of TBE-OP-2225. -/
public theorem op2225 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    Opit2Ch01To17.GruenhageRegularBaireOpenHereditarilyResolvableOmegaOne := by
  refine ⟨ℝ, inferInstance, mk_real.trans ch, inferInstance, inferInstance,
    fun x ↦ not_isOpen_singleton x, ?_, ?_⟩
  · intro U hu
    exact dense_iInter_of_isOpen (fun i ↦ (hu i).1) (fun i ↦ (hu i).2)
  · intro U hu _
    have ho := hu.isOpenMap_subtypeVal
    have hr : Dense (range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast
    refine ⟨_, _, hr.preimage ho, dense_irrational.preimage ho, disjoint_left.mpr ?_⟩
    exact fun _ hq hi ↦ hi hq

end TopologyByExample.OpenProblems.Resolved.BaireResolvableCH
