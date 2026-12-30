/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.SeparableCompressionMaps
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# A compression by clopen coordinates

In a totally separated space clopen sets distinguish all points.
If there are only countably many clopen sets, evaluation maps
continuously and injectively into a countable binary cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountablyManyClopenSets

/-- A totally separated space with only countably many clopen sets
admits a separable metrizable compression. -/
theorem separableCompression {X : Type*} [TopologicalSpace X]
    [TotallySeparatedSpace X] [CountablyManyClopenSets X] :
    SeparableCompression X := by
  classical
  let B := {C : Set X | IsClopen C}
  let f (x : X) (C : B) : Bool := decide (x ∈ C.val)
  have hf : Continuous f := by
    refine continuous_pi fun C ↦ (continuous_bool_rng true).mpr ?_
    rw [show (fun x ↦ f x C) ⁻¹' {true} = C.val from by ext; simp [f]]
    exact C.property
  refine SeparableCompression.of_injection hf ?_
  intro x y h
  by_contra hn
  obtain ⟨C,hc,hx,hy⟩ := totallySeparatedSpace_iff_exists_isClopen.mp
    (inferInstance : TotallySeparatedSpace X) hn
  have := congrFun h ⟨C,hc⟩
  apply hy
  simpa [f,hx] using this

end TopologyByExample.CountablyManyClopenSets
