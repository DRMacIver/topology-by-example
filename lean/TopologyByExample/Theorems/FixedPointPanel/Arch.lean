/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Bend
public import TopologyByExample.Theorems.FixedPointPanel.Move
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Two panels for a supported change of an arc

Lift the straight arc over the support of a homeomorphism, then
lower the very same arch in the transported chart. The two moves
agree on their common edge pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick

variable {ρ c : ℝ}

theorem parameter_closed (m : ℝ ≃o ℝ) (s : ℝ) :
    s ∈ Icc (m (-ρ)) (m ρ) ↔ |m.symm s| ≤ ρ := by
  rw [mem_Icc, abs_le, m.le_symm_apply, m.symm_apply_le]

theorem parameter_open (m : ℝ ≃o ℝ) (s : ℝ) :
    s ∈ Ioo (m (-ρ)) (m ρ) ↔ |m.symm s| < ρ := by
  rw [mem_Ioo, abs_lt, m.lt_symm_apply, m.symm_apply_lt]

private def arch (ρ c x : ℝ) : ℝ := min c ((ρ - |x|) * (c / (ρ - c)))

private theorem arch_pos (hc : 0 < c) (hρ : c < ρ) {s : ℝ} (hs : |s| < ρ) :
    0 < arch ρ c s :=
  lt_min hc (mul_pos (sub_pos.mpr hs) (div_pos hc (sub_pos.mpr hρ)))

