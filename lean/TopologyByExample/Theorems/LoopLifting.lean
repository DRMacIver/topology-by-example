/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalArguments
public import TopologyByExample.Theorems.LoopCodes
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Common neighbourhoods for lifts of families of maps

If all loops in a small neighbourhood are killed by every map into a
given space, all those maps lift locally on a common neighbourhood.
For a semilocally simply connected target, failure of such simultaneous
lifting supplies an injection of binary sequences into the fundamental
group of the source, separated by maps to the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E]

/-- An induced homomorphism kills a loop exactly when its image is null-homotopic. -/
theorem fundamentalGroup_map_loopClass_eq_one_iff {x : X} (f : C(X, Y)) (p : Path x x) :
    FundamentalGroup.map f x (loopClass p) = 1 ↔
      (p.map f.continuous).Homotopic (Path.refl (f x)) := by
  refine ⟨fun h ↦ Path.Homotopic.Quotient.eq.mp ?_, fun h ↦ ?_⟩
  · exact congrArg FundamentalGroup.toPath h
  · exact congrArg FundamentalGroup.fromPath (Path.Homotopic.Quotient.eq.mpr h)

/-- A map to a semilocally simply connected space kills all sufficiently
small loops at any given point of its domain. -/
theorem trivialOnLoops_of_semiSimple (hy : LocalHomotopy.SemiSimple Y)
    (x : X) (f : C(X, Y)) : ∃ U ∈ 𝓝 x, TrivialOnLoops (FundamentalGroup.map f x) U := by
  obtain ⟨V, hv, h⟩ := hy (f x)
  exact ⟨f ⁻¹' V, f.continuous.continuousAt.preimage_mem_nhds hv, fun p hp ↦
    (fundamentalGroup_map_loopClass_eq_one_iff f p).mpr (h _ hp)⟩

/-- The lifting criterion on a small path-connected open neighbourhood. -/
theorem exists_common_local_lifts [LocallyPathConnectedSpace X]
    {q : E → Y} (hq : IsCoveringMap q) (hs : Surjective q) {x : X} {U : Set X}
    (hu : U ∈ 𝓝 x) (h : ∀ f : C(X, Y), TrivialOnLoops (FundamentalGroup.map f x) U) :
    ∃ V ∈ 𝓝 x, ∀ f : C(X, Y), ∃ u : C(V, E), ∀ z : V, q (u z) = f z := by
  obtain ⟨V, ⟨ho, hx, hc⟩, hvu⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp hu
  have := ho.locallyPathConnectedSpace
  have := isPathConnected_iff_pathConnectedSpace.mp hc
  refine ⟨V, ho.mem_nhds hx, fun f ↦ ?_⟩
  exact exists_lift_of_loops_homotopic_refl hq hs (f.comp (ContinuousMap.subtypeVal V))
    ⟨x, hx⟩ fun p ↦ (fundamentalGroup_map_loopClass_eq_one_iff f
      (p.map continuous_subtypeVal)).mp (h f _ fun t ↦ hvu (p t).property)

/-- A failure of simultaneous local lifting forces continuum many
loop classes distinguished by the maps into the target. -/
theorem exists_loop_codes_of_not_common_local_lifts [FirstCountableTopology X]
    [LocallyPathConnectedSpace X] {q : E → Y} (hq : IsCoveringMap q)
    (hs : Surjective q) (hy : LocalHomotopy.SemiSimple Y) {x : X}
    (hn : ¬∃ V ∈ 𝓝 x, ∀ f : C(X, Y), ∃ u : C(V, E), ∀ z : V, q (u z) = f z) :
    ∃ c : (ℕ → Bool) → FundamentalGroup X x,
      Injective (fun b (f : C(X, Y)) ↦ FundamentalGroup.map f x (c b)) := by
  refine exists_injective_loop_codes (fun f : C(X, Y) ↦ FundamentalGroup.map f x)
    (trivialOnLoops_of_semiSimple hy x) ?_
  rintro ⟨U, hu, h⟩
  exact hn (exists_common_local_lifts hq hs hu h)

end TopologyByExample
