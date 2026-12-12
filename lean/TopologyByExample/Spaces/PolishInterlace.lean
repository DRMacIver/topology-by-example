/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Group.Pointwise.Interval
public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Interlaced compact and open intervals

At the right endpoint of a closed interval, two sequences of intervals accumulate
from the right. The closed intervals together with the original interval form
a compact set. The open intervals lie in its complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped Pointwise

namespace TopologyByExample.PolishInterlace

/-- The scales of the blocks. -/
def scale (n : ℕ) : ℝ := (1 / 8 : ℝ) ^ n

/-- The convergent sequence of scales together with its limit. -/
def T := insert 0 (range scale)

/-- The compact part, including the original interval. -/
def K := Icc (-1 : ℝ) 0 ∪ T * Icc 1 2

/-- A compact set of blocks for the intervening open intervals. -/
def F := T * Icc (3 : ℝ) 5

/-- The interlaced set of real numbers. -/
def S := K ∪ (interior F ∩ Ioi 0)

/-- The interlaced intervals with the real subspace topology. -/
abbrev Space := ↥S

private theorem scale_pos (n : ℕ) : 0 < scale n := by
  unfold scale
  positivity

private theorem scale_tendsto : Tendsto scale atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)

private theorem compact_T : IsCompact T := scale_tendsto.isCompact_insert_range

/-- The compact part of the construction is compact as a union of compact sets. -/
theorem hc : IsCompact K := isCompact_Icc.union (compact_T.mul isCompact_Icc)

private theorem compact_F : IsCompact F := compact_T.mul isCompact_Icc

/-- The compact part lies in the space. -/
theorem hK : K ⊆ S := subset_union_left

/-- The initial interval is contained in the space. -/
theorem hneg : Icc (-1 : ℝ) 0 ⊆ S := subset_union_left.trans hK

private theorem block_subset (n : ℕ) (a b : ℝ) :
    Icc (scale n * a) (scale n * b) ⊆ T * Icc a b := by
  rw [← image_mul_left_Icc' (scale_pos n)]
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨_, Or.inr (mem_range_self n), _, hx, rfl⟩

private theorem block_bounds {x a b : ℝ} (hx : x ∈ T * Icc a b) (hp : x ≠ 0) :
    ∃ n, x ∈ Icc (scale n * a) (scale n * b) := by
  obtain ⟨t, ht, u, hu, rfl⟩ := hx
  rcases ht with rfl | ⟨n, rfl⟩
  · exact (hp (zero_mul u)).elim
  exact ⟨n, mul_le_mul_of_nonneg_left hu.1 (scale_pos n).le,
    mul_le_mul_of_nonneg_left hu.2 (scale_pos n).le⟩

private theorem separate {x : ℝ} (hx : x ∈ K) (hp : 0 < x) : x ∉ F := by
  intro hf
  obtain ⟨n, hn, hn'⟩ := block_bounds (Or.resolve_left hx fun h ↦ hp.not_ge h.2) hp.ne'
  obtain ⟨m, hm, hm'⟩ := block_bounds hf hp.ne'
  rcases le_or_gt m n with h | h
  · have he : scale n ≤ scale m := pow_le_pow_of_le_one (by norm_num) (by norm_num) h
    linarith [scale_pos m]
  · have he : scale m ≤ scale (n + 1) :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) h
    rw [show scale (n + 1) = scale n * (1 / 8) by exact pow_succ _ _] at he
    linarith [scale_pos n]

/-- Each positive point of the compact part has a relative neighbourhood in it. -/
theorem ho : ∀ x ∈ K, 0 < x → ∃ ε > 0, ∀ y ∈ S, |y - x| < ε → y ∈ K := by
  intro x hx hp
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp
    (compact_F.isClosed.isOpen_compl.mem_nhds (separate hx hp))
  refine ⟨ε, hε, fun y hy hd ↦ Or.resolve_right hy fun h ↦ ?_⟩
  exact he (show y ∈ Metric.ball x ε by rwa [Metric.mem_ball, Real.dist_eq]) (interior_subset h.1)

/-- Positive points of the compact part occur arbitrarily close to zero. -/
theorem hk : ∀ ε > 0, ∃ x ∈ K, x ∈ Ioo 0 ε := by
  intro ε hε
  obtain ⟨n, hn⟩ := (scale_tendsto.eventually (gt_mem_nhds hε)).exists
  exact ⟨scale n, Or.inr ⟨_, Or.inr (mem_range_self n), 1, by simp, mul_one _⟩, scale_pos n, hn⟩

/-- The intervening open intervals also accumulate at zero. -/
theorem hq : ∀ ε > 0, ∃ x ∈ S, x ∈ Ioo 0 ε ∧ x ∉ K := by
  intro ε hε
  obtain ⟨n, hn⟩ := (scale_tendsto.eventually (gt_mem_nhds (show 0 < ε / 4 by positivity))).exists
  have hp := scale_pos n
  have hi : scale n * 4 ∈ interior F :=
    mem_interior_iff_mem_nhds.mpr
      (mem_of_superset (Ioo_mem_nhds (show scale n * 3 < scale n * 4 by linarith)
        (show scale n * 4 < scale n * 5 by linarith))
        (Ioo_subset_Icc_self.trans (block_subset n 3 5)))
  have hpos : 0 < scale n * 4 := by positivity
  refine ⟨_, Or.inr ⟨hi, hpos⟩, ⟨hpos, ?_⟩, fun h ↦ separate h hpos (interior_subset hi)⟩
  change scale n < ε / 4 at hn
  linarith

private theorem open_part : IsOpen (interior F ∩ Ioi 0) := isOpen_interior.inter isOpen_Ioi

