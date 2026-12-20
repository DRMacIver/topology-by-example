/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderTwoLifts
import all TopologyByExample.Theorems.DimensionOneCompactSupports
import Mathlib.GroupTheory.FreeGroup.CyclicallyReduced

/-!
# Compact supports in dimension at most one under symmetric specialization

If specialization is symmetric, a point in contact with a compact subset
of the core is indistinguishable from some point in that subset. The same
term of the decreasing family therefore misses the subset and its closure.
This gives order-two refinements and hence partial lifts through a free group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace TailDimension

/-- Under symmetric specialization, dimension at most one gives refinements
of order at most two over any compact subset. -/
theorem refine_of_r0 [DimAtMostOneSpace X] [R0Space X] (K : Set X) (hk : IsCompact K) :
    CoverSheetColour.BoundedRefinements K 1 := by
  classical
  apply boundedRefinements hk
  intro D hd hc he
  have hpt (x : X) : ∃ i, Disjoint (closure ({x} : Set X)) (D i) := by
    obtain ⟨i, hi⟩ := he x
    refine ⟨i, disjoint_left.mpr fun y hy hiy ↦ hi ?_⟩
    exact (specializes_iff_mem_closure.mpr hy).symm.mem_closed (hc i) hiy
  have hh := hk.inter_right (isClosed_core D)
  obtain ⟨i, hi⟩ := compact_bound hd hc he hh
  refine ⟨i, disjoint_left.mpr fun z hz hiz ↦ ?_⟩
  obtain ⟨x, hx, y, hy, hy'⟩ := contact hd hc hpt hh inter_subset_right hz
  have hyi := (specializes_iff_mem_closure.mpr hy').mem_closed (hc i) hiz
  exact disjoint_left.mp hi hx ((specializes_iff_mem_closure.mpr hy).symm.mem_closed (hc i) hyi)

end TailDimension

namespace LiftedGroups

/-- In dimension at most one, symmetric specialization lets local path
charts supply partial lifts of every fundamental group. -/
theorem of_r0 [DimAtMostOneSpace X] [R0Space X] (h : CWComplexes.SemilocallySimple X) :
    LiftedGroups X :=
  FreeCharts.partial_lifts h TailDimension.refine_of_r0

/-- The powers in a torsion relation form a finite set, so the relation
lifts to a free group. -/
theorem torsionFree_fundamental (h : LiftedGroups X) : TorsionFreeFundamentalGroupSpace X := by
  classical
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  let S := (Finset.range (n + 1)).image fun i ↦ g ^ i
  have hs (i : ℕ) (hi : i ≤ n) : g ^ i ∈ S :=
    Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hi), rfl⟩
  have he : 1 ∈ S := by simpa only [pow_zero] using hs 0 (Nat.zero_le _)
  have hg : g ∈ S := by simpa only [pow_one] using hs 1 (Nat.pos_of_ne_zero hn)
  obtain ⟨l, hl, hm⟩ := h x S
  have hl₁ : l 1 = 1 := by
    apply mul_left_cancel (a := l 1)
    rw [← hm 1 he 1 he (by simpa only [one_mul]), one_mul, mul_one]
  have hp (i : ℕ) (hi : i ≤ n) : l (g ^ i) = l g ^ i := by
    induction i with
    | zero => rw [pow_zero, pow_zero, hl₁]
    | succ i ih =>
      have hi' := Nat.le_of_succ_le hi
      rw [pow_succ, hm _ (hs i hi') _ hg (by rw [← pow_succ]; exact hs _ hi),
        ih hi', pow_succ]
  have ht : l g = 1 := (pow_eq_one_iff_left hn).mp (by rw [← hp n le_rfl, hgn, hl₁])
  exact (hl _ hg).symm.trans ((congrArg (FreeGroup.lift id) ht).trans (map_one _))

end LiftedGroups

end TopologyByExample
