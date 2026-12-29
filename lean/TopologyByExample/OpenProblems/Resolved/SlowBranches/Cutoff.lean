/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Phase
public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Colour
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.CompactOpen

/-!
# Slowing down the interpolation uniformly in the labels

Above a positive cutoff the interpolation is uniformly continuous in the gap,
uniformly over every possible sequence of labels. We may therefore choose the
cutoffs before choosing splitting rows at a node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace

@[expose] public noncomputable section

namespace TopologyByExample.IntervalSplitting.Slow

open ConnectedEfimov

private theorem joint : Continuous (fun p : ℝ × (ℕ → unitInterval) ↦ interp p.2 p.1) := by
  apply continuous_finsum
  · intro n
    exact (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_snd)).mul
      (continuous_tent.comp (continuous_fst.sub continuous_const))
  intro p
  refine ⟨Prod.fst ⁻¹' Ioo (p.1 - 1) (p.1 + 1),
    continuous_fst.continuousAt (Ioo_mem_nhds (by linarith) (by linarith)), ?_⟩
  apply (finite_Iio (⌈p.1⌉₊ + 2)).subset
  rintro n ⟨w, hw, hwv⟩
  have hn : |w.1 - n| < 1 := by
    by_contra hge
    apply hw
    change (w.2 n : ℝ) * tent (w.1 - n) = 0
    rw [tent_eq_zero (le_of_not_gt hge), mul_zero]
  have hlt := (abs_lt.mp hn).1
  have hv : w.1 < p.1 + 1 := hwv.2
  have hc := Nat.le_ceil p.1
  rw [mem_Iio]
  exact_mod_cast (show (n : ℝ) < ⌈p.1⌉₊ + 2 by linarith)

