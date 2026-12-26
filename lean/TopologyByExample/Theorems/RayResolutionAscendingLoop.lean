/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionCircles
import Mathlib.Order.OrderIsoNat
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# An injective loop along an ascending sequence of rays

Split the open interval at the reciprocal integers. Traverse a single
higher ray on each successive half-open interval, starting at height
zero on that ray and ending at the length of the interval. The resulting
path closes up at the original point because the lengths tend to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.RayResolution

open Space

private noncomputable def mark (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem mark_zero : mark 0 = 1 := by simp [mark]

private theorem mark_pos (n : ℕ) : 0 < mark n := by unfold mark; positivity

private theorem mark_anti : StrictAnti mark := by
  intro m n h
  exact one_div_lt_one_div_of_lt (by positivity)
    (add_lt_add_left (Nat.cast_lt.mpr h) 1)

private theorem mark_tendsto : Tendsto mark atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

private theorem exists_mark {t : ℝ} (ht : t ∈ Ioo 0 1) :
    ∃ n : ℕ, t ∈ Ico (mark (n + 1)) (mark n) := by
  have h : ∃ n, mark n ≤ t := (mark_tendsto.eventually_le_const ht.1).exists
  have hne : Nat.find h ≠ 0 := by
    intro he
    have hh := Nat.find_spec h
    rw [he, mark_zero] at hh
    exact ht.2.not_ge hh
  refine ⟨Nat.find h - 1, ?_, lt_of_not_ge (Nat.find_min h (by omega))⟩
  rw [Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr hne)]
  exact Nat.find_spec h

private theorem mark_unique {t : ℝ} {n m : ℕ}
    (hn : t ∈ Ico (mark (n + 1)) (mark n)) (hm : t ∈ Ico (mark (m + 1)) (mark m)) :
    n = m := by
  rcases lt_trichotomy n m with h | h | h
  · exact ((hm.2.trans_le (mark_anti.antitone h)).not_ge hn.1).elim
  · exact h
  exact ((hn.2.trans_le (mark_anti.antitone h)).not_ge hm.1).elim

variable {P : Type*} (f : ℕ → P)

private noncomputable def loop (t : ℝ) : Space P := by
  classical
  exact if ht : t ∈ Ioo (0 : ℝ) 1 then
    let n := (exists_mark ht).choose
    ⟨f (n + 1), mark n - t, sub_pos.mpr (exists_mark ht).choose_spec.2⟩
    else ⟨f 0, 1, zero_lt_one⟩

private theorem loop_eq {t : ℝ} {n : ℕ} (h : t ∈ Ico (mark (n + 1)) (mark n)) :
    loop f t = ⟨f (n + 1), mark n - t, sub_pos.mpr h.2⟩ := by
  have ht : t ∈ Ioo (0 : ℝ) 1 := ⟨(mark_pos _).trans_le h.1,
    h.2.trans_le (mark_zero ▸ mark_anti.antitone (Nat.zero_le n))⟩
  rw [loop, dite_eq_left ht]
  have hn := mark_unique (exists_mark ht).choose_spec h
  exact Space.ext (by simp [hn]) (by simp [hn])

private theorem loop_zero : loop f 0 = ⟨f 0, 1, zero_lt_one⟩ := by simp [loop]

private theorem loop_one : loop f 1 = ⟨f 0, 1, zero_lt_one⟩ := by simp [loop]

variable [PartialOrder P] {f} (hf : StrictMono f)

include hf

