/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Section
import Mathlib.Tactic.Linarith

/-!
# Points served by a dense set of masses

Let a closed subset `W` of the plane, a mass `m` and a dense set `D` of masses below `m` be given,
and let `l` be a mass on the second side. Then either the set has product mass zero, or one member
`r` of `D` serves all points of a closed set of positive mass on the second side: the sections of
`W` at these points almost fill the mass `r`. In the first case, the masses of the sections tend to
zero in the mean.

If `m` is a condition and `l` is uniform, then the closed sets of these two kinds are dense in
random forcing. So a random point `y` belongs to one of them. If the section at `y` has positive
mass, then only the second case is possible, and so `y` is served by a member of `D`.

* `exists_served`: the two cases.
* `tendsto_mean`: the masses of the sections in the first case.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology Set

namespace TopologyByExample.MeasuredTrees

variable {m l r : List Bool → ℝ} {C : Set (List Bool)} {s t u v : List Bool} {k n : ℕ}
  {W : List Bool → List Bool → Prop} {ε η : ℝ} {E D : Set (List Bool → ℝ)}

/-- A mass concentrated on the sequences comparable with `u` lies above `u`. -/
theorem IsMass.eq_of_supp (hr : IsMass r) (h : supp r ⊆ supp (MeasuredTrees.cone m u)) :
    r [] ≤ r u := by
  classical
  rw [← hr.sumAt_eq (s := []) (k := u.length)]
  refine (sumAt_le (g := fun t ↦ if t = u then r u else 0) fun t _ ht ↦ ?_).trans
    (sumAt_ite_le (hr.nonneg u))
  rw [List.length_nil, Nat.zero_add] at ht
  split_ifs with h1
  · rw [h1]
  · by_contra! h2
    rcases comparable_of_cone (h h2) with h3 | h3
    exacts [h1 (h3.eq_of_length ht.symm).symm, h1 (h3.eq_of_length ht)]

/-- **One member of a dense set serves the points of a set of positive mass.** Either the closed set
`W` has product mass zero, or there are a member `r` of the dense set and a closed set of positive
mass on the second side such that the sections at its points fill `r` up to a part `ε`. -/
theorem exists_served (hW : Closed₂ W) (hm : IsMass m) (hl : IsMass l)
    (hD : ∀ u s η, 0 < restrict (cone m u) (large W l u s η) [] → ∃ r ∈ D, IsMass r ∧ 0 < r [] ∧
      supp r ⊆ supp (restrict (cone m u) (large W l u s η))) (hε : 0 < ε) :
    Tendsto (mass₂ W m l [] []) atTop (𝓝 0) ∨
      ∃ r ∈ D, IsMass r ∧ 0 < r [] ∧ supp r ⊆ supp m ∧ ∃ u s,
        0 < restrict (cone l s) (large (fun v t ↦ W t v) r s u ε) [] ∧
        ∀ v, 0 < restrict (cone l s) (large (fun v t ↦ W t v) r s u ε) v →
          (1 - ε) * r [] ≤ sec (fun v t ↦ W t v) r v [] v.length := by
  by_cases h0 : ∃ c > 0, ∀ k, c ≤ mass₂ W m l [] [] k
  · right
    obtain ⟨c, hc, h⟩ := h0
    obtain ⟨u, s, hus, hu, hs, h1⟩ := exists_rectangle hW hm hl hc h
      (show 0 < ε / 4 by linarith)
    have h2 := exists_large hW hm hl hus hu hs (show ε / 4 < ε / 2 by linarith)
      (by linarith) h1
    obtain ⟨r, hrD, hr, hr0, hrs⟩ := hD u s (ε / 2) h2
    have hcm := hm.cone (w := u)
    have hcone : supp r ⊆ supp (cone m u) := fun t ht ↦ by
      have h3 : 0 < restrict (cone m u) (large W l u s (ε / 2)) t := hrs ht
      exact h3.trans_le (restrict_le hcm)
    have hru : 0 < r u := hr.pos_of_supp hcone hr0
    have h3 := large_of_supp (ε := ε) hW hr hl hus hru hs (by linarith) hε fun t ht ↦
      mem_of_restrict hcm (hrs ht)
    have hcl := hl.cone (w := s)
    have hmass := isMass_restrict hcl (closed_large hW.flip hr (u := s) (s := u) (ε := ε))
    refine ⟨r, hrD, hr, hr0, fun t ht ↦ ?_, u, s, h3, fun v hv ↦ ?_⟩
    · have h4 : 0 < cone m u t := hcone ht
      exact h4.trans_le (cone_le hm)
    have hsub : supp (restrict (cone l s) (large (fun v t ↦ W t v) r s u ε)) ⊆
        supp (cone l s) := fun t ht ↦ by
      have h4 : 0 < restrict (cone l s) (large (fun v t ↦ W t v) r s u ε) t := ht
      exact h4.trans_le (restrict_le hcl)
    have key (v : List Bool) (hsv : s <+: v)
        (hv : v ∈ large (fun v t ↦ W t v) r s u ε) :
        (1 - ε) * r [] ≤ sec (fun v t ↦ W t v) r v [] v.length := by
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hsv.length_le
      have h4 := hv hsv k (by omega)
      have h5 : sec (fun v t ↦ W t v) r v u k ≤ sec (fun v t ↦ W t v) r v [] (u.length + k) :=
        sumAt_le_sumAt_nil fun t ↦ by
          split_ifs
          exacts [hr.nonneg t, le_rfl]
      rw [hk, ← hus]
      refine le_trans ?_ (h4.trans h5)
      rcases le_total 0 (1 - ε) with h6 | h6
      · exact mul_le_mul_of_nonneg_left (hr.eq_of_supp hcone) h6
      · exact mul_le_mul_of_nonpos_left (hr.anti List.nil_prefix) h6
    rcases comparable_of_cone (hsub hv) with h4 | h4
    · exact key v h4 (mem_of_restrict hcl hv)
    · have h5 := key s List.prefix_rfl (mem_of_restrict hcl (hmass.pos_of_supp hsub h3))
      obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le h4.length_le
      rw [hj] at h5
      exact h5.trans (sec_anti hW.flip hr h4 (by simp))
  · left
    push Not at h0
    refine Metric.tendsto_atTop.mpr fun e he ↦ ?_
    obtain ⟨K, hK⟩ := h0 e he
    refine ⟨K, fun k hk ↦ ?_⟩
    rw [Real.dist_0_eq_abs, abs_of_nonneg (mass₂_nonneg hm hl)]
    exact (mass₂_antitone hW hm hl rfl hk).trans_lt hK

