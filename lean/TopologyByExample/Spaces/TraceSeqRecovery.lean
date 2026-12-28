/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqDecide

/-!
# Recovery of the full coefficient list

Cancel all earlier equal coefficients, then recover the next one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {l : Filter ℕ} {w : ℕ → ℝ} {g : ℕ → Motion} {t : ℝ} {L : ℕ → EReal} {h : Motion}

theorem jet_bound (ht : Tendsto w l (𝓝 t)) (hne : ∀ᶠ n in l, w n ≠ t)
    (k : ℕ) (hp : ∀ i < k, ∀ᶠ n in l, (g n).jet t i t = h.jet t i t)
    (he : ∀ᶠ n in l, |(g n).val (w n) - h.val (w n)| ≤ |w n - t| ^ (k + 1)) :
    ∃ C : ℝ, ∀ᶠ n in l, |(g n).jet t k (w n) - h.jet t k t| ≤ C * |w n - t| := by
  obtain ⟨c, hc⟩ := (h.jet_analytic t k t (mem_univ _)).differentiableAt.isBigO_sub.bound
  have hd : ∀ᶠ n in l, ∀ i < k, (g n).jet t i t = h.jet t i t :=
    (eventually_all_finite (finite_Iio k)).mpr hp
  refine ⟨1 + c, ?_⟩
  filter_upwards [ht.eventually hc, hd, hne, he] with n h₁ h₂ hn h₃
  simp only [Real.norm_eq_abs] at h₁
  rw [← Motion.jet_order k h₂, abs_mul, abs_pow, pow_succ] at h₃
  have hh := le_of_mul_le_mul_left h₃ (pow_pos (abs_pos.mpr (sub_ne_zero.mpr hn)) k)
  rw [add_mul, one_mul]
  exact (abs_sub_le _ (h.jet t k (w n)) _).trans (add_le_add hh h₁)

theorem recover [l.NeBot] (hl : l ≤ atTop) (ht : Tendsto w l (𝓝 t))
    (hne : ∀ᶠ n in l, w n ≠ t) (hu : ∀ᶠ n in l, Tuned L n (g n) t (w n))
    (hs : Tendsto (fun n ↦ (g n).seriesAt t) l (𝓝 L))
    (he : ∀ k : ℕ, ∀ᶠ n in l, |(g n).val (w n) - h.val (w n)| ≤ |w n - t| ^ k) :
    h.seriesAt t = L := by
  have eq (k : ℕ) : L k = h.jet t k t ∧ ∀ᶠ n in l, (g n).jet t k t = h.jet t k t := by
    induction k using Nat.strong_induction_on with
    | ind k ih =>
      obtain ⟨C, hc⟩ := jet_bound ht hne k (fun i hi ↦ (ih i hi).2) (he (k + 1))
      exact decide_jet hl ht hu hs hc
  exact funext fun k ↦ (eq k).1.symm

end TopologyByExample.RankedTrace
