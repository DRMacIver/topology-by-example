/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Solutions.TbeOp4512.Cells
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# TBE-OP-4512: games of length `ω₁` on metrizable spaces

We prove `proved : FedorchukMetricSelectiveGameLengthLeOmegaOne`. The strategy built here wins
the game of length `ω₁` on every metrizable space for every family of open covers; neither the
refinement-closure hypothesis nor the existence of a winning strategy of some length is used.

At countably many scales take locally finite families of bumps subordinate to balls.
Cut all the bumps at a common threshold. At each point there are only countably many
exceptional positive thresholds and the atoms of finitely many scales shrink to the point.
This supplies a winning strategy lasting at most the first uncountable ordinal.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter TopologicalSpace Topology Function Metric
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4512

private abbrev Stage := (Ordinal.omega 1 : Ordinal.{0}).ToType

private theorem stage_card : Cardinal.mk Stage = Cardinal.aleph 1 := by
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private instance : Uncountable Stage := Cardinal.aleph0_lt_mk_iff.mp (by
  rw [stage_card]
  exact Cardinal.aleph0_lt_aleph_one)

private def threshold : Stage ↪ Ioo (0 : ℝ) 1 :=
  Classical.choice ((Cardinal.le_def _ _).mp (by
    rw [stage_card, Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.aleph_one_le_continuum))

private def labels {X : Type} [TopologicalSpace X] (f : BumpCovering X X) (t : ℝ) (x : X) :
    Set X := {i | t < f i x}

private theorem labels_near {X : Type} [TopologicalSpace X] (f : BumpCovering X X)
    {t : ℝ} (ht : 0 < t) (x : X) (hx : ∀ i, f i x ≠ t) :
    ∀ᶠ y in 𝓝 x, labels f t y = labels f t x := by
  obtain ⟨U, hU, hfin⟩ := f.locallyFinite x
  let J := {i | (support (f i) ∩ U).Nonempty}
  have hnear (i : X) : ∀ᶠ y in 𝓝 x, t < f i y ↔ t < f i x := by
    rcases lt_or_gt_of_ne (hx i) with hl | hr
    · filter_upwards [(isOpen_lt (f i).continuous continuous_const).mem_nhds hl] with y hy
      simp [not_lt_of_gt hl, not_lt_of_gt hy]
    · filter_upwards [(isOpen_lt continuous_const (f i).continuous).mem_nhds hr] with y hy
      simp [hr, hy]
  have hJ : ∀ᶠ y in 𝓝 x, ∀ i ∈ J, t < f i y ↔ t < f i x :=
    hfin.eventually_all.mpr fun i _ => hnear i
  filter_upwards [hU, hJ] with y hy hsign
  ext i
  by_cases hi : i ∈ J
  · exact hsign i hi
  · have he (z : X) (hz : z ∈ U) : f i z = 0 := by
      by_contra hn
      exact hi ⟨z, hn, hz⟩
    simp [labels, he y hy, he x (mem_of_mem_nhds hU), ht.le.not_gt]

private def radius (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

private theorem bumps_exist (X : Type) [MetricSpace X] (n : ℕ) :
    ∃ f : BumpCovering X X, f.IsSubordinate (fun x => ball x (radius n)) :=
  BumpCovering.exists_isSubordinate isClosed_univ _ (fun _ => isOpen_ball)
    (fun x _ => mem_iUnion.mpr ⟨x, mem_ball_self (radius_pos _)⟩)

private theorem fine_atoms {X : Type} [MetricSpace X] (f : ℕ → BumpCovering X X)
    (hf : ∀ n, (f n).IsSubordinate (fun x => ball x (radius n))) {t : ℝ}
    (ht : t ∈ Ioo (0 : ℝ) 1) (U : Set (Set X)) (hU : ∀ W ∈ U, IsOpen W)
    (hc : ⋃₀ U = univ) (x : X) : ∃ n, ∃ W ∈ U, cell (fun n => labels (f n) t) n x ⊆ W := by
  obtain ⟨W, hw, hx⟩ := hc.ge (mem_univ x)
  obtain ⟨ε, he, hε⟩ := Metric.isOpen_iff.mp (hU W hw) x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos he)
  change radius n < ε / 2 at hn
  let i := (f n).ind x (mem_univ x)
  have h1 : f n i x = 1 := (f n).ind_apply x _
  have hb (y : X) (hy : t < f n i y) : dist y i < radius n :=
    hf n i (subset_closure (show y ∈ support (f n i) from (ht.1.trans hy).ne'))
  have hix : i ∈ labels (f n) t x := by
    change t < f n i x
    rw [h1]
    exact ht.2
  refine ⟨n, W, hw, fun y hy => hε ?_⟩
  have hiy : i ∈ labels (f n) t y := by
    have he : labels (f n) t y = labels (f n) t x := hy n le_rfl
    exact he.symm ▸ hix
  have hyi := hb y hiy
  have hxi := hb x hix
  rw [dist_comm x i] at hxi
  exact (dist_triangle y i x).trans_lt (by linarith)

private theorem exists_good_stage {X : Type} [TopologicalSpace X] (f : ℕ → BumpCovering X X)
    (x : X) : ∃ j : Stage, ∀ n i, f n i x ≠ (threshold j : ℝ) := by
  let S := ⋃ n, (fun i => f n i x) '' {i | f n i x ≠ 0}
  have hc : S.Countable := countable_iUnion fun n => ((f n).point_finite x).countable.image _
  have hi : Injective (fun j => (threshold j : ℝ)) := Subtype.val_injective.comp threshold.injective
  obtain ⟨j, hj⟩ := nonempty_compl.mpr (show (fun j => (threshold j : ℝ)) ⁻¹' S ≠ univ
    from fun h => not_countable_univ (h ▸ hc.preimage hi))
  refine ⟨j, fun n i e => hj (mem_iUnion.mpr ⟨n, i, ?_, e⟩)⟩
  change f n i x ≠ 0
  exact e.symm ▸ (threshold j).property.1.ne'

private theorem metric_game (X : Type) [MetricSpace X] (A : Set (Set (Set X)))
    (ha : ∀ U ∈ A, (∀ W ∈ U, IsOpen W) ∧ ⋃₀ U = univ) :
    QagtPartQ1.TwoWinsSelectiveGame (Ordinal.omega 1) A := by
  classical
  choose f hf using bumps_exist X
  let lab (j : Stage) (n : ℕ) := labels (f n) (threshold j : ℝ)
  have move (j : Stage) (U : ↥A) := stopping_refinement (lab j) U.val
    (fine_atoms f hf (threshold j).property U.val (ha _ U.property).1 (ha _ U.property).2)
  choose V hv hd hcov using move
  let s (j : Stage) (H : {i : Stage // i ≤ j} → Set (Set X)) :=
    if h : H ⟨j, le_rfl⟩ ∈ A then V j ⟨_, h⟩ else ∅
  refine ⟨s, ?_⟩
  intro W hW
  have he (j : Stage) : s j (fun i => W i.val) = V j ⟨W j, hW j⟩ := by simp [s, hW]
  constructor
  · intro j
    rw [he]
    exact ⟨hv j _, hd j _⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := exists_good_stage f x
    apply mem_iUnion.mpr
    refine ⟨j, ?_⟩
    rw [he]
    apply hcov
    intro n
    apply mem_interior_iff_mem_nhds.mpr
    change ∀ᶠ y in 𝓝 x, ∀ k ≤ n, lab j k y = lab j k x
    exact (finite_Iic n).eventually_all.mpr fun k _ =>
      labels_near _ (threshold j).property.1 _ (hj k)

/-- In every metrizable space Player TWO can cover all points in the first uncountably
many innings of the selective-screenability game on open covers. -/
theorem proved : QagtPartQ1.FedorchukMetricSelectiveGameLengthLeOmegaOne := by
  intro X _ A hX hA _ _
  let _ := metrizableSpaceMetric X
  exact metric_game X A hA

end TopologyByExample.OpenProblems.Solutions.TbeOp4512
