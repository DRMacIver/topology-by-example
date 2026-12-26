/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import Mathlib.Analysis.Convex.KreinMilman
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.LocallyConvex.WeakDual

/-!
# Krein–Milman for weakly compact sets

Apply Krein–Milman in the weak topology. Extreme points are unchanged by
the linear identification, and the closed convex hull is independent of
the choice of weak or norm topology. Thus every closed bounded convex
set in a reflexive space is the norm-closed convex hull of its extreme points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Bornology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {s : Set E}

/-- Krein–Milman for weakly compact convex subsets, with norm closure. -/
theorem closedConvexHull_extremePoints_of_isCompact_weak
    (hs : IsCompact (toWeakSpace ℝ E '' s)) (hc : Convex ℝ s) :
    closedConvexHull ℝ (s.extremePoints ℝ) = s := by
  let : LocallyConvexSpace ℝ (WeakSpace ℝ E) :=
    inferInstanceAs (LocallyConvexSpace ℝ (WeakBilin (topDualPairing ℝ E).flip))
  apply (toWeakSpace ℝ E).injective.image_injective
  rw [toWeakSpace_closedConvexHull_eq, image_extremePoints,
    closedConvexHull_eq_closure_convexHull]
  exact closure_convexHull_extremePoints hs (hc.linear_image (toWeakSpace ℝ E).toLinearMap)

/-- In a reflexive space every closed bounded convex set is the closed convex
hull of its extreme points. -/
theorem IsReflexive.closedConvexHull_extremePoints (h : IsReflexive E)
    (hs : IsClosed s) (hc : Convex ℝ s) (hb : IsBounded s) :
    closedConvexHull ℝ (s.extremePoints ℝ) = s :=
  closedConvexHull_extremePoints_of_isCompact_weak (h.isCompact_weak_image hs hc hb) hc

/-- Approximate a point of a closed convex hull by a finite nonempty convex combination. -/
theorem exists_fin_sum_of_mem_closedConvexHull {x : E} (hx : x ∈ closedConvexHull ℝ s)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (n : ℕ) (w : Fin (n + 1) → ℝ) (e : Fin (n + 1) → E),
      (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1 ∧ (∀ i, e i ∈ s) ∧ dist x (∑ i, w i • e i) < ε := by
  rw [closedConvexHull_eq_closure_convexHull] at hx
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp hx ε hε
  obtain ⟨ι, hι, w, e, hw, hw', he, rfl⟩ := mem_convexHull_iff_exists_fintype.mp hy
  cases hc : Fintype.card ι with
  | zero =>
    have := Fintype.card_eq_zero_iff.mp hc
    simp at hw'
  | succ n =>
    let σ := (Fintype.equivFinOfCardEq hc).symm
    exact ⟨n, w ∘ σ, e ∘ σ, fun i ↦ hw _, (σ.sum_comp w).trans hw', fun i ↦ he _,
      by simpa only [Function.comp_apply, σ.sum_comp (fun i ↦ w i • e i)] using hxy⟩

end TopologyByExample.Banach