private theorem neighbourhood {x : ℝ} (hx : x ∈ S) (hn : x ∉ K) : S ∈ 𝓝 x :=
  mem_of_superset (open_part.mem_nhds (Or.resolve_left hx hn)) subset_union_right

/-- Every point outside the compact part has a left interval in the space. -/
theorem hl {δ : ℝ} : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K → ∃ a, a < x ∧ Icc a x ⊆ S := by
  intro x hx _ hn
  obtain ⟨l, u, ⟨hl, hu⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (neighbourhood hx hn)
  obtain ⟨a, ha, hax⟩ := exists_between hl
  exact ⟨a, hax, fun _ h ↦ hs ⟨ha.trans_le h.1, h.2.trans_lt hu⟩⟩

/-- Every point outside the compact part is approached from the right. -/
theorem hr {δ : ℝ} : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K →
    ∀ ε > 0, ∃ y ∈ S, y ∈ Ioo x (x + ε) := by
  intro x hx _ hn ε hε
  obtain ⟨l, u, ⟨hl, hu⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (neighbourhood hx hn)
  obtain ⟨y, hy, hy'⟩ := exists_between (lt_min hu (lt_add_of_pos_right x hε))
  exact ⟨y, hs ⟨hl.trans hy, hy'.trans_le (min_le_left _ _)⟩, hy, hy'.trans_le (min_le_right _ _)⟩

/-- The left endpoint belongs to the space. -/
theorem nonempty : Nonempty Space := ⟨⟨-1, hneg (by simp)⟩⟩

/-- The inclusion is an embedding. -/
theorem embeddableInRealLine : EmbeddableInRealLine Space :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- A closed set and an open set together form a Gδ subspace of the real line. -/
theorem completelyMetrizable : IsCompletelyMetrizableSpace Space :=
  (hc.isClosed.isGδ.union open_part.isGδ).isCompletelyMetrizableSpace

/-- The open part of the space is σ-compact, as is the whole space. -/
theorem sigmaCompact : SigmaCompactSpace Space := by
  have := open_part.locallyCompactSpace
  obtain ⟨L, hl, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (inferInstance : SigmaCompactSpace ↥(interior F ∩ Ioi 0))
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  refine ⟨fun n ↦ K ∪ L n, fun n ↦ hc.union (hl n), ?_⟩
  rw [← union_iUnion, he]
  rfl

/-- The initial interval is nondegenerate and connected. -/
theorem not_totallyDisconnected : ¬ TotallyDisconnectedSpace Space := by
  intro h
  have ht := totallyDisconnectedSpace_subtype_iff.mp h _ hneg isPreconnected_Icc
  exact (show (-1 : ℝ) ≠ 0 by norm_num)
    (ht (show (-1 : ℝ) ∈ Icc (-1) 0 by simp) (show (0 : ℝ) ∈ Icc (-1) 0 by simp))

private theorem interval_through {x : ℝ} (hx : x ∈ S) :
    ∃ a b : ℝ, a < b ∧ x ∈ Icc a b ∧ Icc a b ⊆ S := by
  by_cases he : x = 0
  · exact ⟨-1, 0, by norm_num, by simp [he], hneg⟩
  rcases hx with (h | h) | h
  · exact ⟨-1, 0, by norm_num, h, hneg⟩
  · obtain ⟨n, hn⟩ := block_bounds h he
    exact ⟨_, _, by linarith [scale_pos n], hn,
      (block_subset n 1 2).trans (subset_union_right.trans hK)⟩
  · obtain ⟨l, u, ⟨hl, hu⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (open_part.mem_nhds h)
    obtain ⟨a, ha, hax⟩ := exists_between hl
    exact ⟨a, x, hax, ⟨hax.le, le_rfl⟩,
      fun _ hy ↦ Or.inr (hs ⟨ha.trans_le hy.1, hy.2.trans_lt hu⟩)⟩

/-- Every point belongs to a nondegenerate interval in the subspace. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨a, b, hab, hxab, hs⟩ := interval_through x.property
  let A := (Subtype.val : Space → ℝ) ⁻¹' Icc a b
  have he : Subtype.val '' A = Icc a b := image_preimage_eq_of_subset (by
    rwa [Subtype.range_val])
  have ha : IsPreconnected A :=
    IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ isPreconnected_Icc)
  have hsub := ha.subset_isClopen ⟨isClosed_singleton, hx⟩ ⟨x, hxab, rfl⟩
  have hsing : Icc a b ⊆ {x.val} := by
    rw [← he]
    exact (image_mono hsub).trans image_singleton.subset
  exact hab.ne ((mem_singleton_iff.mp (hsing (left_mem_Icc.mpr hab.le))).trans
    (mem_singleton_iff.mp (hsing (right_mem_Icc.mpr hab.le))).symm)

/-- Points inside the initial interval have a compact neighbourhood. -/
theorem not_nowhereLocallyCompact : ¬ NowhereLocallyCompactSpace Space := by
  intro h
  let A := (Subtype.val : Space → ℝ) ⁻¹' Icc (-1) 0
  have he : Subtype.val '' A = Icc (-1) 0 := image_preimage_eq_of_subset (by
    rw [Subtype.range_val]
    exact hneg)
  have ha : IsCompact A := IsInducing.subtypeVal.isCompact_iff.mpr (he.symm ▸ isCompact_Icc)
  let x : Space := ⟨-1 / 2, hneg (by constructor <;> norm_num)⟩
  have hx : x ∈ interior A :=
    mem_interior_iff_mem_nhds.mpr (continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (Icc_mem_nhds (show (-1 : ℝ) < x.val by norm_num [x]) (show x.val < 0 by norm_num [x])))
  exact (h.out A ha ▸ hx : x ∈ (∅ : Set Space))

end TopologyByExample.PolishInterlace
