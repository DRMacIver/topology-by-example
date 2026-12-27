/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Retraction

@[expose] public section

/-! # Centers, Corrections

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Cusp MLC.Delay

variable {x y z : ℂ} {U V : Set ℂ} {ρ : ℂ → ℝ}

/-- The closed immediate basins of a cycle, `D_i = B_i(𝔻)`, `i < m`, with coordinates that extend continuously to the circle. -/
structure Sys (m : ℕ) (B : ℕ → ℂ → ℂ) : Prop where
  pos : 0 < m
  diff : ∀ i < m, DifferentiableOn ℂ (B i) (ball 0 1)
  cont : ∀ i < m, ContinuousOn (B i) (closedBall 0 1)
  inj : ∀ i < m, InjOn (B i) (ball 0 1)
  disj : ∀ i < m, ∀ j < m, i ≠ j → Disjoint (B i '' ball 0 1) (B j '' ball 0 1)

namespace Sys
variable {m : ℕ} {B : ℕ → ℂ → ℂ} (S : Sys m B)
include S

lemma eq_of_eq {i j : ℕ} (hi : i < m) (hj : j < m) {a b : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) (h : B i a = B j b) : i = j ∧ a = b := by
  have ha' : a ∈ ball (0 : ℂ) 1 := mem_ball_zero_iff.2 ha
  have hb' : b ∈ ball (0 : ℂ) 1 := mem_ball_zero_iff.2 hb
  by_cases hij : i = j
  · subst hij; exact ⟨rfl, S.inj i hi ha' hb' h⟩
  · exact absurd ⟨_, hb', h.symm⟩ (disjoint_left.1 (S.disj i hi j hj hij) (mem_image_of_mem _ ha'))

