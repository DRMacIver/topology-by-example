/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakCluster
public import Mathlib.Analysis.LocallyConvex.AbsConvex
import TopologyByExample.Theorems.Banach.Reflexivity.KreinSeparable
import TopologyByExample.Theorems.Banach.Reflexivity.WeakApprox
import Mathlib.Analysis.Convex.Combination

/-!
# Krein's weak compact convex hull theorem

The closed convex hull of a relatively weakly compact set in a Banach
space is weakly compact. A sequence in the convex hull uses only
countably many original points, so the separable case suffices by
Eberlein–Šmulian. The same result holds for absolutely convex hulls.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped Pointwise

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {s : Set E}

/-- Relative weak compactness passes to the convex hull. -/
theorem isCompact_weak_closure_convexHull (h : IsCompact (closure (toWeakSpace ℝ E '' s))) :
    IsCompact (closure (toWeakSpace ℝ E '' convexHull ℝ s)) := by
  classical
  refine isCompact_weak_closure_iff_forall_cluster.mpr fun u hu ↦ ?_
  choose x hx he using hu
  have ht (n : ℕ) : ∃ t : Finset E, (t : Set E) ⊆ s ∧ x n ∈ convexHull ℝ (t : Set E) := by
    obtain ⟨t, hs, ht⟩ := mem_iUnion₂.mp
      ((convexHull_eq_union_convexHull_finite_subsets (R := ℝ) s) ▸ hx n)
    exact ⟨t, hs, ht⟩
  choose t hs ht' using ht
  let d := ⋃ n, (t n : Set E)
  have hd : d.Countable := countable_iUnion fun n ↦ (t n).countable_toSet
  have hc := h.of_isClosed_subset isClosed_closure
    (closure_mono (image_mono (show d ⊆ s from iUnion_subset hs)))
  have hh := isCompact_weak_closure_convexHull_of_separable hc hd.isSeparable
  refine isCompact_weak_closure_iff_forall_cluster.mp hh u fun n ↦ ⟨x n, ?_, he n⟩
  exact convexHull_mono (subset_iUnion (fun m ↦ (t m : Set E)) n) (ht' n)

/-- **Krein's theorem**. The norm-closed convex hull of a relatively
weakly compact set in a Banach space is weakly compact. -/
theorem isCompact_weak_closedConvexHull (h : IsCompact (closure (toWeakSpace ℝ E '' s))) :
    IsCompact (toWeakSpace ℝ E '' closure (convexHull ℝ s)) := by
  rw [(convex_convexHull ℝ s).toWeakSpace_closure ℝ]
  exact isCompact_weak_closure_convexHull h

/-- The closed absolutely convex hull of a relatively weakly compact set
in a Banach space is weakly compact. -/
theorem isCompact_weak_closedAbsConvexHull (h : IsCompact (closure (toWeakSpace ℝ E '' s))) :
    IsCompact (toWeakSpace ℝ E '' closedAbsConvexHull ℝ s) := by
  rw [closedAbsConvexHull_eq_closure_absConvexHull, ← convexHull_union_neg_eq_absConvexHull]
  apply isCompact_weak_closedConvexHull
  rw [image_union, closure_union]
  apply h.union
  have he : -s = (-ContinuousLinearMap.id ℝ E) '' s := by
    ext x
    exact ⟨fun hx ↦ ⟨-x, hx, neg_neg x⟩, by rintro ⟨y, hy, rfl⟩; exact neg_mem_neg.mpr hy⟩
  rw [he]
  exact isCompact_weak_closure_image h _

end TopologyByExample.Banach
