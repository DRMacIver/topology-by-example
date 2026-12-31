/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Centres
import Mathlib.Tactic.Linarith

/-!
# Separated intervals along the axis

Small intervals around the chosen points leave gaps in the possible
distances to a prescribed compact nowhere dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Components

open Metric

variable {K : Set ℝ}

/-- Open intervals chosen about these centres within well separated
ranges of distances to K. -/
structure Intervals (K : Set ℝ) extends Centres K where
  /-- Radii of the intervals. -/
  r : ℕ → ℝ
  /-- Each interval has positive radius. -/
  hr : ∀ n, 0 < r n
  /-- The intervals lie in the available part of the axis, with
  distances to K between half and three halves the centre distance. -/
  band : ∀ n, ∀ x ∈ ball (q n) (r n), x ∈ Ioo (-1 : ℝ) 1 ∧
    infDist (q n) K / 2 < infDist x K ∧ infDist x K < 3 * infDist (q n) K / 2

/-- The distance bounds are open conditions on an interval around
each centre. -/
theorem intervals (A : Centres K) : Nonempty (Intervals K) := by
  let V (n : ℕ) := Ioo (-1 : ℝ) 1 ∩ (fun x ↦ infDist x K) ⁻¹'
    Ioo (infDist (A.q n) K / 2) (3 * infDist (A.q n) K / 2)
  have h (n) : V n ∈ 𝓝 (A.q n) := by
    refine (isOpen_Ioo.inter (isOpen_Ioo.preimage (continuous_infDist_pt K))).mem_nhds
      ⟨A.inside n, half_lt_self (A.pos n), ?_⟩
    linarith [A.pos n]
  choose r hr hsub using fun n ↦ Metric.mem_nhds_iff.mp (h n)
  exact ⟨⟨A, r, hr, hsub⟩⟩

namespace Intervals

variable (A : Intervals K)

/-- Distance to K of the nth centre. -/
noncomputable def d (n : ℕ) := infDist (A.q n) K

/-- The open part of the prescribed closed set. -/
def region : Set ℝ := ⋃ n, ball (A.q n) (A.r n)

/-- The region is open. -/
theorem isOpen : IsOpen A.region := isOpen_iUnion fun _ ↦ isOpen_ball

/-- The region contains the centres. -/
theorem mem (n : ℕ) : A.q n ∈ A.region :=
  mem_iUnion.mpr ⟨n, mem_ball_self (A.hr n)⟩

/-- Every point of K lies in the closure of this region. -/
theorem near_region : K ⊆ closure A.region :=
  A.near.trans (closure_mono (range_subset_iff.mpr A.mem))

/-- The region avoids K. -/
theorem disjoint : Disjoint K A.region := by
  refine disjoint_left.mpr fun x hx hu ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact ((half_pos (A.pos n)).trans (A.band n x hn).2.1).ne' (infDist_zero_of_mem hx)

/-- The prescribed closure stays in the axis interval. -/
theorem bounded : closure A.region ⊆ Icc (-1 : ℝ) 1 := by
  refine closure_minimal ?_ isClosed_Icc
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact Ioo_subset_Icc_self (A.band n x hn).1

/-- The centre distances decrease. -/
theorem anti : StrictAnti A.d := by
  refine strictAnti_nat_of_succ_lt fun n ↦ ?_
  unfold d
  linarith [A.pos (n + 1), A.gap n]

/-- The distance gaps around K persist in the closure. -/
theorem gap_closure (n : ℕ) {x : ℝ} (hx : x ∈ closure A.region) :
    infDist x K ≤ 3 * A.d (n + 1) / 2 ∨ A.d n / 2 ≤ infDist x K := by
  have hc := continuous_infDist_pt K
  have hk : IsClosed {y | infDist y K ≤ 3 * A.d (n + 1) / 2 ∨ A.d n / 2 ≤ infDist y K} :=
    (isClosed_le hc continuous_const).union (isClosed_le continuous_const hc)
  refine closure_minimal ?_ hk hx
  intro y hy
  obtain ⟨m, hm⟩ := mem_iUnion.mp hy
  obtain ⟨_, hl, hu⟩ := A.band m y hm
  rcases le_or_gt m n with h|h
  · right
    exact le_trans (div_le_div_of_nonneg_right (A.anti.antitone h) (by norm_num)) hl.le
  left
  have he := A.anti.antitone (Nat.succ_le_of_lt h)
  change infDist y K ≤ 3 * A.d (n + 1) / 2
  change infDist y K < 3 * A.d m / 2 at hu
  linarith

end Intervals

end Components

end TopologyByExample.LuzinResolution