omit S in
open Classical in
/-- the radial retraction of the basins without their marked points to internal moduli at least `ρ` -/
noncomputable def R (m : ℕ) (B : ℕ → ℂ → ℂ) (ρ : ℝ) (z : ℂ) : ℂ :=
  if h : ∃ p : ℕ × ℂ, p.1 < m ∧ ‖p.2‖ < ρ ∧ B p.1 p.2 = z then B h.choose.1 (rad' ρ h.choose.2) else z

lemma R_chart {ρ : ℝ} (hρ : ρ ≤ 1) {i : ℕ} (hi : i < m) {b : ℂ} (hb : ‖b‖ < 1) : R m B ρ (B i b) = B i (cout ρ b) := by
  unfold R cout
  split_ifs with h h' h'
  · obtain ⟨h1, h2, h3⟩ := h.choose_spec
    obtain ⟨h4, h5⟩ := S.eq_of_eq h1 hi (h2.trans_le hρ) hb h3
    rw [h4, h5]
  · obtain ⟨h1, h2, h3⟩ := h.choose_spec
    obtain ⟨h4, h5⟩ := S.eq_of_eq h1 hi (h2.trans_le hρ) hb h3
    exact absurd (h5 ▸ h2) h'
  · exact absurd ⟨(i, b), hi, h', rfl⟩ h
  · rfl

omit S in
lemma R_out {ρ : ℝ} {z : ℂ} (h : ∀ i < m, ∀ b : ℂ, ‖b‖ < ρ → B i b ≠ z) : R m B ρ z = z := by
  unfold R
  rw [dite_eq_right]
  rintro ⟨p, h1, h2, h3⟩
  exact h _ h1 _ h2 h3

omit S in
/-- the marked points of the cycle -/
def marks (m : ℕ) (B : ℕ → ℂ → ℂ) : Set ℂ := {z | ∃ i < m, z = B i 0}

/-- outside the disks `{|b_i| < ρ}` the distance to the cycle is bounded by the distance to the marks `E` -/
lemma far {η : ℝ} (h0 : 0 < η) (h1 : η ≤ 1 / 2) {E : Set ℂ} (hEn : E.Nonempty)
    (hE : ∀ e ∈ E, ∃ i < m, ∃ b : ℂ, ‖b‖ ≤ 1 - 2 * η ∧ B i b = e) {z : ℂ} (hz : ∀ i < m, ∀ b : ℂ, ‖b‖ < 1 - η → B i b ≠ z)
    (hzE : z ∉ E) (hEf : E.Finite) : ed E z ≤ 5 / η ^ 4 * ed (marks m B) z := by
  have h2 : infDist z (marks m B) ≤ 5 / η ^ 4 * infDist z E := by
    rw [← div_le_iff₀' (by positivity), le_infDist hEn]
    rintro e he
    obtain ⟨i, hi, b, hb, rfl⟩ := hE e he
    rw [div_le_iff₀' (by positivity)]
    have hb1 : ‖b‖ < 1 := by linarith
    have hr0 : 0 < ‖deriv (B i) 0‖ := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn isOpen_ball (S.diff i hi) (S.inj i hi)
      (mem_ball_self one_pos))
    have h3 := koebe_out (S.diff i hi) (S.inj i hi) (a := b) (r := η) (x := z) h0 (ball_subset_ball' (by rw [dist_zero_right]; linarith))
      fun b' hb' => hz i hi b' (by
        have := norm_add_le (b' - b) b
        rw [sub_add_cancel] at this
        rw [mem_ball_iff_norm] at hb'; linarith)
    have h4 := Koebe.growth (S.diff i hi) (S.inj i hi) hb1
    have h5 := (Koebe.distortion (S.diff i hi) (S.inj i hi) hb1).2
    have hn := norm_nonneg b
    set r := ‖deriv (B i) 0‖
    set d := ‖deriv (B i) b‖
    have h6 : r * η / 4 ≤ d := by
      refine le_trans ?_ h5
      rw [div_le_div_iff₀ (by norm_num) (by positivity)]
      have h7 : (1 + ‖b‖) ^ 3 ≤ 2 ^ 3 := by gcongr; linarith
      calc r * η * (1 + ‖b‖) ^ 3 ≤ r * η * 2 ^ 3 := by gcongr
        _ = r * (2 * η) * 4 := by ring
        _ ≤ r * (1 - ‖b‖) * 4 := by gcongr; linarith
    have h7 : ‖B i b - B i 0‖ ≤ r / (4 * η ^ 2) := by
      refine h4.trans ?_
      have h8 : (2 * η) ^ 2 ≤ (1 - ‖b‖) ^ 2 := by gcongr; linarith
      calc r * ‖b‖ / (1 - ‖b‖) ^ 2 ≤ r * 1 / (2 * η) ^ 2 := by gcongr
        _ = _ := by ring
    have h8 : r / (4 * η ^ 2) ≤ 4 / η ^ 4 * ‖z - B i b‖ := by
      have h9 : η * (r * η / 4) / 4 ≤ ‖z - B i b‖ := le_trans (by gcongr) h3
      calc r / (4 * η ^ 2) = 4 / η ^ 4 * (η * (r * η / 4) / 4) := by field_simp
        _ ≤ _ := by gcongr
    have h9 : infDist z (marks m B) ≤ ‖z - B i 0‖ := by
      rw [← dist_eq_norm]; exact infDist_le_dist_of_mem ⟨i, hi, rfl⟩
    have h10 := norm_add_le (z - B i b) (B i b - B i 0)
    rw [sub_add_sub_cancel] at h10
    rw [dist_eq_norm]
    have h11 : (1:ℝ) ≤ 1 / η ^ 4 := by
      rw [le_div_iff₀ (by positivity), one_mul]; exact pow_le_one₀ h0.le (by linarith)
    calc _ ≤ ‖z - B i b‖ + 4 / η ^ 4 * ‖z - B i b‖ := by linarith
      _ ≤ 1 / η ^ 4 * ‖z - B i b‖ + 4 / η ^ 4 * ‖z - B i b‖ := by nlinarith [norm_nonneg (z - B i b)]
      _ = _ := by ring
  have h3 : 0 < infDist z E := (hEf.isClosed.notMem_iff_infDist_pos hEn).1 hzE
  unfold ed
  rcases (infDist_nonneg (x := z) (s := marks m B)).eq_or_lt with h4 | h4
  · -- the point lies on the cycle: excluded, as `z` is outside the disks
    exfalso
    have hW : (marks m B).Finite := by
      refine ((Finset.range m).finite_toSet.image fun i => B i 0).subset ?_
      rintro _ ⟨i, hi, rfl⟩; exact ⟨i, by simpa using hi, rfl⟩
    have hWn : (marks m B).Nonempty := ⟨_, 0, S.pos, rfl⟩
    obtain ⟨i, hi, h5⟩ := (hW.isClosed.mem_iff_infDist_zero hWn).2 h4.symm
    exact hz i hi 0 (by rw [norm_zero]; linarith) h5.symm
  · rw [inv_le_comm₀ h3 (by positivity), mul_inv, inv_inv, ← div_eq_inv_mul, div_le_iff₀' (by positivity)]
    exact h2

/-- **The retraction at `s = -s₀`** (and at the center of `H`), Section 10.5. The marks `E` have internal moduli at most `1 - 2η`; the
retraction to moduli at least `1 - η` increases the lengths at most by the factor `512/η⁴`. -/
lemma R_local {η : ℝ} (h0 : 0 < η) (h1 : η ≤ 1 / 2) {E : Set ℂ} (hEn : E.Nonempty)
    (hE : ∀ e ∈ E, ∃ i < m, ∃ b : ℂ, ‖b‖ ≤ 1 - 2 * η ∧ B i b = e) (hEf : E.Finite) {z : ℂ} (hz : z ∉ marks m B) :
    (∃ M : ℝ≥0, (∃ s ∈ 𝓝 z, LipschitzOnWith M (R m B (1 - η)) s) ∧
      M * ed E (R m B (1 - η) z) ≤ 512 / η ^ 4 * ed (marks m B) z) ∧
    ∀ i < m, ∀ b : ℂ, ‖b‖ < 1 - η → B i b ≠ R m B (1 - η) z := by
  have hρ : 1 - η ≤ 1 := by linarith
  have hEout : ∀ z, (∀ i < m, ∀ b : ℂ, ‖b‖ < 1 - η → B i b ≠ z) → z ∉ E := fun z hz he => by
    obtain ⟨i, hi, b, hb, h2⟩ := hE z he
    exact hz i hi b (by linarith) h2
  have hedW := ed_nonneg (marks m B) z
  have h45 : 5 / η ^ 4 ≤ 160 / η ^ 4 := by gcongr; norm_num
  by_cases hzi : ∃ i < m, ∃ b : ℂ, ‖b‖ < 1 ∧ B i b = z
  · obtain ⟨i, hi, b, hb, rfl⟩ := hzi
    have hb0 : b ≠ 0 := by rintro rfl; exact hz ⟨i, hi, rfl⟩
    have hbp := norm_pos_iff.2 hb0
    have hbB : b ∈ ball (0 : ℂ) 1 := mem_ball_zero_iff.2 hb
    have hc1 : ‖cout (1 - η) b‖ < 1 := by
      unfold cout; split_ifs
      · rw [norm_rad' (by linarith) hb0]; linarith
      · exact hb
    have hcρ : 1 - η ≤ ‖cout (1 - η) b‖ := by
      unfold cout; split_ifs with h
      · rw [norm_rad' (by linarith) hb0]
      · exact not_lt.1 h
    have hcB : cout (1 - η) b ∈ ball (0 : ℂ) 1 := mem_ball_zero_iff.2 hc1
    have hRz : R m B (1 - η) (B i b) = B i (cout (1 - η) b) := S.R_chart hρ hi hb
    have hout : ∀ j < m, ∀ b' : ℂ, ‖b'‖ < 1 - η → B j b' ≠ R m B (1 - η) (B i b) := by
      intro j hj b' hb' h2
      rw [hRz] at h2
      have := (S.eq_of_eq hj hi (hb'.trans_le hρ) hc1 h2).2
      rw [← this] at hcρ; linarith
    refine ⟨?_, hout⟩
    have hL := chart_lip isOpen_ball (S.diff i hi) (S.inj i hi) hbB hcB (cout_lip (by linarith) hρ hb0 hb.le) (R := R m B (1 - η)) (by
      filter_upwards [isOpen_ball.mem_nhds hbB] with b' hb'
      exact S.R_chart hρ hi (mem_ball_zero_iff.1 hb'))
    refine ⟨_, hL, ?_⟩
    have hd := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn isOpen_ball (S.diff i hi) (S.inj i hi) hbB)
    have hdc := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn isOpen_ball (S.diff i hi) (S.inj i hi) hcB)
    push_cast
    rcases lt_or_ge ‖b‖ (1 - η) with h2 | h2
    · -- inside
      have hcn : ‖cout (1 - η) b‖ = 1 - η := by unfold cout; rw [ite_eq_left h2, norm_rad' (by linarith) hb0]
      set c := cout (1 - η) b
      have h3 : ed E (B i c) ≤ 4 / (η * ‖deriv (B i) c‖) := by
        rw [ed, inv_le_comm₀ ((hEf.isClosed.notMem_iff_infDist_pos hEn).1 (hRz ▸ hEout _ hout)) (by positivity), inv_div, le_infDist hEn]
        intro e he
        obtain ⟨j, hj, a, ha, h4⟩ := hE e he
        rw [dist_comm, dist_eq_norm]
        refine koebe_out (S.diff i hi) (S.inj i hi) h0 (ball_subset_ball' (by rw [dist_zero_right, hcn]; linarith)) fun b' hb' h5 => ?_
        have hb1 : ‖b' - c‖ < η := mem_ball_iff_norm.1 hb'
        have hb2 : ‖b'‖ < 1 := by
          have := norm_add_le (b' - c) c
          rw [sub_add_cancel, hcn] at this; linarith
        have h6 := (S.eq_of_eq hi hj hb2 (by linarith) (h5.trans h4.symm)).2
        have := norm_sub_norm_le c b'
        rw [norm_sub_rev, h6, hcn] at this
        rw [h6] at hb1; linarith
      have h4 := Koebe.growth (S.diff i hi) (S.inj i hi) hb
      have h5 := (Koebe.distortion (S.diff i hi) (S.inj i hi) hb).2
      set r := ‖deriv (B i) 0‖
      have hr0 : 0 < r := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn isOpen_ball (S.diff i hi) (S.inj i hi) (mem_ball_self one_pos))
      have h6 : r * η / 8 ≤ ‖deriv (B i) b‖ := by
        refine le_trans ?_ h5
        rw [div_le_div_iff₀ (by norm_num) (by positivity)]
        have h7 : (1 + ‖b‖) ^ 3 ≤ 2 ^ 3 := by gcongr; linarith
        calc r * η * (1 + ‖b‖) ^ 3 ≤ r * η * 2 ^ 3 := by gcongr
          _ = r * η * 8 := by ring
          _ ≤ r * (1 - ‖b‖) * 8 := by gcongr; linarith
      have h7 : infDist (B i b) (marks m B) ≤ r * ‖b‖ / η ^ 2 := by
        refine (infDist_le_dist_of_mem (show B i 0 ∈ marks m B from ⟨i, hi, rfl⟩)).trans ?_
        rw [dist_eq_norm]
        refine h4.trans ?_
        have h8 : η ^ 2 ≤ (1 - ‖b‖) ^ 2 := by gcongr; linarith
        gcongr
      have h8 : 0 < infDist (B i b) (marks m B) := by
        have hW : (marks m B).Finite := by
          refine ((Finset.range m).finite_toSet.image fun i => B i 0).subset ?_
          rintro _ ⟨i, hi, rfl⟩; exact ⟨i, by simpa using hi, rfl⟩
        exact (hW.isClosed.notMem_iff_infDist_pos ⟨_, 0, S.pos, rfl⟩).1 hz
      have h9 : η ^ 2 / (r * ‖b‖) ≤ ed (marks m B) (B i b) := by
        rw [ed, le_inv_comm₀ (by positivity) h8, inv_div]; exact h7
      rw [hRz]
      calc 2 * ‖deriv (B i) c‖ * (4 / ‖b‖ * (2 * ‖deriv (B i) b‖⁻¹)) * ed E (B i c)
          ≤ 2 * ‖deriv (B i) c‖ * (4 / ‖b‖ * (2 * (r * η / 8)⁻¹)) * (4 / (η * ‖deriv (B i) c‖)) := by
            have := ed_nonneg E (B i c); gcongr
        _ = 512 / η ^ 4 * (η ^ 2 / (r * ‖b‖)) := by field_simp; ring
        _ ≤ _ := by gcongr
    · -- in the collar
      have hcn : cout (1 - η) b = b := by unfold cout; rw [ite_eq_right (not_lt.2 h2)]
      rw [hRz, hcn]
      have h3 := S.far h0 h1 hEn hE (z := B i b) (fun j hj b' hb' h => by
        have := (S.eq_of_eq hj hi (by linarith) hb h).2
        rw [this] at hb'; linarith) (hEout _ (by rw [hRz, hcn] at hout; exact hout)) hEf
      have h4 : 4 / ‖b‖ ≤ 8 := by rw [div_le_iff₀ hbp]; linarith
      calc 2 * ‖deriv (B i) b‖ * (4 / ‖b‖ * (2 * ‖deriv (B i) b‖⁻¹)) * ed E (B i b)
          = 4 * (4 / ‖b‖) * ed E (B i b) := by field_simp; ring
        _ ≤ 4 * 8 * (5 / η ^ 4 * ed (marks m B) (B i b)) := by gcongr; exact ed_nonneg _ _
        _ = 160 / η ^ 4 * ed (marks m B) (B i b) := by ring
        _ ≤ _ := by gcongr; norm_num
  · push Not at hzi
    have hout : ∀ i < m, ∀ b : ℂ, ‖b‖ < 1 - η → B i b ≠ z := fun i hi b hb => hzi i hi b (by linarith)
    rw [R_out hout]
    have hcl : IsClosed (⋃ i ∈ Finset.range m, B i '' closedBall 0 (1 - η)) :=
      isClosed_biUnion_finset fun i hi => ((isCompact_closedBall _ _).image_of_continuousOn
        ((S.cont i (Finset.mem_range.1 hi)).mono (closedBall_subset_closedBall hρ))).isClosed
    refine ⟨⟨1, ⟨_, hcl.isOpen_compl.mem_nhds ?_, ?_⟩, ?_⟩, hout⟩
    · simp only [mem_compl_iff, mem_iUnion, not_exists]
      rintro i hi ⟨b, hb, h2⟩
      exact hzi i (Finset.mem_range.1 hi) b (by rw [mem_closedBall_zero_iff] at hb; linarith) h2
    · have h2 : ∀ w ∈ (⋃ i ∈ Finset.range m, B i '' closedBall 0 (1 - η))ᶜ, R m B (1 - η) w = w := fun w hw => by
        refine R_out fun i hi b hb h3 => hw ?_
        simp only [mem_iUnion]
        exact ⟨i, Finset.mem_range.2 hi, b, mem_closedBall_zero_iff.2 hb.le, h3⟩
      intro w hw w' hw'
      rw [h2 w hw, h2 w' hw', ENNReal.coe_one, one_mul]
    · have h2 := S.far h0 h1 hEn hE hout (hEout z hout) hEf
      rw [NNReal.coe_one, one_mul]
      refine h2.trans ?_
      gcongr; norm_num

end Sys

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers

variable {x y z x' : ℂ} {U V : Set ℂ} {ρ : ℂ → ℝ}

/-! ## Algebra of short paths -/

/-- a path in `U`, as a path in the subspace `U` -/
def res (γ : Path x y) (h : ∀ t, γ t ∈ U) : Path (⟨x, γ.source ▸ h 0⟩ : U) ⟨y, γ.target ▸ h 1⟩ :=
  ⟨⟨fun t => ⟨γ t, h t⟩, by fun_prop⟩, by simp, by simp⟩

lemma homIn_of_sub {x y : U} {α β : Path x y} (h : α.Homotopic β) :
    HomIn U (α.map continuous_subtypeVal) (β.map continuous_subtypeVal) := by
  obtain ⟨F⟩ := h
  exact ⟨F.map ⟨_, continuous_subtypeVal⟩, fun p => (F p).2⟩

/-- `(α κ) (κ⁻¹ β) ~ α β` in `U` -/
lemma homIn_insert {α : Path x y} {β : Path y z} {κ : Path y x'} (h₁ : ∀ t, α t ∈ U) (h₂ : ∀ t, β t ∈ U) (h₃ : ∀ t, κ t ∈ U) :
    HomIn U (α.trans β) ((α.trans κ).trans (κ.symm.trans β)) := by
  have h : ((res α h₁).trans (res β h₂)).Homotopic (((res α h₁).trans (res κ h₃)).trans ((res κ h₃).symm.trans (res β h₂))) := by
    rw [← Path.Homotopic.Quotient.eq]
    simp only [Path.Homotopic.Quotient.mk_trans, Path.Homotopic.Quotient.mk_symm]
    rw [Path.Homotopic.Quotient.trans_assoc, ← Path.Homotopic.Quotient.trans_assoc (Path.Homotopic.Quotient.mk (res κ h₃)),
      Path.Homotopic.Quotient.trans_symm, Path.Homotopic.Quotient.refl_trans]
  have h3 := homIn_of_sub h
  simp only [Path.map_trans] at h3
  exact h3

lemma len_neg (ρ : ℂ → ℝ) (γ : ℝ → ℂ) : len ρ (fun t => γ (1 - t)) 0 1 = len ρ γ 0 1 := by
  unfold len
  have himg : (fun t : ℝ => 1 - t) '' Icc 0 1 = Icc 0 1 := by simp
  conv_rhs => rw [← himg, lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Icc (f' := fun _ => -1)
    (fun t _ => by simpa using ((hasDerivAt_id t).const_sub 1).hasDerivWithinAt) (fun s _ t _ h => by simpa using h)]
  refine lintegral_congr fun t => ?_
  rw [deriv_comp_const_sub, eNorm_neg]; simp

lemma Short.symm {γ : Path x y} {ℓ : ℝ} (h : Short U ρ γ ℓ) : Short U ρ γ.symm ℓ := by
  obtain ⟨δ, h1, ⟨F, hF⟩, h3⟩ := h
  refine ⟨δ.symm, ?_, ⟨F.symm₂, fun p => hF (p.1, σ p.2)⟩, ?_⟩
  · rw [Path.extend_symm]
    exact h1.comp ((contDiff_const.sub contDiff_id : ContDiff ℝ 1 fun t : ℝ => 1 - t).locallyLipschitz)
  · rw [Path.extend_symm, len_neg]; exact h3

lemma Short.mem {γ : Path x y} {ℓ : ℝ} (h : Short U ρ γ ℓ) (t : I) : γ t ∈ U := by
  obtain ⟨δ, -, h2, -⟩ := h; exact h2.left t

/-- the image under a holomorphic map -/
lemma Short.image {γ : Path x y} {ℓ : ℝ} {Ω : Set ℂ} (h : Short U ρ γ ℓ) (hΩ : IsOpen Ω) (hU : U ⊆ Ω) {Ψ : ℂ → ℂ}
    (hd : DifferentiableOn ℂ Ψ Ω) (hV : MapsTo Ψ U V) {ρ' : ℂ → ℝ} (hρ' : ∀ z, 0 ≤ ρ' z) (hρ : ∀ b ∈ U, ρ' (Ψ b) * ‖deriv Ψ b‖ ≤ ρ b) :
    Short V ρ' (mapOn γ (hd.continuousOn.mono hU) h.mem) ℓ := by
  obtain ⟨δ, h1, h2, h3⟩ := h
  have h5 : ∀ t, δ t ∈ U := h2.right
  refine ⟨mapOn δ (hd.continuousOn.mono hU) h5, ?_, h2.image (hd.continuousOn.mono hU) hV (fun t => rfl) (fun t => rfl), le_trans ?_ h3⟩
  · exact ll_comp (φ := Ψ) h1 fun t => ((hd.analyticAt (hΩ.mem_nhds (hU (extend_mem h5 t)))).contDiffAt.restrict_scalars ℝ)
  · unfold len
    refine setLIntegral_mono_ae' measurableSet_Icc ?_
    filter_upwards [ae_diff h1] with t ht _
    have h6 := extend_mem h5 t
    have h7 : HasDerivAt (mapOn δ (hd.continuousOn.mono hU) h5).extend (deriv δ.extend t • deriv Ψ (δ.extend t)) t :=
      (hd.differentiableAt (hΩ.mem_nhds (hU h6))).hasDerivAt.scomp t ht.hasDerivAt
    rw [mapOn_extend, h7.deriv, ← ofReal_norm, ← ofReal_norm, ← ENNReal.ofReal_mul (hρ' _),
      ← ENNReal.ofReal_mul ((mul_nonneg (hρ' _) (norm_nonneg _)).trans (hρ _ h6)), norm_smul]
    refine ENNReal.ofReal_le_ofReal ?_
    calc _ = ρ' (Ψ (δ.extend t)) * ‖deriv Ψ (δ.extend t)‖ * ‖deriv δ.extend t‖ := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (hρ _ h6) (norm_nonneg _)

/-- the initial part of a path can be changed: `α β` against `α' β` -/
lemma homIn_change {α : Path x y} {α' : Path x' y} {β : Path y z} (h₁ : ∀ t, α t ∈ U) (h₂ : ∀ t, α' t ∈ U) (h₃ : ∀ t, β t ∈ U) :
    HomIn U (α.trans β) ((α.trans α'.symm).trans (α'.trans β)) := by
  have := homIn_insert (α := α) (β := β) (κ := α'.symm) h₁ h₃ fun t => h₂ _
  rwa [Path.symm_symm] at this

lemma Short.change {α : Path x y} {α' : Path x' y} {β : Path y z} {a b : ℝ} (h : Short U ρ (α.trans α'.symm) a) (h' : Short U ρ (α'.trans β) b)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (h₁ : ∀ t, α t ∈ U) (h₂ : ∀ t, α' t ∈ U) (h₃ : ∀ t, β t ∈ U) : Short U ρ (α.trans β) (a + b) :=
  (h.trans h' ha hb).congr (homIn_change h₁ h₂ h₃)

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers

variable {x y z x' : ℂ} {U V : Set ℂ} {ρ : ℂ → ℝ}

/-! ## Bounded corrections in a coordinate disk -/

/-- Koebe: if `Ψ` is univalent on `D(b, r)` and its image contains no point of `E`, the length element `|dz|/dist(z, E)` at the center
is at most `4 |db| / r`. -/
lemma dens {Ψ : ℂ → ℂ} {E : Set ℂ} (hE : E.Nonempty) {b : ℂ} {r : ℝ} (hr : 0 < r) (hd : DifferentiableOn ℂ Ψ (ball b r))
    (hi : InjOn Ψ (ball b r)) (hav : ∀ w ∈ ball b r, Ψ w ∉ E) : ed E (Ψ b) * ‖deriv Ψ b‖ ≤ 4 / r := by
  have h0 := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn isOpen_ball hd hi (mem_ball_self hr))
  have h1 : r * ‖deriv Ψ b‖ / 4 ≤ infDist (Ψ b) E := by
    rw [le_infDist hE]
    intro e he
    by_contra! h
    obtain ⟨w, hw, rfl⟩ := Cusp.quarter' hr hd hi (mem_ball.2 (by rwa [dist_comm]))
    exact hav w hw he
  have h2 : 0 < infDist (Ψ b) E := lt_of_lt_of_le (by positivity) h1
  rw [ed, ← div_eq_inv_mul, div_le_div_iff₀ h2 hr]
  linarith

open Classical in
/-- radial projection to the disk of radius `ρ` -/
noncomputable def cin (ρ : ℝ) (b : ℂ) : ℂ := if ρ < ‖b‖ then rad' ρ b else b

lemma cin_eq {ρ : ℝ} (hρ : 0 < ρ) (b : ℂ) : cin ρ b = ((ρ / max ρ ‖b‖ : ℝ) : ℂ) * b := by
  unfold cin rad'
  split_ifs with h
  · rw [max_eq_right h.le]
  · rw [max_eq_left (not_lt.1 h), div_self hρ.ne']; simp

lemma continuous_cin {ρ : ℝ} (hρ : 0 < ρ) : Continuous (cin ρ) := by
  have : cin ρ = fun b => ((ρ / max ρ ‖b‖ : ℝ) : ℂ) * b := funext (cin_eq hρ)
  rw [this]
  have h1 : ∀ b : ℂ, max ρ ‖b‖ ≠ 0 := fun b => (lt_of_lt_of_le hρ (le_max_left _ _)).ne'
  exact (continuous_ofReal.comp (continuous_const.div (continuous_const.max continuous_norm) h1)).mul continuous_id

lemma cin_norm {ρ : ℝ} (hρ : 0 < ρ) (b : ℂ) : ‖cin ρ b‖ ≤ ρ := by
  unfold cin
  split_ifs with h
  · rw [norm_rad' hρ.le (norm_pos_iff.1 (hρ.trans h))]
  · exact not_lt.1 h

lemma cin_sub {ρ : ℝ} (hρ : 0 < ρ) {b : ℂ} {δ : ℝ} (hδ : 0 ≤ δ) (hb : ‖b‖ ≤ ρ + δ) : ‖cin ρ b - b‖ ≤ δ := by
  unfold cin
  split_ifs with h
  · have hb0 : 0 < ‖b‖ := hρ.trans h
    have h11 : rad' ρ b - b = (((ρ - ‖b‖) / ‖b‖ : ℝ) : ℂ) * b := by
      have : (‖b‖ : ℂ) ≠ 0 := by exact_mod_cast hb0.ne'
      rw [rad']; push_cast; field_simp
    rw [h11, norm_mul, norm_real, Real.norm_eq_abs, abs_div, abs_of_pos hb0, div_mul_cancel₀ _ hb0.ne', abs_le]
    constructor <;> linarith
  · simpa using hδ

/-- **Bounded correction** (proofs of Lemma 10.6 and of Section 10.5). A path in the closed coordinate disk that stays at distance `η` from
the marks `P`, has its ends in `|b| ≤ 1 - η`, and consists of `N` arcs of diameter at most `η/64`, costs at most `16 N`. -/
theorem disk_short {Ψ : ℂ → ℂ} (hc : ContinuousOn Ψ (closedBall 0 1)) (hd : DifferentiableOn ℂ Ψ (ball 0 1)) (hi : InjOn Ψ (ball 0 1))
    {E : Set ℂ} (hE : E.Nonempty) {P : Set ℂ} (hp : ∀ b ∈ closedBall (0 : ℂ) 1, b ∉ P → Ψ b ∉ E) {a b : ℂ} (κ : Path a b)
    (hκ : ∀ t, κ t ∈ closedBall (0 : ℂ) 1 \ P) {η : ℝ} (hη : 0 < η) (hη1 : η ≤ 1) (hκη : ∀ t, ∀ p ∈ P, η ≤ ‖κ t - p‖) (ha : ‖a‖ ≤ 1 - η / 2)
    (hb : ‖b‖ ≤ 1 - η / 2) {t : ℕ → ℝ} {N : ℕ} (ht : Monotone t) (h0 : t 0 = 0) (h1 : t N = 1)
    (hs : ∀ i < N, ∀ s ∈ Icc (t i) (t (i + 1)), ‖κ.extend s - κ.extend (t i)‖ ≤ η / 64) :
    Short Eᶜ (ed E) (mapOn κ (hc.mono sdiff_subset) hκ) (16 * N) := by
  set ρ := 1 - η / 2 with hρ
  have hρ0 : 0 < ρ := by linarith
  have e1 : cin ρ a = a := by unfold cin; rw [ite_eq_right (not_lt.2 ha)]
  have e2 : cin ρ b = b := by unfold cin; rw [ite_eq_right (not_lt.2 hb)]
  let κ' : Path a b := (κ.map (continuous_cin hρ0)).cast e1.symm e2.symm
  have hκ' : ∀ s : ℝ, κ'.extend s = cin ρ (κ.extend s) := fun s => rfl
  have hκ1 : ∀ t : I, ‖κ t‖ ≤ 1 := fun t => mem_closedBall_zero_iff.1 (hκ t).1
  have hκs : ∀ s : ℝ, ‖κ.extend s‖ ≤ 1 := fun s => hκ1 _
  have hκp : ∀ s : ℝ, ∀ p ∈ P, η ≤ ‖κ.extend s - p‖ := fun s => hκη _
  have hmv : ∀ s : ℝ, ‖κ'.extend s - κ.extend s‖ ≤ η / 2 := fun s => by
    rw [hκ']; exact cin_sub hρ0 (by linarith) (by have := hκs s; linarith)
  have hV : MapsTo Ψ (closedBall 0 1 \ P) Eᶜ := fun w hw => hp w hw.1 hw.2
  have hh : HomIn (closedBall (0 : ℂ) 1 \ P) κ κ' := by
    refine HomIn.of_segment fun s w hw => ⟨?_, ?_⟩
    · refine (convex_closedBall (0 : ℂ) 1).segment_subset (hκ s).1 ?_ hw
      rw [mem_closedBall_zero_iff]; exact (cin_norm hρ0 _).trans (by linarith)
    · intro hwP
      have h2 : ‖w - κ s‖ ≤ ‖κ' s - κ s‖ := by
        obtain ⟨u, v, hu, hv, huv, rfl⟩ := hw
        have : u • κ s + v • κ' s - κ s = v • (κ' s - κ s) := by rw [smul_sub, show u = 1 - v by linarith, sub_smul, one_smul]; ring
        rw [this, norm_smul, Real.norm_of_nonneg hv]
        exact mul_le_of_le_one_left (norm_nonneg _) (by linarith)
      have h3 := hκη s w hwP
      have h4 := hmv s
      rw [Path.extend_apply _ s.2, Path.extend_apply _ s.2] at h4
      rw [norm_sub_rev] at h2
      change η ≤ _ at h3
      have h5 : ‖κ' s - κ s‖ ≤ η / 2 := h4
      linarith
  -- the pushed path runs through `N` disks of radius `η/8`
  have hdist : ∀ s : ℝ, ∀ w, ‖w - κ'.extend s‖ < η / 4 → w ∈ ball (0 : ℂ) 1 \ P := fun s w hw => by
    constructor
    · rw [mem_ball_zero_iff]
      have h2 := norm_add_le (w - κ'.extend s) (κ'.extend s)
      rw [sub_add_cancel] at h2
      have h3 : ‖κ'.extend s‖ ≤ ρ := cin_norm hρ0 _
      linarith
    · intro hwP
      have h2 := hκp s w hwP
      have h3 := norm_sub_le_norm_sub_add_norm_sub (κ.extend s) (κ'.extend s) w
      have h4 := hmv s
      rw [norm_sub_rev] at h4 hw
      linarith
  have hlip : ∀ u v : ℂ, ‖v‖ ≤ 1 → ‖u‖ ≤ 1 → ‖cin ρ u - cin ρ v‖ ≤ 4 * ‖u - v‖ := by
    intro u v hv hu
    have hn := norm_nonneg (u - v)
    have key : ∀ u v : ℂ, ‖u‖ ≤ ρ → ρ < ‖v‖ → ‖v‖ ≤ 1 → ‖u - rad' ρ v‖ ≤ 4 * ‖u - v‖ := fun u v h2 h3 h4 => by
      have h5 := cin_sub hρ0 (b := v) (δ := ‖v‖ - ρ) (by linarith) (by linarith)
      unfold cin at h5; rw [ite_eq_left h3] at h5
      have h6 := norm_sub_le_norm_sub_add_norm_sub u v (rad' ρ v)
      have h7 := norm_sub_norm_le v u
      rw [norm_sub_rev] at h5; rw [norm_sub_rev v u] at h7
      linarith [norm_nonneg (u - v)]
    unfold cin
    split_ifs with h2 h3 h3
    · refine (rad'_sub hρ0.le (norm_pos_iff.1 (hρ0.trans h2)) (norm_pos_iff.1 (hρ0.trans h3))).trans ?_
      have : 2 * ρ / ‖u‖ ≤ 4 := by rw [div_le_iff₀ (hρ0.trans h2)]; linarith
      gcongr
    · rw [norm_sub_rev, norm_sub_rev u]; exact key v u (not_lt.1 h3) h2 hu
    · exact key u v (not_lt.1 h2) h3 hv
    · linarith
  have hS : Short (ball (0 : ℂ) 1 \ P) (fun b => ed E (Ψ b) * ‖deriv Ψ b‖) κ' (2 * 8 * N) := by
    -- the density is only used on the balls
    refine short_of_balls κ' ht h0 h1 (c := fun i => κ'.extend (t i)) (r := fun _ => η / 8) (by norm_num) (fun i _ w hw => ?_)
      (fun i _ w hw => ?_) fun i hi' s hs' => ?_
    · exact hdist (t i) w (by rw [mem_ball_iff_norm] at hw; linarith)
    · have hsub : ball w (η / 8) ⊆ ball (0 : ℂ) 1 \ P := fun v hv => hdist (t i) v (by
        rw [mem_ball_iff_norm] at hw hv
        have := norm_sub_le_norm_sub_add_norm_sub v w (κ'.extend (t i))
        linarith)
      refine (dens hE (by linarith) (hd.mono fun v hv => (hsub hv).1) (hi.mono fun v hv => (hsub hv).1) fun v hv =>
        hV ⟨ball_subset_closedBall (hsub hv).1, (hsub hv).2⟩).trans ?_
      gcongr; norm_num
    · rw [mem_ball_iff_norm, hκ', hκ']
      refine (hlip _ _ (hκs _) (hκs _)).trans_lt ?_
      have := hs i hi' s hs'
      linarith
  have h9 := hS.image (V := Eᶜ) (ρ' := ed E) isOpen_ball sdiff_subset hd (fun w hw => hV ⟨ball_subset_closedBall hw.1, hw.2⟩)
    (ed_nonneg E) fun b _ => le_rfl
  have h10 : HomIn Eᶜ (mapOn κ (hc.mono sdiff_subset) hκ) (mapOn κ' (hd.continuousOn.mono sdiff_subset) hS.mem) :=
    hh.image (hc.mono sdiff_subset) hV (fun t => rfl) fun t => rfl
  exact (h9.congr h10).mono (by linarith)

end MLC.Centers
end