/-- **Sections of a set of mass zero.** If the product mass of `m` and the restriction of `l` to a
closed set `C` in `W` is zero, then the masses of the sections at the points of `C` tend to zero in
the mean. -/
theorem tendsto_mean (hm : IsMass m) (hl : IsMass l) (hC : Closed C)
    (h : Tendsto (mass₂ W m (restrict l C) [] []) atTop (𝓝 0)) :
    Tendsto (fun k ↦ sumAt (fun v ↦ C.indicator l v * sec (fun v t ↦ W t v) m v [] k) [] k)
      atTop (𝓝 0) := by
  have h1 := tendsto_restrict hl hC (s := [])
  have h2 := h.add ((h1.sub_const (restrict l C [])).mul_const (m []))
  rw [sub_self, zero_mul, add_zero] at h2
  refine squeeze_zero (fun k ↦ sumAt_nonneg fun v ↦ mul_nonneg
    (indicator_nonneg (fun t _ ↦ hl.nonneg t) v) (sec_nonneg hm)) (fun k ↦ ?_) h2
  have hr := isMass_restrict hl hC
  rw [← mass₂_flip, mass₂, ← hr.sumAt_eq (s := []) (k := k)]
  have h3 : (sumAt (C.indicator l) [] k - sumAt (restrict l C) [] k) * m [] =
      sumAt (fun v ↦ m [] * (C.indicator l v + -1 * restrict l C v)) [] k := by
    rw [sumAt_mul, sumAt_add, sumAt_mul]
    ring
  rw [h3, ← sumAt_add]
  refine sumAt_le fun v _ _ ↦ ?_
  have h4 : restrict l C v ≤ C.indicator l v := restrict_le_indicator hl
  have h5 : sec (fun v t ↦ W t v) m v [] k ≤ m [] := sec_le hm
  nlinarith [mul_le_mul_of_nonneg_left h5 (sub_nonneg.mpr h4)]

end TopologyByExample.MeasuredTrees
