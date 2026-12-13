/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.SoberAndWellFiltered
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# The catalogue's sobriety agrees with the library's

The open-problem catalogue states sobriety as the predicate `IsSoberSpace` (every irreducible
closed set is the closure of exactly one point), while the domain theory part of the library
has the class `TopologyByExample.SoberSpace` (quasi-sober and `T₀`). They are the same notion
(`isSoberSpace_iff_soberSpace`), so the non-sobriety results of `ScottBool.Real` can be read in
terms of the class.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

/-- The catalogue predicate `IsSoberSpace` is the library class `SoberSpace`. -/
theorem isSoberSpace_iff_soberSpace {X : Type*} [TopologicalSpace X] :
    OpenProblems.IsSoberSpace X ↔ TopologyByExample.SoberSpace X := by
  constructor
  · intro h
    have hT0 : T0Space X := (t0Space_iff_inseparable X).2 fun x y hxy ↦
      (h _ isClosed_closure isIrreducible_singleton.closure).unique
        (inseparable_iff_closure_eq.1 hxy) rfl
    have hQ : QuasiSober X := ⟨fun hS hC ↦ (h _ hC hS).exists⟩
    exact { toQuasiSober := hQ, toT0Space := hT0 }
  · intro h F hF hirr
    obtain ⟨x, hx⟩ := QuasiSober.sober hirr hF
    exact ⟨x, hx, fun y hy ↦ (inseparable_iff_closure_eq.2 (hy.trans hx.symm)).eq⟩

end TopologyByExample.OpenProblems.Solutions.ScottBool
