/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.BridgeSeam
public import TopologyByExample.OpenProblems.Resolved.GridDegree
import TopologyByExample.OpenProblems.Resolved.PinchForce
import TopologyByExample.OpenProblems.Resolved.GridWing
import TopologyByExample.OpenProblems.Resolved.Pinch
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import Mathlib.Tactic

/-!
# A compact space whose small inductive dimension is less than its Dimensionsgrad

There is a compact Hausdorff space with small inductive dimension at most two whose Brouwer
Dimensionsgrad is greater than two. The interval is mapped onto a compact metrizable space such that
two closed sets cannot be separated without separating the points of some fibre in a prescribed
way. To the product of this space and the interval many sequences of bridges are glued. The bridges
of one sequence converge to a copy of the interval with glued blocks, which has Dimensionsgrad two,
and which is the union of two closed connected sets of large inductive dimension one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SmallDegree

open ClosedUnions Brouwer Solutions.TbeOp1242

theorem smallRims_deg (t : ℕ → unitInterval) : Bridge.SmallRims (Grid.Deg t) := by
  have hW : LargeInductiveDimLe 2 (Grid.Deg t) :=
    largeInductiveDimLe_of_closed_union 1 (fun i : Fin (2 ^ 1) ↦ Grid.wing t (decide (i = 0)))
      (univ_subset_iff.1 ((Grid.wing_union (t := t)).ge.trans (union_subset
        (subset_iUnion_of_subset 0 subset_rfl) (subset_iUnion_of_subset 1 subset_rfl))))
      (fun i ↦ Grid.isClosed_wing _)
      fun i ↦ (cut_succ_iff (Grid.isClosed_wing _)).1 (Grid.cut_wing _)
  intro y O hO hy
  obtain ⟨U, hU, hyU, hUO⟩ := normal_exists_closure_subset (isClosed_singleton (x := y)) hO
    (singleton_subset_iff.2 hy)
  obtain ⟨V, hV, hyV, hVU, h⟩ := hW {y} U isClosed_singleton hU hyU
  refine ⟨V, hV, hyV rfl, (closure_mono hVU).trans hUO, ?_⟩
  rw [← hV.frontier_eq]
  exact (cut_succ_iff isClosed_frontier).2 h

/-- The construction for a space covered by two closed connected sets. -/
theorem exists_total {S : Type} [TopologicalSpace S] [CompactSpace S] [T2Space S]
    {C : Bool → Set S} {q₀ : S} (hR : Bridge.SmallRims S) (hC : ∀ c, IsClosed (C c))
    (hC2 : ∀ c, Cut 2 (C c)) (hCu : ⋃ c, C c = univ) (hq : ∀ c, q₀ ∈ C c)
    (hCp : ∀ c, IsPreconnected (C c)) (hS : IsPreconnected (univ : Set S))
    (hSd : ¬Dg 2 (univ : Set S)) : ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧
      T2Space X ∧ SmallInductiveDimLe 2 X ∧ ¬Dg 3 (univ : Set X) := by
  obtain ⟨A⟩ := Pinch.exists_pinch Bool
  exact ⟨Pinch.Total A C q₀, inferInstance, inferInstance, inferInstance,
    Pinch.small_total hR hC hC2, Pinch.not_dg_three hC hCu hq hCp hS hSd⟩

/-- Resolution of 4017: a compact Hausdorff space with `ind X ≤ 2 < Dg X`. -/
theorem op4017 : Opit2Ch57To70.ChatyrkoCompactSmallIndLtBrouwerDg := by
  obtain ⟨t, ht⟩ := Grid.exists_dense
  obtain ⟨X, _, h1, h2, h3, h4⟩ := exists_total (smallRims_deg t) Grid.isClosed_wing
    Grid.cut_wing (by
      rw [← Grid.wing_union, union_eq_iUnion]
      exact iUnion_congr fun s ↦ by cases s <;> rfl) (fun s ↦ Grid.pt_mem_wing s 0)
    Grid.isPreconnected_wing Grid.isPreconnected_deg (Grid.not_dg_two ht)
  exact ⟨X, inferInstance, 2, h1, h2, h3, fun h ↦ h4 (brouwerDgLe_iff.1 h)⟩

end TopologyByExample.OpenProblems.Resolved.SmallDegree
