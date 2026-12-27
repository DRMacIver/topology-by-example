/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Operator.Compact.Basic
public import Mathlib.Topology.Semicontinuity.Basic
public import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith

/-!
# Compact operators that detect the norm by lower bounds

Choose one norming functional for each point of a countable dense set.
Scaling them by summable positive constants gives a compact linear map
into Hilbert space. The norm is lower semicontinuous for the topology
induced by this map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Every strict lower bound on the norm is witnessed by a continuous
linear measurement of the image, bounded above by the norm everywhere. -/
def IsNormingMap (J : E →L[ℝ] F) : Prop :=
  ∀ x : E, ∀ a : ℝ, a < ‖x‖ →
    ∃ g : F →L[ℝ] ℝ, a < g (J x) ∧ ∀ y : E, g (J y) ≤ ‖y‖

theorem IsNormingMap.injective {J : E →L[ℝ] F} (h : IsNormingMap J) :
    Function.Injective J := by
  intro x y he
  by_contra hn
  obtain ⟨g, hg, -⟩ := h (x - y) 0 (norm_pos_iff.mpr (sub_ne_zero.mpr hn))
  simp [map_sub, he] at hg

theorem IsNormingMap.lowerSemicontinuous_norm {J : E →L[ℝ] F} (h : IsNormingMap J)
    {X : Type*} [TopologicalSpace X] {f : X → E} (hf : Continuous (fun x ↦ J (f x))) :
    LowerSemicontinuous (fun x ↦ ‖f x‖) := by
  intro x a ha
  obtain ⟨g, hg, hb⟩ := h (f x) a ha
  exact ((g.continuous.comp hf).continuousAt.eventually (lt_mem_nhds hg)).mono
    fun y hy ↦ lt_of_lt_of_le hy (hb _)

/-- A countable norming family of contractions on a separable normed space. -/
theorem exists_norming_sequence (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace E] : ∃ f : ℕ → E →L[ℝ] ℝ, (∀ n, ‖f n‖ ≤ 1) ∧
      ∀ x : E, ∀ a : ℝ, a < ‖x‖ → ∃ n, a < f n x := by
  let d := denseSeq E
  choose f hf he using fun n ↦ exists_dual_vector'' ℝ (d n)
  refine ⟨f, hf, fun x a ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq E) x
    ((‖x‖ - a) / 2) (half_pos (sub_pos.mpr ha))
  rw [dist_eq_norm] at hn
  have hb := (f n).le_opNorm (x - d n)
  rw [map_sub, he, Real.norm_eq_abs] at hb
  have hu := (neg_le_abs _).trans (hb.trans (mul_le_of_le_one_left (norm_nonneg _) (hf n)))
  change -(f n x - ‖d n‖) ≤ ‖x - d n‖ at hu
  change ‖x - d n‖ < _ at hn
  refine ⟨n, ?_⟩
  linarith [norm_le_norm_sub_add x (d n)]

/-- Every separable real normed space has a compact injective linear map
into ℓ² which still detects all strict lower bounds on norms. -/
theorem exists_compact_normingMap (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace E] :
    ∃ J : E →L[ℝ] lp (fun _ : ℕ ↦ ℝ) 2, IsCompactOperator J ∧ IsNormingMap J := by
  obtain ⟨f, hf, hn⟩ := exists_norming_sequence E
  let w := fun n : ℕ ↦ (1 / 2 : ℝ) ^ n
  have hw (n) : 0 < w n := by unfold w; positivity
  let L := fun n : ℕ ↦ lp.singleContinuousLinearMap ℝ (fun _ : ℕ ↦ ℝ) 2 n
  let A := fun n ↦ (L n).comp (w n • f n)
  have hs : Summable A := by
    refine Summable.of_norm_bounded (summable_geometric_of_lt_one
      (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)) fun n ↦ ?_
    apply (A n).opNorm_le_bound (hw n).le
    intro x
    change ‖lp.single (E := fun _ : ℕ ↦ ℝ) 2 n (w n • f n x)‖ ≤ w n * ‖x‖
    rw [lp.norm_single (by norm_num), norm_smul, Real.norm_eq_abs, abs_of_pos (hw n)]
    exact mul_le_mul_of_nonneg_left
      (((f n).le_opNorm x).trans (mul_le_of_le_one_left (norm_nonneg _) (hf n))) (hw n).le
  refine ⟨∑' i, A i, ?_, ?_⟩
  · apply isCompactOperator_of_tendsto hs.hasSum
    apply Eventually.of_forall
    intro s
    induction s using Finset.induction_on with
    | empty => simp [isCompactOperator_zero]
    | @insert n s h ih =>
      rw [Finset.sum_insert h]
      exact ((isCompactOperator_of_locallyCompactSpace_dom (w n • f n)).clm_comp (L n)).add ih
  · intro x a ha
    obtain ⟨i, hi⟩ := hn x a ha
    let g := (w i)⁻¹ • lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 i
    have hg (y : E) : g ((∑' n, A n) y) = f i y := by
      let G := g.comp (ContinuousLinearMap.apply ℝ _ y)
      change G (∑' n, A n) = _
      rw [G.map_tsum hs, tsum_eq_single i]
      · change (w i)⁻¹ * ((lp.single (E := fun _ : ℕ ↦ ℝ) 2 i (w i * f i y)) i) = _
        rw [lp.single_apply_self, inv_mul_cancel_left₀ (hw i).ne']
      · intro j hj
        change (w i)⁻¹ * ((lp.single (E := fun _ : ℕ ↦ ℝ) 2 j (w j * f j y)) i) = _
        rw [lp.single_apply_ne _ _ _ (Ne.symm hj), mul_zero]
    refine ⟨g, by rwa [hg], fun y ↦ ?_⟩
    rw [hg]
    exact (le_abs_self _).trans (((f i).le_opNorm y).trans
      (mul_le_of_le_one_left (norm_nonneg _) (hf i)))

end TopologyByExample.Banach
