/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaCompletion

/-!
# Compact pairwise disjoint completed rows

The lower and upper envelopes along a continuous tilted row define a compact
band over a compact horizontal base. Distinct row levels give disjoint bands,
and each band has an explicit uniform vertical height bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.Conj5ThinSeed

variable {ι X : Type*}

/-- The band obtained by completing every radial jump along a tilted horizontal row. -/
def completedRow (coord g : X → ℝ) (z : ι → ℝ × ℝ) (a : ι → ℝ) (q : ℝ) : Set (X × ℝ) :=
  {p | lowerHeight z a (coord p.1, q + g p.1) ≤ p.2 ∧
    p.2 ≤ upperHeight z a (coord p.1, q + g p.1)}

/-- Every completed row meets every vertical fiber. -/
theorem completedRow_fiber_nonempty (coord g : X → ℝ) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (q : ℝ) (x : X) :
    ∃ y : ℝ, (x, y) ∈ completedRow coord g z a q :=
  ⟨lowerHeight z a (coord x, q + g x), le_rfl,
    lowerHeight_le_upperHeight z ha hs (coord x, q + g x)⟩

/-- Distinct input levels define disjoint completed rows. -/
theorem disjoint_completedRows (coord g : X → ℝ) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {q r : ℝ} (hqr : q ≠ r) :
    Disjoint (completedRow coord g z a q) (completedRow coord g z a r) := by
  apply disjoint_left.mpr
  intro p hpq hpr
  rcases lt_or_gt_of_ne hqr with h | h
  · have ht := upperHeight_lt_lowerHeight z ha hs (coord p.1)
      (add_lt_add_of_lt_of_le h (le_rfl : g p.1 ≤ g p.1))
    exact (not_lt_of_ge (hpr.1.trans hpq.2)) ht
  · have ht := upperHeight_lt_lowerHeight z ha hs (coord p.1)
      (add_lt_add_of_lt_of_le h (le_rfl : g p.1 ≤ g p.1))
    exact (not_lt_of_ge (hpq.1.trans hpr.2)) ht

/-- A bound on the tilt gives a common bounded height interval for a completed row. -/
theorem completedRow_height_bounds (coord g : X → ℝ) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a)
    {W : ℝ} (hg : ∀ x, |g x| ≤ W) (q : ℝ) {p : X × ℝ}
    (hp : p ∈ completedRow coord g z a q) :
    p.2 ∈ Icc (q - W - ∑' j, a j) (q + W + ∑' j, a j) := by
  have hL := abs_le.mp (lowerHeight_displacement z ha hs (coord p.1, q + g p.1))
  have hU := abs_le.mp (upperHeight_displacement z ha hs (coord p.1, q + g p.1))
  have hg' := abs_le.mp (hg p.1)
  constructor <;> linarith [hp.1, hp.2, hL.1, hU.2]

variable [TopologicalSpace X]

/-- Completed rows are closed because their bounding envelopes are semicontinuous. -/
theorem isClosed_completedRow {coord g : X → ℝ} (hc : Continuous coord) (hg : Continuous g)
    (z : ι → ℝ × ℝ) {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (q : ℝ) :
    IsClosed (completedRow coord g z a q) := by
  have hrow : Continuous (fun x ↦ (coord x, q + g x)) :=
    hc.prodMk (continuous_const.add hg)
  have hL := (lowerSemicontinuous_lowerHeight z ha hs).comp hrow
  have hU := (upperSemicontinuous_upperHeight z ha hs).comp hrow
  exact hL.isClosed_epigraph.inter hU.IsClosed_hypograph

/-- Every completed row over a compact base is compact. -/
theorem isCompact_completedRow [CompactSpace X] {coord g : X → ℝ}
    (hc : Continuous coord) (hg : Continuous g) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a)
    {W : ℝ} (hW : ∀ x, |g x| ≤ W) (q : ℝ) :
    IsCompact (completedRow coord g z a q) := by
  apply (isCompact_univ.prod
    (isCompact_Icc (a := q - W - ∑' j, a j) (b := q + W + ∑' j, a j))).of_isClosed_subset
      (isClosed_completedRow hc hg z ha hs q)
  intro p hp
  exact ⟨mem_univ _, completedRow_height_bounds coord g z ha hs hW q hp⟩

omit [TopologicalSpace X] in
/-- A completed row has vertical oscillation at most twice the tilt and weight bounds. -/
theorem completedRow_vertical_bound (coord g : X → ℝ) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a)
    {W : ℝ} (hW : ∀ x, |g x| ≤ W) (q : ℝ) {p r : X × ℝ}
    (hp : p ∈ completedRow coord g z a q) (hr : r ∈ completedRow coord g z a q) :
    dist p.2 r.2 ≤ 2 * (W + ∑' j, a j) := by
  have hp' := completedRow_height_bounds coord g z ha hs hW q hp
  have hr' := completedRow_height_bounds coord g z ha hs hW q hr
  rw [Real.dist_eq, abs_le]
  constructor <;> linarith [hp'.1, hp'.2, hr'.1, hr'.2]

end TopologyByExample.Conj5ThinSeed