private theorem loop_ne_start {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    loop f t ≠ loop f 0 := by
  obtain ⟨n, hn⟩ := exists_mark ht
  rw [loop_eq f hn, loop_zero]
  exact fun h ↦ Nat.succ_ne_zero n (hf.injective (congrArg label h))

private theorem loop_injOn : InjOn (loop f) (Ico (0 : ℝ) 1) := by
  intro s hs t ht h
  rcases hs.1.eq_or_lt with rfl | hs'
  · exact ht.1.eq_of_not_lt fun hp ↦ loop_ne_start hf ⟨hp, ht.2⟩ h.symm
  rcases ht.1.eq_or_lt with rfl | ht'
  · exact (loop_ne_start hf ⟨hs', hs.2⟩ h).elim
  obtain ⟨m, hm⟩ := exists_mark ⟨hs', hs.2⟩
  obtain ⟨n, hn⟩ := exists_mark ⟨ht', ht.2⟩
  rw [loop_eq f hm, loop_eq f hn] at h
  have he : m = n := Nat.succ.inj (hf.injective (congrArg label h))
  subst n
  exact sub_right_inj.mp (congrArg height h)

private theorem loop_continuous : ContinuousOn (loop f) (Icc 0 1) := by
  intro t ht
  rw [ContinuousWithinAt, tendsto_nhds]
  intro U hu hm
  obtain ⟨V, d, hv, hh, hd, hs⟩ := isOpen_iff.mp hu _ hm
  rcases ht.1.eq_or_lt with rfl | ht₀
  · obtain ⟨N, hN⟩ := (mark_tendsto.eventually_lt_const hd).exists
    filter_upwards [mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (mark_pos N)),
      self_mem_nhdsWithin] with s hN' hs'
    change loop f s ∈ U
    rcases hs'.1.eq_or_lt with rfl | hs₀
    · exact hm
    obtain ⟨n, hn⟩ := exists_mark (t := s)
      ⟨hs₀, hN'.trans_le (mark_zero ▸ mark_anti.antitone (Nat.zero_le N))⟩
    have hle : N ≤ n := by
      by_contra! h
      exact hN'.not_ge ((mark_anti.antitone h).trans hn.1)
    rw [loop_eq f hn]
    rw [loop_zero] at hs
    exact hs (.inr ⟨hf (Nat.succ_pos n),
      (sub_le_self _ hs₀.le).trans_lt ((mark_anti.antitone hle).trans_lt hN)⟩)
  rcases ht.2.eq_or_lt with rfl | ht₁
  · have ha : mark (0 + 1) < 1 := (mark_anti Nat.zero_lt_one).trans_eq mark_zero
    filter_upwards [mem_nhdsWithin_of_mem_nhds (lt_mem_nhds ha),
      mem_nhdsWithin_of_mem_nhds (lt_mem_nhds (sub_lt_self 1 hd)),
      self_mem_nhdsWithin] with s ha' hd' hs'
    change loop f s ∈ U
    rcases hs'.2.eq_or_lt with rfl | hs₁
    · exact hm
    rw [loop_eq f (n := 0) ⟨ha'.le, hs₁.trans_eq mark_zero.symm⟩]
    rw [loop_one] at hs
    have hm₀ : mark 0 - s < d := by rw [mark_zero]; exact sub_lt_comm.mp hd'
    exact hs (.inr ⟨hf Nat.zero_lt_one, hm₀⟩)
  obtain ⟨n, hn⟩ := exists_mark ⟨ht₀, ht₁⟩
  rw [loop_eq f hn] at hh hs
  have hc : Continuous (fun s ↦ mark n - s) := continuous_const.sub continuous_id
  have hw : (fun s ↦ mark n - s) ⁻¹' V ∈ 𝓝 t := (hv.preimage hc).mem_nhds hh
  have ha : mark (n + 2) < t := (mark_anti (Nat.lt_succ_self _)).trans_le hn.1
  have hb : mark (n + 1) - d < t := (sub_lt_self _ hd).trans_le hn.1
  filter_upwards [mem_nhdsWithin_of_mem_nhds hw, mem_nhdsWithin_of_mem_nhds (lt_mem_nhds ha),
    mem_nhdsWithin_of_mem_nhds (lt_mem_nhds hb),
    mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hn.2)] with s hm' ha' hb' hs'
  change loop f s ∈ U
  rcases le_or_gt (mark (n + 1)) s with h | h
  · rw [loop_eq f (n := n) ⟨h, hs'⟩]
    exact hs (.inl ⟨rfl, hm'⟩)
  rw [loop_eq f (n := n + 1) ⟨ha'.le, h⟩]
  exact hs (.inr ⟨hf (Nat.lt_succ_self _), sub_lt_comm.mp hb'⟩)

/-- An infinite strictly ascending chain supports a continuous injection of
the circle. The image meets successively higher rays on shrinking intervals. -/
theorem exists_injective_circle_of_strictMono : ∃ g : C(Circle, Space P), Injective g :=
  exists_circle_injection_of_period zero_lt_one (loop f) (loop_continuous hf)
    ((loop_zero f).trans (loop_one f).symm) (loop_injOn hf)

omit hf in
/-- Failure of the ascending chain condition produces a continuous injective circle. -/
theorem exists_injective_circle_of_not_wellFoundedGT (h : ¬ WellFoundedGT P) :
    ∃ g : C(Circle, Space P), Injective g := by
  rw [WellFoundedGT, RelEmbedding.wellFounded_iff_isEmpty, not_isEmpty_iff] at h
  obtain ⟨e⟩ := h
  exact exists_injective_circle_of_strictMono (f := e) fun _ _ h ↦ e.map_rel_iff.mpr h

omit hf in
/-- A ray space has no continuous injective circle precisely when compact
Hausdorff subspaces detect closed sets. -/
theorem noSimpleClosedCurve_iff_kThree :
    NoSimpleClosedCurve (Space P) ↔ CompactTests.KThree (Space P) := by
  rw [kThree_iff]
  refine ⟨fun h ↦ ?_, fun _ ↦ noSimpleClosedCurve⟩
  by_contra hn
  obtain ⟨g, hg⟩ := exists_injective_circle_of_not_wellFoundedGT hn
  exact h g hg

end TopologyByExample.RayResolution
