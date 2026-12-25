/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic

/-!
# Maps of a punctured space which oscillate near the missing point

Let `Y` have a dense sequence of points which can be joined by paths. Let `c` be a sequence in a
metrizable space `B` which converges to `x` and misses `x`. There is a map of `B` without `x` to `Y`
such that the images of the points `c i` are frequently near each point of `Y`. It is the
composition of the inverse of the distance to `x` and a path through the points of the dense
sequence, each of which is met infinitely often.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Resolution

/-- A path through a sequence of points at given times. -/
theorem exists_ray {Y : Type} [TopologicalSpace Y] {e : ℕ → Y} (he : ∀ k, Joined (e k) (e (k + 1)))
    {τ : ℕ → ℝ} (hτ : StrictMono τ) (hτt : Tendsto τ atTop atTop) :
    ∃ ρ : ℝ → Y, Continuous ρ ∧ ∀ k, ρ (τ k) = e k := by
  classical
  let r : ℕ → ℝ → Y := fun k ↦ Nat.rec (fun _ ↦ e 0) (fun k ρ t ↦ if t ≤ τ k then ρ t else
    (he k).somePath.extend ((t - τ k) / (τ (k + 1) - τ k))) k
  have hr : ∀ k t, r (k + 1) t = if t ≤ τ k then r k t else
    (he k).somePath.extend ((t - τ k) / (τ (k + 1) - τ k)) := fun k t ↦ rfl
  have key : ∀ k, Continuous (r k) ∧ ∀ t, τ k ≤ t → r k t = e k := by
    intro k
    induction k with
    | zero => exact ⟨continuous_const, fun _ _ ↦ rfl⟩
    | succ k ih =>
      have hpos : 0 < τ (k + 1) - τ k := sub_pos.2 (hτ (Nat.lt_succ_self k))
      refine ⟨?_, fun t ht ↦ ?_⟩
      · refine Continuous.if_le ih.1 ((he k).somePath.continuous_extend.comp (by fun_prop))
          continuous_id continuous_const fun t ht ↦ ?_
        change t = τ k at ht
        rw [ht, sub_self, zero_div, Path.extend_zero]
        exact ih.2 _ le_rfl
      · have h1 : τ k < t := (hτ (Nat.lt_succ_self k)).trans_le ht
        rw [hr, ite_eq_right h1.not_ge]
        exact Path.extend_of_one_le _ ((one_le_div hpos).2 (sub_le_sub_right ht _))
  have hstab : ∀ n l t, n ≤ l → t ≤ τ n → r l t = r n t := by
    intro n l t hnl ht
    induction l, hnl using Nat.le_induction with
    | base => rfl
    | succ l hnl ih =>
      rw [hr, ite_eq_left (ht.trans (hτ.monotone hnl)), ih]
  have hex : ∀ t, ∃ n, t < τ n := fun t ↦ (hτt.eventually_gt_atTop t).exists
  choose N hN using hex
  have hval : ∀ n t, t ≤ τ n → r (N t) t = r n t := fun n t ht ↦ by
    rcases le_total (N t) n with h | h
    · exact (hstab _ _ t h (hN t).le).symm
    · exact hstab _ _ t h ht
  refine ⟨fun t ↦ r (N t) t, continuous_iff_continuousAt.2 fun t ↦ ?_, fun k ↦ ?_⟩
  · refine (key (N t)).1.continuousAt.congr ?_
    filter_upwards [Iio_mem_nhds (hN t)] with s hs
    exact (hval _ s (le_of_lt hs)).symm
  · exact (hval k _ le_rfl).trans ((key k).2 _ le_rfl)

/-- A sequence converging to a point which it misses has a subsequence with strictly increasing
inverse distances. -/
theorem exists_subseq {B : Type} [MetricSpace B] {c : ℕ → B} {x : B} (hc : Tendsto c atTop (𝓝 x))
    (hcx : ∀ i, c i ≠ x) : ∃ n : ℕ → ℕ, StrictMono n ∧ StrictMono fun k ↦ (dist (c (n k)) x)⁻¹ := by
  have hpos : ∀ i, 0 < dist (c i) x := fun i ↦ dist_pos.2 (hcx i)
  have h1 : ∀ i, ∃ l, i < l ∧ dist (c l) x < dist (c i) x := fun i ↦
    ((eventually_gt_atTop i).and ((tendsto_iff_dist_tendsto_zero.1 hc).eventually_lt_const
      (hpos i))).exists
  choose next h2 h3 using h1
  refine ⟨fun k ↦ next^[k] 0, strictMono_nat_of_lt_succ fun k ↦ ?_,
    strictMono_nat_of_lt_succ fun k ↦ ?_⟩
  · rw [Function.iterate_succ_apply']
    exact h2 _
  · beta_reduce
    rw [Function.iterate_succ_apply']
    exact (inv_lt_inv₀ (hpos _) (hpos _)).2 (h3 _)

theorem exists_oscillating {B Y : Type} [TopologicalSpace B] [MetrizableSpace B]
    [TopologicalSpace Y] {d : ℕ → Y} (hd : DenseRange d) (hdj : ∀ i j, Joined (d i) (d j))
    {c : ℕ → B} {x : B} (hc : Tendsto c atTop (𝓝 x)) (hcx : ∀ i, c i ≠ x) :
    ∃ h : B → Y, ContinuousOn h {x}ᶜ ∧ ∀ y, ∀ V ∈ 𝓝 y, ∃ᶠ i in atTop, h (c i) ∈ V := by
  let _ := metrizableSpaceMetric B
  obtain ⟨n, hn, hτ⟩ := exists_subseq hc hcx
  have hτt : Tendsto (fun k ↦ (dist (c (n k)) x)⁻¹) atTop atTop := by
    refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.2
      ⟨(tendsto_iff_dist_tendsto_zero.1 hc).comp hn.tendsto_atTop, ?_⟩)
    exact Eventually.of_forall fun k ↦ dist_pos.2 (hcx _)
  obtain ⟨ρ, hρ, hρe⟩ := exists_ray (e := fun k ↦ d k.unpair.1) (fun k ↦ hdj _ _) hτ hτt
  refine ⟨fun b ↦ ρ (dist b x)⁻¹, hρ.comp_continuousOn (ContinuousOn.inv₀ (by fun_prop)
    fun b hb ↦ dist_ne_zero.2 hb), fun y V hV ↦ ?_⟩
  obtain ⟨i, hi⟩ := hd.exists_mem_open isOpen_interior ⟨y, mem_interior_iff_mem_nhds.2 hV⟩
  refine frequently_atTop.2 fun N ↦ ⟨n (Nat.pair i N), ?_, ?_⟩
  · exact (Nat.right_le_pair i N).trans hn.le_apply
  · change ρ _ ∈ V
    rw [hρe, Nat.unpair_pair]
    exact interior_subset hi

end TopologyByExample.OpenProblems.Resolved.Resolution
