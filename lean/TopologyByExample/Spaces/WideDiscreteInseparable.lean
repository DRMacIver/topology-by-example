/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteMatching

/-!
# A countable closed set inseparable from the diagonal subspace

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open DiscreteNaturalsPower

namespace Markers

variable {J : Type}

/-- Finite cylinders at all the rows together see only countably many
coordinates. Avoiding collisions on these suffices to approach a plain function. -/
theorem meets_plain {d : ℕ → J → ℕ} (hd : DenseRange d)
    {U : Set (J × J → ℕ)} (ho : IsOpen U) (hu : range (row d) ⊆ U) :
    ∃ y ∈ plain J, y ∈ closure U := by
  classical
  choose F hF using fun n ↦ exists_cylinder ho (hu (mem_range_self n))
  let S := ⋃ n, (F n : Set (J × J))
  have hc : S.Countable := countable_iUnion fun n ↦ (F n).finite_toSet.countable
  obtain ⟨g, hg⟩ := values hc
  refine ⟨fill g, fill_plain g, mem_closure_iff.mpr ?_⟩
  intro V hv hy
  obtain ⟨E, hE⟩ := exists_cylinder hv hy
  obtain ⟨n, hn⟩ := match_row hd g hg E
  refine ⟨S.piecewise (row d n) (fill g), hE (mem_cylinder_iff.mpr ?_),
    hF n (mem_cylinder_iff.mpr ?_)⟩
  · intro p hp
    by_cases h : p ∈ S
    · exact (piecewise_eq_of_mem _ _ _ h).trans (hn p hp h)
    exact piecewise_eq_of_notMem _ _ _ h
  · intro p hp
    exact piecewise_eq_of_mem _ _ _ (mem_iUnion.mpr ⟨n, hp⟩)

/-- Closed countable sets need not be separable from disjoint closed
sets, even when the original power has a countable dense set. -/
theorem not_pseudonormal [Uncountable J] [SeparableSpace (J → ℕ)] :
    ¬PseudonormalSpace (J × J → ℕ) := by
  intro h
  obtain ⟨d, hd⟩ := exists_dense_seq (J → ℕ)
  obtain ⟨U, V, hu, hv, hU, hV, hs⟩ :=
    h.out (countable_range _) (closed d) closed_plain (disjoint d)
  obtain ⟨y, hG, hy⟩ := meets_plain hd hu hU
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hy V hv (hV hG)
  exact disjoint_left.mp hs hx' hx

end Markers

end TopologyByExample.WideDiscrete
