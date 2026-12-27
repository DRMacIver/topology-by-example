/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Ramp
public import TopologyByExample.Theorems.Banach.Shrinking.CompactMin
public import TopologyByExample.Theorems.Banach.Frechet.Control

/-!
# Monotone cutoffs near one end of each radial segment

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {A : Type*} [MetricSpace A]

/-- The running minimum over the remaining part of the segment is
nondecreasing and continuous in both variables. -/
theorem exists_tail_min {f : A × I → ℝ} (hc : Continuous f) :
    ∃ m : A × I → ℝ, Continuous m ∧ (∀ a, Monotone fun t ↦ m (a, t)) ∧
      (∀ p, m p ≤ f p) ∧ (∀ a, m (a, 1) = f (a, 1)) ∧
      ∀ p, ∃ s, m p = f (p.1, s) := by
  let g (p : (A × I) × I) := f (p.1.1, max p.1.2 p.2)
  have hg : Continuous g := hc.comp
    ((continuous_fst.comp continuous_fst).prodMk
      ((continuous_snd.comp continuous_fst).max continuous_snd))
  obtain ⟨m, hm, h⟩ := exists_continuous_min hg
  refine ⟨m, hm, fun a s t hst ↦ ?_, fun p ↦ ?_, fun a ↦ ?_, fun p ↦ ?_⟩
  · obtain ⟨u, hu⟩ := (h (a, t)).1
    have hh := (h (a, s)).2 (max t u)
    change m (a, s) ≤ m (a, t)
    rw [hu]
    simpa only [g, max_eq_right (hst.trans (le_max_left t u))] using hh
  · simpa only [g, max_self] using (h p).2 p.2
  · obtain ⟨u, hu⟩ := (h (a, 1)).1
    simpa only [g, max_eq_left (show u ≤ 1 from u.property.2)] using hu
  · obtain ⟨u, hu⟩ := (h p).1
    exact ⟨max p.2 u, hu⟩

/-- A ramp supported in a prescribed neighbourhood of the upper
endpoints, already one on a smaller neighbourhood. -/
theorem exists_localized_ramp {U : Set (A × I)} (ho : IsOpen U)
    (ht : ∀ a, (a, 1) ∈ U) :
    ∃ r : Ramp A, (∀ p, p ∉ U → r.u p = 0) ∧
      ∀ a, ∀ᶠ p in 𝓝 (a, (1 : I)), r.u p = 1 := by
  let V := U ∩ {p : A × I | 1 / 2 < (p.2 : ℝ)}
  have hv : IsOpen V := ho.inter
    (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd))
  obtain ⟨f, hf, hn, hp⟩ := Frechet.exists_positive_test hv
  obtain ⟨m, hm, hmono, hle, he, ha⟩ := exists_tail_min hf
  let d (a : A) := f (a, 1) / 2
  have hd : Continuous d := (hf.comp (continuous_id.prodMk continuous_const)).div_const _
  have hf₁ (a) : 0 < f (a, 1) := (hp _).mpr
    ⟨ht a, by change (1 : ℝ) / 2 < 1; norm_num⟩
  have hpos (a) : 0 < d a := half_pos (hf₁ _)
  let u (p : A × I) := min 1 (m p / d p.1)
  have hz (p) (h : p ∉ V) : u p = 0 := by
    have hle' : f p ≤ 0 := not_lt.mp (mt (hp p).mp h)
    obtain ⟨s, hs⟩ := ha p
    have hzero := le_antisymm ((hle p).trans hle') ((hn _).trans_eq hs.symm)
    simp [u, hzero]
  have hu (a) : ∀ᶠ p in 𝓝 (a, (1 : I)), u p = 1 := by
    have ht' : d a < m (a, 1) := by rw [he]; exact half_lt_self (hf₁ _)
    filter_upwards [(isOpen_lt (hd.comp continuous_fst) hm).mem_nhds ht'] with p h
    exact min_eq_left ((one_le_div (hpos _)).mpr (le_of_lt h))
  refine ⟨⟨u, continuous_const.min (hm.div (hd.comp continuous_fst) (fun p ↦ (hpos _).ne')),
    fun a _ _ h ↦ min_le_min_left _ (div_le_div_of_nonneg_right (hmono a h) (hpos _).le),
    fun a t h ↦ hz _ (fun hp ↦ (not_lt.mpr h) hp.2), fun a ↦ (hu a).self_of_nhds⟩,
    fun p h ↦ hz p (fun hp ↦ h hp.1), hu⟩

end TopologyByExample.Banach.Shrinking