private theorem arch_top (hρ : c < ρ) (hc : 0 < c) {s : ℝ} (hs : |s| ≤ c) :
    arch ρ c s = c := by
  apply min_eq_left
  have hd := sub_pos.mpr hρ
  have h := mul_le_mul_of_nonneg_right (sub_le_sub_left hs ρ) (div_pos hc hd).le
  rwa [mul_div_cancel₀ _ hd.ne'] at h

private theorem arch_zero (hc : 0 < c) {s : ℝ} (hs : |s| = ρ) :
    arch ρ c s = 0 := by
  rw [arch, hs, sub_self, zero_mul, min_eq_right hc.le]

private theorem arch_fixed {G : E ≃ₜ E} (hG : ∀ x, c ≤ ‖x‖ → G x = x)
    (hρ : c < ρ) (hc : 0 < c) (s : ℝ) :
    G ![s, 0, arch ρ c s] = ![s, 0, arch ρ c s] := by
  apply hG
  rcases le_total c |s| with hs | hs
  · exact hs.trans (norm_le_pi_norm ![s, 0, arch ρ c s] 0)
  rw [arch_top hρ hc hs]
  exact (le_abs_self c).trans (norm_le_pi_norm ![s, 0, c] 2)

private theorem in_box {x z : ℝ} (hc : 0 < c) (hρ : c < ρ) (hx : |x| < ρ)
    (hz : z ∈ Icc 0 (arch ρ c x)) : ‖(![x, 0, z] : E)‖ < ρ := by
  rw [pi_norm_lt_iff (hc.trans hρ)]
  intro i
  fin_cases i
  · exact hx
  · exact abs_zero.le.trans_lt (hc.trans hρ)
  · exact (abs_of_nonneg hz.1).le.trans_lt ((hz.2.trans (min_le_left _ _)).trans_lt hρ)

variable {X : Type} [TopologicalSpace X] {O : Set X} {e : E → X} {β γ : ℝ → X}

private theorem move_arch (hc : 0 < c) (hρ : c < ρ) (m : ℝ ≃o ℝ)
    (ha : 0 < m (-ρ)) (hb : m ρ < 1) (he : IsOpenEmbedding e)
    (ho : ∀ x, ‖x‖ ≤ ρ → e x ∈ O)
    (hs : ∀ s, |m.symm s| ≤ ρ → β s = e (axis (m.symm s)))
    (hf : ∀ s, |m.symm s| ≤ ρ → γ s = e ![m.symm s, 0, arch ρ c (m.symm s)])
    (heq : ∀ u ∈ Icc (0 : ℝ) 1, ρ ≤ |m.symm u| → β u = γ u)
    (hclear : ∀ x, ‖x‖ < ρ → ∀ u ∈ Icc (0 : ℝ) 1, ρ ≤ |m.symm u| → e x ≠ β u) :
    Move O β γ := by
  have hp := hc.trans hρ
  let F := (m.symm.toHomeomorph.prodCongr (Homeomorph.refl (ℝ × ℝ))).trans
    TorusTrick.split.symm
  have hl : m (-ρ) < m ρ := m.strictMono (neg_lt_self hp)
  have H : Crossing.Heights (m (-ρ)) (m ρ) (fun _ ↦ 0) (arch ρ c ∘ m.symm) := by
    refine ⟨hl.le, continuousOn_const, ?_, ?_, ?_, ?_⟩
    · have hv := m.symm.continuous
      exact (show Continuous (arch ρ c ∘ m.symm) by unfold arch; fun_prop).continuousOn
    · intro s ht
      exact le_min hc.le (mul_nonneg (sub_nonneg.mpr ((parameter_closed m s).mp ht))
        (div_pos hc (sub_pos.mpr hρ)).le)
    · rw [comp_apply, OrderIso.symm_apply_apply]
      exact (arch_zero hc ((abs_neg _).trans (abs_of_pos hp))).symm
    · rw [comp_apply, OrderIso.symm_apply_apply]
      exact (arch_zero hc (abs_of_pos hp)).symm
  refine ⟨e ∘ F, m (-ρ), m ρ, fun _ ↦ 0, arch ρ c ∘ m.symm,
    he.comp F.isOpenEmbedding, ha, hl, hb, H,
    fun s ht ↦ arch_pos hc hρ ((parameter_open m s).mp ht), ?_,
    fun s ht ↦ hs _ ((parameter_closed m s).mp ht),
    fun s ht ↦ hf _ ((parameter_closed m s).mp ht),
    fun u hu hn ↦ heq u hu (not_lt.mp (mt (parameter_open m u).mpr hn)), ?_⟩
  · rintro _ ⟨s, ht, z, hz, rfl⟩
    have hz' : |z| ≤ ρ :=
      (abs_of_nonneg hz.1).le.trans ((hz.2.trans (min_le_left _ _)).trans hρ.le)
    exact ho _ (norm_vec_le ((parameter_closed m s).mp ht)
      (abs_zero.le.trans hp.le) hz')
  · intro s ht z hz u hu hn
    exact hclear _ (in_box hc hρ ((parameter_open m s).mp ht) hz) u hu
      (not_lt.mp (mt (parameter_open m u).mpr hn))

/-- Move from a straight subarc to its image by a supported
homeomorphism, using exactly two panels. -/
theorem two_panels (hc : 0 < c) (hρ : c < ρ) (m : ℝ ≃o ℝ)
    (ha : 0 < m (-ρ)) (hb : m ρ < 1) (he : IsOpenEmbedding e)
    (ho : ∀ x, ‖x‖ ≤ ρ → e x ∈ O) {G : E ≃ₜ E} (hG : ∀ x, c ≤ ‖x‖ → G x = x)
    (hs : ∀ s, |m.symm s| ≤ ρ → β s = e (axis (m.symm s)))
    (hf : ∀ s, |m.symm s| ≤ ρ → γ s = e (G (axis (m.symm s))))
    (heq : ∀ u ∈ Icc (0 : ℝ) 1, ρ ≤ |m.symm u| → β u = γ u)
    (hclear : ∀ x, ‖x‖ < ρ → ∀ u ∈ Icc (0 : ℝ) 1, ρ ≤ |m.symm u| → e x ≠ β u) :
    ∃ η, Move O β η ∧ Move O η γ := by
  let η (s : ℝ) := if |m.symm s| ≤ ρ then e ![m.symm s, 0, arch ρ c (m.symm s)] else β s
  have hη (s : ℝ) (ht : |m.symm s| ≤ ρ) :
      η s = e ![m.symm s, 0, arch ρ c (m.symm s)] := ite_eq_left ht
  have hout (u : ℝ) (hu : ρ ≤ |m.symm u|) : β u = η u := by
    rcases hu.eq_or_lt with h | h
    · rw [hs u h.ge, hη u h.ge, arch_zero hc h.symm]
      rfl
    exact (ite_eq_right h.not_ge).symm
  have hbound (x : E) : ‖G x‖ < ρ ∨ G x = x := by
    rcases lt_or_ge ‖G x‖ c with h | h
    · exact Or.inl (h.trans hρ)
    exact Or.inr (G.injective (hG _ h))
  refine ⟨η, move_arch hc hρ m ha hb he ho hs hη (fun u _ ↦ hout u) hclear,
    (move_arch hc hρ m ha hb (he.comp G.isOpenEmbedding) ?_ hf ?_
      (fun u hu h ↦ (heq u hu h).symm.trans (hout u h)) ?_).symm⟩
  · intro x hx
    apply ho
    rcases hbound x with h | h
    · exact h.le
    rwa [h]
  · intro s ht
    rw [hη s ht, comp_apply, arch_fixed hG hρ hc]
  · intro x hx u hu h
    rw [← heq u hu h]
    apply hclear (G x) _ u hu h
    rcases hbound x with h | h
    · exact h
    rwa [h]

end TopologyByExample.FixedPointIndex.Panel
