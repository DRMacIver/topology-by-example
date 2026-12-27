/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalArguments
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractRefinement

/-!
# Integer differences of local arguments

Two real arguments on a connected set differ by a constant integral
multiple of the period. On disconnected overlaps this need not hold.
Refining the cover so each intersecting pair lies inside a common
argument neighbourhood provides a single comparison argument on the
union. Each pair then contributes just one integer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Real Set Topology

namespace TopologyByExample

universe u

variable {X : Type u}

/-- If a circle-valued map admits continuous arguments on the union of
each intersecting pair of connected sets, one can choose arguments on
the sets with a single integer difference for each pair. -/
theorem exists_arguments_with_integer_transitions [TopologicalSpace X]
    {I : Type*} (V : I → Set X) (hc : ∀ i, IsConnected (V i)) (f : C(X, Circle))
    (h : ∀ i j, (V i ∩ V j).Nonempty →
      ∃ u : C(↥(V i ∪ V j), ℝ), ∀ z : ↥(V i ∪ V j), Circle.exp (u z) = f z) :
    ∃ (L : ∀ i, C(V i, ℝ)) (N : I × I → ℤ),
      (∀ i (x : V i), Circle.exp (L i x) = f x) ∧
      ∀ i j x (hi : x ∈ V i) (hj : x ∈ V j),
        L i ⟨x, hi⟩ - L j ⟨x, hj⟩ = N (i, j) * (2 * π) := by
  have hL (i : I) : ∃ u : C(V i, ℝ), ∀ z : V i, Circle.exp (u z) = f z := by
    obtain ⟨u, hu⟩ := h i i (by rw [inter_self]; exact (hc i).nonempty)
    exact ⟨u.comp (ContinuousMap.inclusion subset_union_left),
      fun z ↦ hu ⟨z, Or.inl z.property⟩⟩
  choose L hL using hL
  have hN (p : I × I) : ∃ n : ℤ, ∀ x (hi : x ∈ V p.1) (hj : x ∈ V p.2),
      L p.1 ⟨x, hi⟩ - L p.2 ⟨x, hj⟩ = n * (2 * π) := by
    rcases p with ⟨i, j⟩
    by_cases he : (V i ∩ V j).Nonempty
    · obtain ⟨u, hu⟩ := h i j he
      have := isConnected_iff_connectedSpace.mp (hc i)
      have := isConnected_iff_connectedSpace.mp (hc j)
      obtain ⟨n, hn⟩ := exists_int_of_exp_eq (L i)
        (u.comp (ContinuousMap.inclusion subset_union_left))
        (fun z ↦ (hL i z).trans (hu ⟨z, Or.inl z.property⟩).symm)
      obtain ⟨m, hm⟩ := exists_int_of_exp_eq (L j)
        (u.comp (ContinuousMap.inclusion subset_union_right))
        (fun z ↦ (hL j z).trans (hu ⟨z, Or.inr z.property⟩).symm)
      refine ⟨n - m, fun x hi hj ↦ ?_⟩
      rw [Int.cast_sub, sub_mul, ← hn ⟨x, hi⟩, ← hm ⟨x, hj⟩]
      exact (sub_sub_sub_cancel_right _ _ _).symm
    · exact ⟨0, fun x hi hj ↦ (he ⟨x, hi, hj⟩).elim⟩
  choose N hN using hN
  exact ⟨L, N, hL, fun i j ↦ hN (i, j)⟩

/-- On a compact locally connected metric space with common argument
neighbourhoods one finite cover controls the differences for every
circle-valued map. -/
theorem HasLocalArguments.exists_finite_cover [PseudoMetricSpace X] [CompactSpace X]
    [LocallyConnectedSpace X] (h : HasLocalArguments X) :
    ∃ (I : Type u) (_ : Finite I) (V : I → Set X), (∀ x, ∃ i, V i ∈ 𝓝 x) ∧
      ∀ f : C(X, Circle), ∃ (L : ∀ i, C(V i, ℝ)) (N : I × I → ℤ),
        (∀ i (x : V i), Circle.exp (L i x) = f x) ∧
        ∀ i j x (hi : x ∈ V i) (hj : x ∈ V j),
          L i ⟨x, hi⟩ - L j ⟨x, hj⟩ = N (i, j) * (2 * π) := by
  unfold HasLocalArguments at h
  choose U hu hU using h
  obtain ⟨I, hI, V, ho, hc, hcov, hp⟩ :=
    exists_finite_connected_refinement U (fun x ↦ ⟨x, hu x⟩)
  refine ⟨I, hI, V, fun x ↦ (hcov x).imp fun i hi ↦ (ho i).mem_nhds hi, fun f ↦ ?_⟩
  apply exists_arguments_with_integer_transitions V hc f
  intro i j he
  obtain ⟨k, hk⟩ := hp i j he
  obtain ⟨u, hu⟩ := hU k f
  exact ⟨u.comp (ContinuousMap.inclusion hk), fun z ↦ hu ⟨z, hk z.property⟩⟩

end TopologyByExample
