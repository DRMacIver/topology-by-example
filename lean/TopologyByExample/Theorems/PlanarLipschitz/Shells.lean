/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Additive
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Summability of disjoint parts of a shrinking collar

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {r : ℕ → ℝ}

theorem summable_scales (hr : ∀ i, 0 < r i) (hd : ∀ i, 3 * r (i + 1) ≤ r i) :
    Summable r := by
  refine summable_of_ratio_norm_eventually_le (show (1 / 3 : ℝ) < 1 by norm_num)
    (.of_forall fun i ↦ ?_)
  rw [Real.norm_of_nonneg (hr _).le, Real.norm_of_nonneg (hr _).le]
  linarith [hd i]

/-- A compact set has finite total area in the regions between
distances rᵢ and 3rᵢ, as long as consecutive scales differ by a
factor of at least three. -/
theorem summable_shells (hk : IsCompact K) (hr : ∀ i, 0 < r i)
    (hd : ∀ i, 3 * r (i + 1) ≤ r i) :
    Summable fun i ↦ volume.real (shell K (r i)) := by
  let S := thickening (3 * r 0) K
  have hfin : volume S ≠ ∞ := hk.isBounded.thickening.measure_lt_top.ne
  have ha : Antitone r := antitone_nat_of_succ_le fun i ↦ by
    linarith [hd i, hr (i + 1)]
  have hs (i) : shell K (r i) ⊆ S :=
    sdiff_subset.trans (thickening_mono (by linarith [ha (Nat.zero_le i)]) K)
  have hd' {i j : ℕ} (h : i < j) : Disjoint (shell K (r i)) (shell K (r j)) := by
    have hle : 3 * r j ≤ r i := by linarith [ha (show i + 1 ≤ j from h), hd i]
    exact disjoint_left.mpr fun _ hi hj ↦ hi.2 (thickening_mono hle K hj.1)
  refine summable_of_sum_le (c := volume.real S) (fun _ ↦ measureReal_nonneg) fun F ↦ ?_
  have hp : (↑F : Set ℕ).PairwiseDisjoint (fun i ↦ shell K (r i)) := by
    intro i _ j _ hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hd' h
    · exact (hd' h).symm
  have hm (i) (_ : i ∈ F) : MeasurableSet (shell K (r i)) :=
    MeasurableSet.diff isOpen_thickening.measurableSet isOpen_thickening.measurableSet
  rw [← measureReal_biUnion_finset hp hm (fun i _ ↦ measure_ne_top_of_subset (hs i) hfin)]
  exact measureReal_mono (iUnion₂_subset fun i _ ↦ hs i) hfin

end TopologyByExample.PlanarLipschitz
