/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SparseTwin024
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin089`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ScottBoolBridge
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.WellFilteredBridge
section _Consolidated_002

/-!
# The catalogue's well-filteredness agrees with the library's

The open-problem catalogue states well-filteredness as the predicate `IsWellFilteredSpace`
(with saturation `IsSaturatedSet`, filteredness written as `K₃ ⊆ K₁ ∩ K₂`), while the domain
theory part of the library has the class `TopologyByExample.WellFilteredSpace` (with
`TopologyByExample.IsSaturated` and `DirectedOn (· ⊇ ·)`). They are the same notion
(`isWellFilteredSpace_iff_wellFilteredSpace`), so `isWellFilteredSpace_prod` can be read in
terms of the class.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

/-- The catalogue predicate `IsWellFilteredSpace` is the library class `WellFilteredSpace`. -/
theorem isWellFilteredSpace_iff_wellFilteredSpace {X : Type*} [TopologicalSpace X] :
    OpenProblems.IsWellFilteredSpace X ↔ TopologyByExample.WellFilteredSpace X := by
  have hsat (K : Set X) : OpenProblems.IsSaturatedSet K ↔ TopologyByExample.IsSaturated K :=
    eq_comm
  constructor
  · refine fun h ↦ ⟨fun 𝒦 hne hdir h𝒦 U hU hsub ↦ h 𝒦 U hne hU
      (fun K hK ↦ ⟨(h𝒦 K hK).1, (hsat K).2 (h𝒦 K hK).2⟩) (fun K₁ h₁ K₂ h₂ ↦ ?_) hsub⟩
    obtain ⟨K₃, h₃, h13, h23⟩ := hdir K₁ h₁ K₂ h₂
    exact ⟨K₃, h₃, subset_inter h13 h23⟩
  · intro h 𝒦 U hne hU h𝒦 hfilt hsub
    refine h.exists_subset_of_sInter_subset 𝒦 hne (fun K₁ h₁ K₂ h₂ ↦ ?_)
      (fun K hK ↦ ⟨(h𝒦 K hK).1, (hsat K).1 (h𝒦 K hK).2⟩) U hU hsub
    obtain ⟨K₃, h₃, hs⟩ := hfilt K₁ h₁ K₂ h₂
    exact ⟨K₃, h₃, hs.trans inter_subset_left, hs.trans inter_subset_right⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1852

end
end _Consolidated_002
