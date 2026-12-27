/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Vertices

/-!
# Crooked surjections and continuous changes of parameter

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open PseudoArcChains

variable {n : ℕ} {ε : ℝ}

theorem near_value (w : CrookedWalk n) (hn : 0 < n) (he : 4 / (n : ℝ) < ε)
    {s t : I} {i : ℕ} (h : |w.normalized s.val - (w.value i : ℝ) / n| ≤ 1 / (n : ℝ))
    (hv : |w.value i - w.value (index w t)| ≤ 2) :
    |w.normalized s.val - w.normalized t.val| < ε := by
  have h' : |(w.value i : ℝ) - w.value (index w t)| ≤ 2 := by exact_mod_cast hv
  have h'' : |(w.value i : ℝ) / n - w.value (index w t) / n| ≤ 2 / (n : ℝ) := by
    rw [← sub_div, abs_div, abs_of_pos (show 0 < (n : ℝ) by positivity)]
    exact div_le_div_of_nonneg_right h' (by positivity)
  have ht := start_bound w hn t
  rw [abs_le] at h h'' ht
  rw [abs_lt]
  have e : (4 : ℝ) / n = 1 / (n : ℝ) + 2 / n + 1 / n := by ring
  constructor <;> linarith

/-- Arbitrarily crooked endpoint-preserving surjections of the unit interval. -/
theorem exists_crooked (hε : 0 < ε) :
    ∃ f : C(I, I), f 0 = 0 ∧ f 1 = 1 ∧ Crooked ε f := by
  obtain ⟨n, he⟩ := exists_nat_gt (4 / ε)
  have hn : 0 < n := Nat.cast_pos.mp ((by positivity : (0 : ℝ) < 4 / ε).trans he)
  have he' : 4 / (n : ℝ) < ε := (div_lt_iff₀ (by positivity)).mpr (by
    rw [mul_comm]
    exact (div_lt_iff₀ hε).mp he)
  let w := crookedWalk n
  let f : C(I, I) := ⟨fun x ↦ ⟨w.normalized x.val, w.normalized_mem hn _⟩,
    (w.continuous_normalized.comp continuous_subtypeVal).subtype_mk _⟩
  refine ⟨f, Subtype.ext w.normalized_zero, Subtype.ext (w.normalized_one hn), ?_⟩
  intro a b hab
  have h : index w a ≤ index w b :=
    Nat.floor_mono (mul_le_mul_of_nonneg_left (show a.val ≤ b.val from hab) (by positivity))
  obtain ⟨k, l, hak, hkl, hlb, hk, hl⟩ := w.return_levels h (vertex_bounds w b).2.2
  obtain ⟨x, hx, hax, -, hx'⟩ := return_point w hn a b hab k hak (hkl.trans hlb)
  obtain ⟨y, hy, -, hyb, hy'⟩ := return_point w hn a b hab l (hak.trans hkl) hlb
  refine ⟨x, y, hax, ?_, hyb, ?_, ?_⟩
  · change x.val ≤ y.val
    rw [hx, hy]
    exact max_le_max le_rfl (div_le_div_of_nonneg_right (by exact_mod_cast hkl) (by positivity))
  · rw [Subtype.dist_eq, Real.dist_eq]
    exact near_value w hn he' (s := x) (t := b) hx' hk
  · rw [Subtype.dist_eq, Real.dist_eq]
    exact near_value w hn he' (s := y) (t := a) hy' hl

/-- Even a non-monotone continuous change of parameter preserves crookedness. -/
theorem Crooked.comp {f g : I → I} (hf : Crooked ε f) (hg : Continuous g) :
    Crooked ε (f ∘ g) := by
  intro a b hab
  rcases le_total (g a) (g b) with h | h
  · obtain ⟨u, v, hu, huv, hv, hu', hv'⟩ := hf _ _ h
    obtain ⟨x, hx, ex⟩ := intermediate_value_Icc hab hg.continuousOn ⟨hu, huv.trans hv⟩
    obtain ⟨y, hy, ey⟩ := intermediate_value_Icc hx.2 hg.continuousOn ⟨ex.trans_le huv, hv⟩
    exact ⟨x, y, hx.1, hy.1, hy.2, by simpa [ex], by simpa [ey]⟩
  · obtain ⟨u, v, hu, huv, hv, hu', hv'⟩ := hf _ _ h
    obtain ⟨x, hx, ex⟩ := intermediate_value_Icc' hab hg.continuousOn ⟨hu.trans huv, hv⟩
    obtain ⟨y, hy, ey⟩ := intermediate_value_Icc' hx.2 hg.continuousOn ⟨hu, huv.trans_eq ex.symm⟩
    exact ⟨x, y, hx.1, hy.1, hy.2, by simpa [ex], by simpa [ey]⟩

end TopologyByExample.ArcFibres
