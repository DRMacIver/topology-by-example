/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Ordinary
public import TopologyByExample.Theorems.Develop

/-!
# Failure of semimetrizability along the axis

At a fixed scale a symmetric neighbourhood system cannot avoid
an entire band of oscillation on a dense set of midpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- The canonical point on the axis uses the midpoint of its fibre. -/
noncomputable def onAxis (E : Set ℝ) (a : ℝ) (ha : |a| ≤ 1) : Space E :=
  up E (a, 0, 0) ⟨ha, by simp⟩

theorem onAxis_zero (x : E) (hx : |(x : ℝ)| ≤ 1) :
    z x (onAxis E x hx) = 0 := by
  change coord x (x, 0, 0) 0 = 0
  simp [coord]

private theorem near_site {R : Set E} {a : ℝ}
    (ha : a ∈ interior (closure (Subtype.val '' R))) {ε : ℝ} (hε : 0 < ε) :
    ∃ x ∈ R, |(x : ℝ) - a| < ε ∧ 1 / 2 < |wave x a| := by
  obtain ⟨δ, hd, hs⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp ha)
  obtain ⟨b, hb, hb', hw⟩ := wave_near a 1 (by simp) (lt_min hd hε)
  obtain ⟨hd', he'⟩ := lt_min_iff.mp hb'
  have hcl : b ∈ closure (Subtype.val '' R) := hs (by rwa [Metric.mem_ball, Real.dist_eq])
  have h₁ : Metric.ball a ε ∈ 𝓝 b :=
    Metric.isOpen_ball.mem_nhds (by rwa [Metric.mem_ball, Real.dist_eq])
  have h₂ : ∀ᶠ t in 𝓝 b, 1 / 2 < |wave a t| :=
    (continuousAt_wave hb.ne').abs.eventually (lt_mem_nhds (by norm_num [hw]))
  obtain ⟨_, ⟨hx, hy⟩, x, hx', rfl⟩ := mem_closure_iff_nhds.mp hcl _ (inter_mem h₁ h₂)
  refine ⟨x, hx', by rwa [Metric.mem_ball, Real.dist_eq] at hx, ?_⟩
  rw [wave, ← neg_sub, inv_neg, Real.sin_neg, abs_neg]
  exact hy

variable {Y : Type*} [TopologicalSpace Y]

/-- Even retaining just the midpoints on the axis prevents a
semimetric when the sites are thin and uncountable. -/
theorem Thin.not_semiMetric (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1) (hu : ¬E.Countable)
    {i : Y → Space E} (hi : IsEmbedding i)
    (hm : ∀ a, ∀ ha : |a| ≤ 1, onAxis E a ha ∈ range i) :
    ¬Develop.Semi Y := by
  intro hd
  obtain ⟨-, B, hs, hB⟩ := hd.out
  choose p hp using fun x : E ↦ hm x (hb _ x.property)
  let U (x : E) := {y : Y | |z x (i y)| < 1 / 2}
  let R (n : ℕ) := {x : E | B n (p x) ⊆ U x}
  have hR (n) : (R n).Countable := by
    let S := Subtype.val '' R n
    have hS : S ⊆ Icc (-1 : ℝ) 1 := by
      rintro _ ⟨x, -, rfl⟩
      exact abs_le.mp (hb x x.property)
    suffices he : interior (closure S) = ∅ by
      have hr := h (R n)
      rwa [interiorSites, he, preimage_empty, sdiff_empty] at hr
    by_contra he
    obtain ⟨a, ha, ha'⟩ := h.ordinary.exists_mem_open isOpen_interior
      (ne_empty_iff_nonempty.mp he)
    have ha'' : |a| ≤ 1 := abs_le.mpr (closure_minimal hS isClosed_Icc (interior_subset ha'))
    obtain ⟨q, hq⟩ := hm a ha''
    have hq' : ∀ x, ¬Over (i q) x := by
      intro x hx
      rw [hq] at hx
      exact ha ((show a = x.val from hx.1).symm ▸ x.property)
    obtain ⟨V, hv, hV⟩ := mem_comap.mp (show B n q ∈ comap i (𝓝 (i q)) by
      rw [← hi.nhds_eq_comap]
      exact (hB q).mem_of_mem trivial)
    obtain ⟨ε, he, hbox⟩ := ordinary_box hq' hv
    obtain ⟨x, hx, hx', hw⟩ := near_site ha' he
    have him : i (p x) ∈ V := by
      rw [hp]
      rw [hq] at hbox
      have h0 : |(0 : ℝ) - 0| < ε := by simpa using he
      exact hbox _ hx' h0 h0
    have hl : |z x (i q)| < 1 / 2 := hx (hs n q (p x) (hV him))
    rw [ratio (hq' x), hq] at hl
    have hne : a ≠ x.val := fun he' ↦ ha (he'.symm ▸ x.property)
    change |((0 : ℝ) + signal x a) / (0 + |a - x|)| < 1 / 2 at hl
    rw [zero_add, zero_add, signal, mul_div_cancel_left₀ _
      (abs_ne_zero.mpr (sub_ne_zero.mpr hne))] at hl
    exact hw.not_ge hl.le
  apply hu
  refine ((countable_iUnion hR).image Subtype.val).mono ?_
  intro x hx
  let y : E := ⟨x, hx⟩
  have hy : U y ∈ 𝓝 (p y) := by
    apply (isOpen_lt (((continuous_z y).comp hi.continuous).abs) continuous_const).mem_nhds
    change |z y (i (p y))| < 1 / 2
    rw [hp, onAxis_zero]
    norm_num
  obtain ⟨n, -, hn⟩ := (hB _).mem_iff.mp hy
  exact ⟨y, mem_iUnion.mpr ⟨n, hn⟩, rfl⟩

end TopologyByExample.LuzinResolution
