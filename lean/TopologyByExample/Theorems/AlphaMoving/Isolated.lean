/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Basic

/-!
# Omitting isolated terms from the neighbourhood test

Any troublesome sequence has a troublesome subsequence of nonisolated
points. At isolated terms one can simply prescribe singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {z : ℕ → X}

/-- Restore any interspersed isolated points. -/
theorem ShrinksTo.of_nonisolated (hz : Tendsto z atTop (𝓝 x))
    (h : ∀ r : ℕ → ℕ, StrictMono r → (∀ i, ¬IsOpen {z (r i)}) → ShrinksTo x (z ∘ r)) :
    ShrinksTo x z := by
  classical
  let S := {i | ¬IsOpen {z i}}
  rcases S.finite_or_infinite with hf | hi
  · obtain ⟨N, hn⟩ := hf.bddAbove
    refine ⟨fun i ↦ if N < i then {z i} else univ, fun i ↦ ?_, fun U hu ↦ ?_⟩
    · dsimp only
      split
      next he => exact (show IsOpen {z i} from by_contra fun h ↦ he.not_ge (hn h)).mem_nhds rfl
      exact univ_mem
    filter_upwards [eventually_gt_atTop N, hz.eventually hu] with i hi hm
    rw [ite_eq_left hi]
    exact singleton_subset_iff.mpr hm
  let r := Nat.nth (· ∈ S)
  have hr : StrictMono r := Nat.nth_strictMono hi
  have he : range r = S := Nat.range_nth_of_infinite hi
  obtain ⟨V, hv, ht⟩ := h r hr fun i ↦ Nat.nth_mem_of_infinite hi i
  refine ⟨fun i ↦ if i ∈ S then V (invFun r i) else {z i}, fun i ↦ ?_, fun U hu ↦ ?_⟩
  · dsimp only
    split
    next hi =>
      obtain ⟨j, rfl⟩ := (he.symm ▸ hi : i ∈ range r)
      rw [leftInverse_invFun hr.injective]
      exact hv j
    next hn => exact (show IsOpen {z i} from not_not.mp hn).mem_nhds rfl
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht U hu)
  filter_upwards [eventually_ge_atTop (r N), hz.eventually hu] with i hi hm
  split
  next hi' =>
    obtain ⟨j, rfl⟩ := (he.symm ▸ hi' : i ∈ range r)
    rw [leftInverse_invFun hr.injective]
    exact hn j (hr.le_iff_le.mp hi)
  exact singleton_subset_iff.mpr hm

end TopologyByExample.Alpha
