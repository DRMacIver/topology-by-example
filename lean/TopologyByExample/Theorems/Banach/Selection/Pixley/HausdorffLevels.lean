/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Hausdorff
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Deficit
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Levels

/-!
# Hausdorff continuity of weighted shells on a compactified sum

On each level use continuous weights. If the thresholds tend to
zero the field extends continuously at the extra point by allowing
the entire positive box.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint Metric
open scoped lp unitInterval

namespace TopologyByExample.Banach

variable {K : ℕ → Type*} [∀ n, TopologicalSpace (K n)]
  [∀ n, CompactSpace (K n)] [∀ n, T2Space (K n)]

/-- Check Hausdorff continuity on the levels, with a uniform
estimate for all points of every sufficiently late level. -/
theorem hausdorffContinuous_of_levels {Y : Type*} [MetricSpace Y]
    {F : OnePoint (Σ n, K n) → Set Y}
    (hl : ∀ n, HausdorffContinuous (F ∘ sumLevel K n))
    (hi : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ x,
      F ∞ ⊆ thickening ε (F (sumLevel K n x)) ∧ F (sumLevel K n x) ⊆ thickening ε (F ∞)) :
    HausdorffContinuous F := by
  intro x ε hp
  rcases eq_or_ne x ∞ with rfl | h
  · exact mem_nhds_infty_of_eventually_levels
      ⟨self_subset_thickening hp _, self_subset_thickening hp _⟩ (hi ε hp)
  obtain ⟨⟨n, y⟩, rfl⟩ := OnePoint.ne_infty_iff_exists.mp h
  obtain ⟨U, hu, ho, hy⟩ := mem_nhds_iff.mp (hl n y ε hp)
  exact mem_of_superset (((isOpenEmbedding_sumLevel n).isOpenMap _ ho).mem_nhds
    ⟨y, hy, rfl⟩) (by rintro _ ⟨z, hz, rfl⟩; exact hu hz)

namespace Pixley

/-- Unit weights may occur at different labels at different points. -/
theorem hausdorffContinuous_weightedShell {L ι J : Type*} [TopologicalSpace L] [Fintype J]
    (e : J ↪ ι) {w : L → J → I} {a : ℝ} (ha : a ≤ 1)
    (hw : ∀ i, Continuous fun x ↦ w x i) (hi : ∀ x, ∃ i, w x i = 1) :
    HausdorffContinuous fun x ↦ weightedShell e (w x) a := by
  intro x ε hp
  have hc : Continuous fun y ↦ ∑ i, dist (w x i) (w y i) :=
    continuous_finsetSum _ fun i _ ↦ continuous_const.dist (hw i)
  have hsmall : ∀ᶠ y in 𝓝 x, ∑ i, dist (w x i) (w y i) < ε ^ 2 :=
    hc.continuousAt.eventually_lt_const (by simp [sq_pos_of_pos hp])
  filter_upwards [hsmall] with y hy
  obtain ⟨i, hi'⟩ := hi x
  obtain ⟨j, hj⟩ := hi y
  refine ⟨fun _ hz ↦ mem_thickening_iff.mpr (near_weightedShell_of_weights hj ha hz hp hy),
    fun _ hz ↦ mem_thickening_iff.mpr (near_weightedShell_of_weights hi' ha hz hp ?_)⟩
  simpa only [dist_comm] using hy

variable {ι : Type*} {J : ℕ → Type*} [∀ n, Fintype (J n)]

/-- At the extra point the lower bound on the weighted sum disappears. -/
def weightedField (e : ∀ n, J n ↪ ι) (w : ∀ n, K n → J n → I)
    (a : ℕ → ℝ) (x : OnePoint (Σ n, K n)) : Set ℓ¹(ι, ℝ) :=
  x.elim (fullBox ι) fun z ↦ weightedShell (e z.1) (w z.1 z.2) (a z.1)

theorem hausdorffContinuous_weightedField (e : ∀ n, J n ↪ ι) {w : ∀ n, K n → J n → I}
    {a : ℕ → ℝ} (ha : ∀ n, a n ≤ 1) (ht : Tendsto a atTop (𝓝 0))
    (hw : ∀ n i, Continuous fun x ↦ w n x i) (hi : ∀ n x, ∃ i, w n x i = 1) :
    HausdorffContinuous (weightedField e w a) := by
  refine hausdorffContinuous_of_levels (fun n ↦
    hausdorffContinuous_weightedShell (e n) (ha n) (hw n) (hi n)) ?_
  intro ε hp
  filter_upwards [ht.eventually_lt_const (sq_pos_of_pos hp)] with n hn x
  obtain ⟨i, hi'⟩ := hi n x
  refine ⟨fun z hz ↦ mem_thickening_iff.mpr (near_weightedShell (e := e n) hi' (ha n)
    hz hp ?_), fun _ hz ↦ self_subset_thickening hp _ hz.1⟩
  exact (sub_le_self _ (weighted_nonneg _ _ _)).trans_lt hn

omit [∀ n, TopologicalSpace (K n)] [∀ n, CompactSpace (K n)] [∀ n, T2Space (K n)] in
theorem weightedField_properties (e : ∀ n, J n ↪ ι) {w : ∀ n, K n → J n → I}
    {a : ℕ → ℝ} (ha : ∀ n, a n ≤ 1) (hi : ∀ n x, ∃ i, w n x i = 1) :
    ∀ x, (weightedField e w a x).Nonempty ∧ IsClosed (weightedField e w a x) ∧
      Nonempty (ControlledRetraction (weightedField e w a x)) := by
  classical
  refine OnePoint.forall.mpr ⟨⟨⟨0, zero_mem_fullBox⟩, isClosed_fullBox,
    ⟨fullBoxRetraction _⟩⟩, ?_⟩
  rintro ⟨n, x⟩
  obtain ⟨i, hi'⟩ := hi n x
  exact ⟨⟨_, fillDeficit_mem (e := e n) hi' (ha n) zero_mem_fullBox⟩,
    isClosed_weightedShell _ _ _, ⟨weightedRetraction (e n) hi' (ha n)⟩⟩

end Pixley

end TopologyByExample.Banach
