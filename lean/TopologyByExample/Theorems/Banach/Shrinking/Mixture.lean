/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Steps

/-!
# Continuous mixtures of ramps

The mixture reduces locally to a finite sum. If the first n ramps
have reached one and all after the next two are zero, its value is
confined to an interval of at most two step widths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {A : Type*} [TopologicalSpace A] (d : Steps A) (r : ℕ → Ramp A)

namespace Steps

/-- Weighted sum of the individual ramps. -/
def mix (p : A × I) : ℝ := ∑' i, d.width p.1 i * (r i).u p

theorem mix_eq (p : A × I) {n : ℕ}
    (h : ∀ i ≥ n, d.width p.1 i * (r i).u p = 0) :
    d.mix r p = ∑ i ∈ Finset.range n, d.width p.1 i * (r i).u p :=
  tsum_eq_sum fun i hi ↦ h i (le_of_not_gt (mt Finset.mem_range.mpr hi))

theorem mix_finite (a : A) {n : ℕ} (h : ∀ i ≥ n, d.cap a i = 1) (t : I) :
    d.mix r (a, t) = ∑ i ∈ Finset.range n, d.width a i * (r i).u (a, t) := by
  refine d.mix_eq r _ (fun i hi ↦ ?_)
  change d.width a i * _ = 0
  rw [width, h i hi, h (i + 1) (hi.trans (Nat.le_succ _)), sub_self, zero_mul]

theorem continuous_mix : Continuous (d.mix r) := by
  rw [continuous_iff_continuousAt]
  intro p
  obtain ⟨n, hn⟩ := d.exists_saturation p.1
  have h : Continuous fun p : A × I ↦
      ∑ i ∈ Finset.range n, d.width p.1 i * (r i).u p :=
    continuous_finsetSum _ fun i _ ↦
      ((d.continuous_width i).comp continuous_fst).mul (r i).cont
  apply h.continuousAt.congr
  filter_upwards [continuous_fst.continuousAt.eventually hn] with q hq
  exact (d.mix_finite r q.1 hq q.2).symm

/-- The mixture is again a ramp. -/
def asRamp : Ramp A where
  u := d.mix r
  cont := d.continuous_mix r
  mono := by
    intro a s t h
    obtain ⟨n, hn⟩ := d.exists_saturation a
    exact (d.mix_finite r a hn.self_of_nhds s).trans_le
      ((Finset.sum_le_sum fun i _ ↦ mul_le_mul_of_nonneg_left ((r i).mono a h)
        (d.width_nonneg a i)).trans_eq (d.mix_finite r a hn.self_of_nhds t).symm)
  zero := by
    intro a t h
    have hz := d.mix_eq r (a, t) (n := 0)
      (fun i _ ↦ mul_eq_zero_of_right _ ((r i).zero a t h))
    simpa using hz
  one := by
    intro a
    obtain ⟨n, hn⟩ := d.exists_saturation a
    rw [d.mix_finite r a hn.self_of_nhds]
    simp only [Ramp.one, mul_one, sum_width, hn.self_of_nhds n le_rfl]

theorem mix_le (p : A × I) {n : ℕ} (h : ∀ i ≥ n, (r i).u p = 0) :
    d.mix r p ≤ d.cap p.1 n := by
  rw [d.mix_eq r p (n := n) (fun i hi ↦ mul_eq_zero_of_right _ (h i hi)), ← d.sum_width]
  exact Finset.sum_le_sum fun i _ ↦
    mul_le_of_le_one_right (d.width_nonneg _ _) ((r i).mem p.1 p.2).2

theorem le_mix (p : A × I) {n : ℕ} (h : ∀ i < n, (r i).u p = 1) :
    d.cap p.1 n ≤ d.mix r p := by
  obtain ⟨k, hk⟩ := d.exists_saturation p.1
  have hm : ∀ i ≥ max n k, d.cap p.1 i = 1 :=
    fun i hi ↦ hk.self_of_nhds i ((le_max_right n k).trans hi)
  rw [← d.sum_width, d.mix_finite r p.1 hm p.2]
  refine le_trans ?_ (Finset.sum_le_sum_of_subset_of_nonneg
    (Finset.range_mono (le_max_left n k)) fun i _ _ ↦
      mul_nonneg (d.width_nonneg p.1 i) ((r i).mem p.1 p.2).1)
  exact le_of_eq (Finset.sum_congr rfl fun i hi ↦ by
    rw [h i (Finset.mem_range.mp hi), mul_one])

end Steps

end TopologyByExample.Banach.Shrinking
