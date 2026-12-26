/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquareLayer
import TopologyByExample.OpenProblems.Resolved.CpSquareActive

/-!
# Stopping at a spatial scale

At a fixed precision, read coarse levels first. Each level accepts some
of the available weight and passes the remainder on. We express this as
composition of affine maps preserving a common error ball. Once a level
accepts all the weight, every deeper truncation gives exactly the same
result. This happens locally in the product of the function space with
the set of nonisolated points.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpSquare.Grid

variable {X : Type} [MetricSpace X] {F : Set X} {I : ℕ → Type} (d : Grid X F I)

/-- Use the first k layers and assign y to the remaining weight. -/
private def read (L : ℝ → E) (n : ℕ) (a : CpSpace X × F) : ℕ → E → E
  | 0, y => y
  | k + 1, y => read L n a k (d.layer L n k a y)

/-- The output at one precision. This limit is locally eventually constant. -/
public def stage (L : ℝ → E) (n : ℕ) (g : CpSpace X) (x : F) : E :=
  limUnder atTop fun m : ℕ ↦ d.read L n (g, x) m 0

private theorem read_continuous (L : ℝ → E) (hL : Continuous L) (n m : ℕ) :
    Continuous (fun p : (CpSpace X × F) × E ↦ d.read L n p.1 m p.2) := by
  induction m with
  | zero => exact continuous_snd
  | succ m ih =>
    exact ih.comp (continuous_fst.prodMk (d.continuous_layer L hL n m))

private theorem stage_eq (L : ℝ → E) (n : ℕ) (g : CpSpace X) (x : F) (k : ℕ)
    (hstop : ∃ i, d.ρ k i x.val = 1 ∧ |d.diff n k i g| ≤ 2) (z : E) :
    d.stage L n g x = d.read L n (g, x) (k + 1) z := by
  have hstable (m : ℕ) (hm : k + 1 ≤ m) (y : E) :
      d.read L n (g, x) (k + 1) z = d.read L n (g, x) m y := by
    induction m, hm using Nat.le_induction generalizing y with
    | base =>
      rw [read, read, d.layer_stop L n k (g, x) hstop z y]
    | succ m _ ih => exact ih (d.layer L n m (g, x) y)
  unfold stage
  apply Tendsto.limUnder_eq
  exact tendsto_const_nhds.congr' ((eventually_ge_atTop (k + 1)).mono fun m hm ↦
    hstable m hm 0)

