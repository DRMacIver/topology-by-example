/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.TrackContinuity
public import Mathlib.Topology.Algebra.ContinuousMonoidHom

/-!
# Agreement of the two Polish group topologies

Recording the sequence of moment vectors and recording the rows of
coefficients define topologically isomorphic groups. The isomorphism
identifies the underlying functions pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

theorem continuous_toGraph : Continuous toGraph := by
  apply continuous_induced_rng.mpr
  have hf : Continuous (fun b ↦ (toGraph b).val.1) := by
    change Continuous (fun b ↦ forget (toGraph b))
    simp only [forget_toGraph]
    exact continuous_evaluate
  exact hf.prodMk (continuous_pi continuous_track)

theorem continuous_fromGraph : Continuous toGraph.symm := by
  have hf : Continuous (fun x ↦ (toGraph.symm x).1) := by
    have he : ∀ x, (toGraph.symm x).1 = coeff (forget x) ∅ :=
      fun x ↦ (entry_empty _).symm.trans (entry_fromGraph x ∅)
    simp only [he]
    exact (continuous_coeff ∅).comp continuous_forget
  exact hf.prodMk (continuous_pi continuous_row)

/-- A topological group isomorphism from the product onto the graph. -/
def graphIso : Series ≃ₜ+ graph where
  toAddEquiv := toGraph
  continuous_toFun := continuous_toGraph
  continuous_invFun := continuous_fromGraph

theorem graphIso_apply (b : Series) : forget (graphIso b) = evaluate b := forget_toGraph b

end Moment

end TopologyByExample.ConnectedCuts.Boolean
