/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Functions given by rational approximations on open sets

Fix a sequence of open sets `W k` of the space of real sequences. We consider countable codes `e`
which select certain finite sets of patches. A patch consists of an index `k`, a rational value `v`
and an accuracy `m`, and says that the value at a point `x` of `W k` differs from `v` by at most
`1 / (m + 1)`. If the active patches at `x` are compatible with each other and there are active
patches of arbitrarily high accuracy, then they determine the value at `x`. This value depends
continuously on the point and on the code.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

public section

namespace TopologyByExample.OpenProblems.Resolved.RetractionSystem

/-- Pairs of small closed and large open neighbourhoods. -/
theorem exists_pairs (Y : Type) [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace Y]
    [TopologicalSpace.SeparableSpace Y] [Nonempty Y] : ∃ G W : ℕ → Set Y, (∀ k, IsClosed (G k)) ∧
      (∀ k, IsOpen (W k)) ∧ (∀ k, G k ⊆ W k) ∧
        ∀ x U, IsOpen U → x ∈ U → ∃ k, G k ∈ 𝓝 x ∧ W k ⊆ U := by
  let _ := TopologicalSpace.metrizableSpaceMetric Y
  let d := TopologicalSpace.denseSeq Y
  refine ⟨fun k ↦ Metric.closedBall (d k.unpair.1) (1 / (k.unpair.2 + 1)),
    fun k ↦ Metric.ball (d k.unpair.1) (2 / (k.unpair.2 + 1)), fun k ↦ Metric.isClosed_closedBall,
    fun k ↦ Metric.isOpen_ball, fun k ↦ Metric.closedBall_subset_ball ?_, fun x U hU hx ↦ ?_⟩
  · exact div_lt_div_of_pos_right one_lt_two (by positivity)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < ε / 3 by positivity)
  obtain ⟨j, hj⟩ := (TopologicalSpace.denseRange_denseSeq Y).exists_dist_lt x
    (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  refine ⟨Nat.pair j n, ?_, ?_⟩
  · simp only [Nat.unpair_pair]
    exact mem_of_superset (Metric.isOpen_ball.mem_nhds hj) Metric.ball_subset_closedBall
  · simp only [Nat.unpair_pair]
    refine (Metric.ball_subset_ball' ?_).trans hball
    have h1 : (2 : ℝ) / (n + 1) = 2 * (1 / (n + 1)) := by ring
    rw [h1, dist_comm]
    change dist x (d j) < 1 / ((n : ℝ) + 1) at hj
    linarith

/-- The codes of finite sets of patches. -/
abbrev Patches : Type := ℕ × Finset (ℕ × ℚ × ℕ)

variable (W : ℕ → Set (ℕ → ℝ))

/-- A value with a certain accuracy is active at a point. -/
@[expose] def Active (e : Patches → Bool) (x : ℕ → ℝ) (v : ℚ) (m : ℕ) : Prop :=
  ∃ z, e z = true ∧ ∃ k, (k, v, m) ∈ z.2 ∧ x ∈ W k

/-- The active patches are compatible and have arbitrarily high accuracies. -/
structure IsGood (e : Patches → Bool) (x : ℕ → ℝ) : Prop where
  /-- The active patches are compatible. -/
  compatible : ∀ v m v' m', Active W e x v m → Active W e x v' m' →
    |(v : ℝ) - v'| ≤ 1 / (m + 1) + 1 / (m' + 1)
  /-- There are active patches of high accuracy. -/
  exists_active : ∀ n : ℕ, ∃ v m, n ≤ m ∧ Active W e x v m

/-- The value determined by the active patches. -/
noncomputable def patchValue (e : Patches → Bool) (x : ℕ → ℝ) : ℝ :=
  sSup {y | ∃ v m, Active W e x v m ∧ y = v - 1 / (m + 1)}

variable {W}

/-- The value agrees with the active patches. -/
theorem IsGood.abs_sub_le {e : Patches → Bool} {x : ℕ → ℝ} (h : IsGood W e x) {v : ℚ} {m : ℕ}
    (hv : Active W e x v m) : |patchValue W e x - v| ≤ 1 / (m + 1) := by
  have hb : ∀ y ∈ {y : ℝ | ∃ v m, Active W e x v m ∧ y = v - 1 / (m + 1)}, y ≤ v + 1 / (m + 1) := by
    rintro _ ⟨v', m', h', rfl⟩
    linarith [(abs_le.mp (h.compatible _ _ _ _ hv h')).1]
  have h1 : (v : ℝ) - 1 / (m + 1) ≤ patchValue W e x := le_csSup ⟨_, hb⟩ ⟨v, m, hv, rfl⟩
  have h2 : patchValue W e x ≤ v + 1 / (m + 1) := csSup_le ⟨_, v, m, hv, rfl⟩ hb
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- The value is the only number which agrees with the active patches. -/
theorem IsGood.eq_patchValue {e : Patches → Bool} {x : ℕ → ℝ} (h : IsGood W e x) {y : ℝ}
    (hy : ∀ v m, Active W e x v m → |y - v| ≤ 1 / (m + 1)) : patchValue W e x = y := by
  refine eq_of_forall_dist_le fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨v, m, hm, hv⟩ := h.exists_active n
  have h1 := abs_le.mp (h.abs_sub_le hv)
  have h2 := abs_le.mp (hy v m hv)
  have h3 : (1 : ℝ) / (m + 1) ≤ 1 / (n + 1) := Nat.one_div_le_one_div hm
  exact abs_le.mpr ⟨by linarith [h1.1, h2.2], by linarith [h1.2, h2.1]⟩

/-- The value depends continuously on the code and the point. -/
theorem continuous_patchValue (hW : ∀ k, IsOpen (W k)) {Q : Type} [TopologicalSpace Q]
    {e : Q → Patches → Bool} (he : Continuous e) {x : Q → ℕ → ℝ} (hx : Continuous x)
    (h : ∀ q, IsGood W (e q) (x q)) : Continuous fun q ↦ patchValue W (e q) (x q) := by
  refine continuous_iff_continuousAt.mpr fun q ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨v, m, hm, z, hz, k, hk, hxk⟩ := (h q).exists_active n
  have h1 : ∀ᶠ q' in 𝓝 q, e q' z = true :=
    ((continuous_apply z).comp he).continuousAt.eventually_mem
      ((isOpen_discrete {true}).mem_nhds hz)
  filter_upwards [h1, hx.continuousAt.eventually_mem ((hW k).mem_nhds hxk)] with q' hz' hx'
  have h2 := abs_le.mp ((h q).abs_sub_le ⟨z, hz, k, hk, hxk⟩)
  have h3 := abs_le.mp ((h q').abs_sub_le ⟨z, hz', k, hk, hx'⟩)
  have h4 : (1 : ℝ) / (m + 1) ≤ 1 / (n + 1) := Nat.one_div_le_one_div hm
  exact abs_lt.mpr ⟨by linarith [h2.2, h3.1], by linarith [h2.1, h3.2]⟩

end TopologyByExample.OpenProblems.Resolved.RetractionSystem