private theorem interior_stop (n : ℕ) (g : CpSpace X) (x : F) :
    ∃ k, ∀ᶠ a in 𝓝 (g, x), ∃ i, d.ρ k i a.2.val = 1 ∧ |d.diff n k i a.1| ≤ 2 := by
  obtain ⟨k, hk⟩ := (d.eventual_diff n g x.val).exists
  obtain ⟨i, hi⟩ := d.plateau k x.val x.property
  have hx : x.val ∈ d.B k i :=
    d.support k i (show d.ρ k i x.val ≠ 0 by rw [hi.self_of_nhds]; exact one_ne_zero)
  have hsmall : |d.diff n k i g| < 2 := (hk i hx).trans one_lt_two
  have hc : Continuous (fun a : CpSpace X × F ↦ |d.diff n k i a.1|) :=
    ((d.continuous_diff n k i).comp continuous_fst).abs
  have hx' : Continuous (fun a : CpSpace X × F ↦ a.2.val) :=
    continuous_subtypeVal.comp continuous_snd
  refine ⟨k, ?_⟩
  filter_upwards [(hx'.tendsto (g, x)).eventually hi,
    (hc.tendsto (g, x)).eventually (gt_mem_nhds hsmall)] with a ha hb
  exact ⟨i, ha, hb.le⟩

/-- The input function has the pointwise topology, even for joint continuity. -/
public theorem stage_continuous (L : ℝ → E) (hL : Continuous L) (n : ℕ) :
    Continuous (fun a : CpSpace X × F ↦ d.stage L n a.1 a.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨g, x⟩
  obtain ⟨k, hk⟩ := d.interior_stop n g x
  have hc : Continuous (fun a : CpSpace X × F ↦ d.read L n a (k + 1) 0) :=
    (d.read_continuous L hL n (k + 1)).comp (continuous_id.prodMk continuous_const)
  exact hc.continuousAt.congr_of_eventuallyEq
    (hk.mono fun a ha ↦ d.stage_eq L n a.1 a.2 k ha 0)

private theorem read_ball (L : ℝ → E) (n : ℕ) (g : CpSpace X) (x : F)
    (z : E) (ε : ℝ) (m : ℕ)
    (h : ∀ j < m, ∀ i, x.val ∈ d.B j i → |d.diff n j i g| < 3 →
      ‖z - scale n j • L (d.diff n j i g)‖ ≤ ε) (y : E) (hy : ‖z - y‖ ≤ ε) :
    ‖z - d.read L n (g, x) m y‖ ≤ ε := by
  induction m generalizing y with
  | zero => exact hy
  | succ m ih =>
    rw [read]
    apply ih (fun j hj ↦ h j (Nat.lt_succ_of_lt hj))
    exact d.layer_ball L n m (g, x) z y ε hy (h m (Nat.lt_succ_self m))

/-- A stop and the local errors in its finite prefix determine the error. -/
public theorem stage_approx (L : ℝ → E) (n : ℕ) (g : CpSpace X) (x : F) (k : ℕ) (z : E)
    (hstop : ∃ i, d.ρ k i x.val = 1 ∧ |d.diff n k i g| ≤ 2)
    (h : ∀ j ≤ k, ∀ i, x.val ∈ d.B j i → |d.diff n j i g| < 3 →
      ‖z - scale n j • L (d.diff n j i g)‖ ≤ δ (n + 1)) :
    ‖z - d.stage L n g x‖ ≤ δ (n + 1) := by
  rw [d.stage_eq L n g x k hstop z]
  apply d.read_ball L n g x z _ _ (fun j hj ↦ h j (Nat.le_of_lt_succ hj))
  rw [sub_self, norm_zero]
  exact (δ_pos _).le

/-- All stages after the first have a summable uniform bound. -/
public theorem stage_bound (L : ℝ → E) (hLb : ∀ s, ‖L s‖ ≤ 1)
    (n : ℕ) (g : CpSpace X) (x : F) : ‖d.stage L (n + 1) g x‖ ≤ δ (n + 1) := by
  obtain ⟨k, hk⟩ := d.interior_stop (n + 1) g x
  rw [d.stage_eq L (n + 1) g x k hk.self_of_nhds 0, ← norm_neg, ← zero_sub]
  refine d.read_ball L (n + 1) g x 0 _ _ (fun j _ i _ _ ↦ ?_) 0 ?_
  · rw [zero_sub, norm_neg, norm_smul, Real.norm_eq_abs, abs_of_pos (scale_pos _ _),
      scale, ite_eq_right (Nat.succ_ne_zero _)]
    exact (mul_le_mul_of_nonneg_left (hLb _) (δ_pos _).le).trans (mul_one _).le
  · rw [sub_self, norm_zero]
    exact (δ_pos _).le

/-- Preserving all the local readings through a stop preserves the exact output. -/
public theorem stage_congr (L : ℝ → E) (n : ℕ) (g g' : CpSpace X) (x : F) (k : ℕ)
    (hstop : ∃ i, d.ρ k i x.val = 1 ∧ |d.diff n k i g| ≤ 2)
    (h : ∀ j ≤ k, ∀ i, x.val ∈ d.B j i → d.diff n j i g = d.diff n j i g') :
    d.stage L n g x = d.stage L n g' x := by
  have hstop' : ∃ i, d.ρ k i x.val = 1 ∧ |d.diff n k i g'| ≤ 2 := by
    obtain ⟨i, hi, he⟩ := hstop
    have hx : x.val ∈ d.B k i := d.support k i (hi.trans_ne one_ne_zero)
    exact ⟨i, hi, by rw [← h k le_rfl i hx]; exact he⟩
  have he (m : ℕ) (hm : m ≤ k + 1) (y : E) :
      d.read L n (g, x) m y = d.read L n (g', x) m y := by
    induction m generalizing y with
    | zero => rfl
    | succ m ih =>
      rw [read, read, d.layer_congr L n m g g' x (h m (Nat.le_of_succ_le_succ hm))]
      exact ih (Nat.le_of_succ_le hm) _
  rw [d.stage_eq L n g x k hstop 0, d.stage_eq L n g' x k hstop' 0, he _ le_rfl]

end TopologyByExample.OpenProblems.Resolved.CpSquare.Grid