private theorem modulus (b ε : ℝ) (hb : 0 < b) (he : 0 < ε) :
    ∃ δ > 0, ∀ x ∈ Icc b 1, ∀ y ∈ Icc b 1, |x - y| < δ →
      ∀ lab, dist (shape lab x) (shape lab y) < ε := by
  let F : C(Icc b 1 × (ℕ → unitInterval), unitInterval) :=
    ⟨fun p ↦ shape p.2 p.1, continuous_projIcc.comp (joint.comp
      (((continuous_subtypeVal.comp continuous_fst).inv₀
        (fun p ↦ (hb.trans_le p.1.property.1).ne')).prodMk continuous_snd))⟩
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous F.curry.continuous) ε he
  refine ⟨δ, hδ, fun x hx y hy hxy lab ↦ ?_⟩
  have hd' : dist (⟨x, hx⟩ : Icc b 1) ⟨y, hy⟩ < δ := by
    rwa [Subtype.dist_eq, Real.dist_eq]
  exact (ContinuousMap.dist_apply_le_dist lab).trans_lt (hd hd')

private def bound (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)

private theorem pos (k : ℕ) : 0 < bound k := by unfold bound; positivity

private theorem dec (k : ℕ) : bound (k + 1) ≤ bound k := by
  unfold bound
  exact one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)

private theorem bounds (T : Times) (n : ℕ) :
    T.interp bound n ∈ Icc (bound (T.phase n + 1)) (bound (T.phase n)) := by
  rw [Times.interp]
  have h := dec (T.phase n)
  exact ⟨by nlinarith [T.frac_lt_one n], by nlinarith [T.frac_nonneg n]⟩

private theorem le_one (k : ℕ) : bound k ≤ 1 :=
  (div_le_self (by norm_num : (0 : ℝ) ≤ 1) (by simp : (1 : ℝ) ≤ (k : ℝ) + 1))

private theorem low (T : Times) (n : ℕ) :
    bound (T.phase n + 2) ≤ T.interp bound (n + 1) := by
  refine le_trans ?_ (bounds T (n + 1)).1
  rcases T.phase_succ n with h | ⟨h, -⟩
  · rw [h]; exact dec _
  · rw [h]

/-- Consecutive terms approach one another. -/
def Gentle {X : Type*} [PseudoMetricSpace X] (g : ℕ → X) : Prop :=
  Tendsto (fun n ↦ dist (g (n + 1)) (g n)) atTop (𝓝 0)

/-- One positive cutoff sequence suffices for every possible choice of the labels. -/
theorem exists_cutoff {g : ℕ → ℝ} (hg : ∀ n, g n ∈ Icc (0 : ℝ) 1) (hs : Gentle g) :
    ∃ c : ℕ → ℝ, (∀ n, 0 < c n) ∧ Tendsto c atTop (𝓝 0) ∧
      ∀ lab, Gentle (fun n ↦ shape lab (max (c n) (g n))) := by
  choose δ hδ hmod using fun k : ℕ ↦ modulus (bound (k + 2)) (bound k) (pos _) (pos _)
  choose N hN using fun k ↦ (eventually_atTop.1
    (hs.eventually (gt_mem_nhds (hδ k))))
  choose L hL using fun k ↦ exists_nat_one_div_lt (hδ k)
  let T : Times :=
    { T := Nat.rec 0 (fun k t ↦ t + k + 1 + L k + N (k + 1))
      zero := rfl
      gap := fun k ↦ by
        change _ ≤ _ + L k + N (k + 1)
        omega }
  have hT (k : ℕ) : T.T (k + 1) = T.T k + k + 1 + L k + N (k + 1) := rfl
  have hstep (n : ℕ) : |T.interp bound (n + 1) - T.interp bound n| < δ (T.phase n) := by
    rw [T.interp_succ, abs_div, abs_of_pos (T.len_pos _)]
    have hlen (k : ℕ) : (L k : ℝ) + 1 ≤ T.len k := by
      rw [Times.len, hT]
      push_cast
      linarith [Nat.cast_nonneg (α := ℝ) k, Nat.cast_nonneg (α := ℝ) (N (k + 1))]
    have hdiff (k : ℕ) : |bound (k + 1) - bound k| ≤ 1 := by
      rw [abs_le]
      constructor <;> linarith [pos k, dec k, le_one k, pos (k + 1)]
    exact lt_of_le_of_lt (div_le_div_of_nonneg_right (hdiff _) (T.len_pos _).le)
      ((one_div_le_one_div_of_le (by positivity) (hlen _)).trans_lt (hL _))
  have h0 : Tendsto (fun n ↦ bound (T.phase n)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp T.tendsto_phase
  have hpos (n : ℕ) := (pos _).trans_le (bounds T n).1
  refine ⟨T.interp bound, hpos, tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h0
    (fun n ↦ (hpos n).le) (fun n ↦ (bounds T n).2), fun lab ↦ ?_⟩
  apply squeeze_zero' (Eventually.of_forall fun n ↦ dist_nonneg) _ h0
  filter_upwards [T.tendsto_phase.eventually (eventually_ge_atTop 1)] with n hn
  have hn' : N (T.phase n) ≤ n := by
    refine le_trans ?_ (T.T_phase_le n)
    cases hp : T.phase n with
    | zero => omega
    | succ k => rw [hT]; omega
  have hd : |g (n + 1) - g n| < δ (T.phase n) := by
    rw [← Real.dist_eq]
    exact hN _ n hn'
  have hup (m : ℕ) : max (T.interp bound m) (g m) ≤ 1 :=
    max_le ((bounds T m).2.trans (le_one _)) (hg m).2
  exact (hmod _ _ ⟨le_max_of_le_left (low T n), hup _⟩ _
    ⟨le_max_of_le_left ((dec _).trans (bounds T n).1), hup _⟩
    ((abs_max_sub_max_le_max _ _ _ _).trans_lt (max_lt (hstep n) hd)) lab).le

end TopologyByExample.IntervalSplitting.Slow
