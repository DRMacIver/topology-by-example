/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Polishable
public import TopologyByExample.Theorems.ConnectedCuts.BaireFiber
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# The coordinate maps in a Polish group topology

The Borel structure already determines continuity of a homomorphism to
a countable Hausdorff group when the domain is a Baire group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

theorem transfer_continuity {P Q : Type*} [AddGroup P] [t : TopologicalSpace P]
    [AddGroup Q] [TopologicalSpace Q] [T1Space Q] [Countable Q]
    (f : P →+ Q) (hf : Continuous f) (u : TopologicalSpace P)
    (hu : @PolishSpace P u) (hg : @IsTopologicalAddGroup P u _)
    (he : @borel P u = @borel P t) : @Continuous P Q u _ f := by
  have hm : ∀ q, @MeasurableSet P (@borel P u) {x | f x = q} := by
    rw [he]
    intro q
    let : TopologicalSpace P := t
    let := borel P
    have : BorelSpace P := ⟨rfl⟩
    exact ((isClosed_singleton (x := q)).preimage hf).measurableSet
  let : TopologicalSpace P := u
  let := borel P
  have : BorelSpace P := ⟨rfl⟩
  exact continuous_of_Baire_fibers f fun q ↦ (hm q).baireMeasurableSet

end TopologyByExample.ConnectedCuts
