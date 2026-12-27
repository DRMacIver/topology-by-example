/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Comparison

@[expose] public section

/-! # Centers, Admissibility

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The final retraction to the admissible points -/

open Classical in
/-- radial retraction to the disk of radius `ρ` -/
noncomputable def cinn (ρ : ℝ) (b : ℂ) : ℂ := if ρ < ‖b‖ then rad' ρ b else b

lemma norm_cinn {ρ : ℝ} (h0 : 0 < ρ) {b : ℂ} (hb : ρ ≤ ‖b‖) : ‖cinn ρ b‖ = ρ := by
  unfold cinn
  split_ifs with h
  · exact norm_rad' h0.le (norm_pos_iff.1 (h0.trans h))
  · exact le_antisymm (not_lt.1 h) hb

lemma cinn_lip {ρ : ℝ} (h0 : 0 < ρ) {b : ℂ} (hb : ρ ≤ ‖b‖) : ∃ s ∈ 𝓝 b, LipschitzOnWith (4 * ρ.toNNReal / ‖b‖₊) (cinn ρ) s := by
  have hp : 0 < ‖b‖ := h0.trans_le hb
  have key : ∀ b1 b2 : ℂ, ‖b‖ / 2 < ‖b1‖ → ‖b1‖ < 2 * ρ + ‖b‖ → ‖b‖ / 2 < ‖b2‖ → ‖b2‖ ≤ ‖b1‖ → ‖cinn ρ b1 - cinn ρ b2‖ ≤ 4 * ρ / ‖b‖ * ‖b1 - b2‖ ∨
      ‖b2‖ ≤ ρ := by
    intro b1 b2 h2 _ h3 h4
    by_cases h5 : ‖b2‖ ≤ ρ
    · exact Or.inr h5
    · left
      have h5 := not_le.1 h5
      rw [cinn, cinn, ite_eq_left (h5.trans_le h4), ite_eq_left h5]
      refine (rad'_sub h0.le (norm_pos_iff.1 (by linarith)) (norm_pos_iff.1 (by linarith))).trans ?_
      gcongr ?_ * _
      rw [div_le_div_iff₀ (by linarith) hp]; nlinarith
  have key2 : ∀ b1 b2 : ℂ, ‖b‖ / 2 < ‖b1‖ → ‖b‖ / 2 < ‖b2‖ → ‖b2‖ ≤ ‖b1‖ → ‖cinn ρ b1 - cinn ρ b2‖ ≤ 4 * ρ / ‖b‖ * ‖b1 - b2‖ := by
    intro b1 b2 h2 h3 h4
    by_cases h5 : ‖b2‖ ≤ ρ
    · have h6 : (2 : ℝ) ≤ 4 * ρ / ‖b‖ := by rw [le_div_iff₀ hp]; linarith
      have hn := norm_nonneg (b1 - b2)
      have e2 : cinn ρ b2 = b2 := ite_eq_right (not_lt.2 h5)
      rw [e2, cinn]
      split_ifs with h7
      · have h1 : b1 ≠ 0 := norm_pos_iff.1 (by linarith)
        have h10 : ‖rad' ρ b1 - b1‖ = ‖b1‖ - ρ := by
          have h11 : rad' ρ b1 - b1 = (((ρ - ‖b1‖) / ‖b1‖ : ℝ) : ℂ) * b1 := by
            have : (‖b1‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 h1).ne'
            rw [rad']; push_cast; field_simp
          have := norm_pos_iff.2 h1
          rw [h11, norm_mul, norm_real, Real.norm_eq_abs, abs_div, abs_of_neg (by linarith), abs_norm, div_mul_cancel₀ _ this.ne']; ring
        have h12 := norm_add_le (rad' ρ b1 - b1) (b1 - b2)
        rw [sub_add_sub_cancel, h10] at h12
        have h13 := norm_sub_norm_le b1 b2
        nlinarith
      · nlinarith
    · have h5 := not_le.1 h5
      rw [cinn, cinn, ite_eq_left (h5.trans_le h4), ite_eq_left h5]
      refine (rad'_sub h0.le (norm_pos_iff.1 (by linarith)) (norm_pos_iff.1 (by linarith))).trans ?_
      gcongr ?_ * _
      rw [div_le_div_iff₀ (by linarith) hp]; nlinarith
  clear key
  refine ⟨{b' | ‖b‖ / 2 < ‖b'‖}, (isOpen_lt continuous_const continuous_norm).mem_nhds (by simp only [mem_ofPred_eq]; linarith),
    LipschitzOnWith.of_dist_le_mul fun b1 h2 b2 h3 => ?_⟩
  rw [dist_eq_norm, dist_eq_norm]; push_cast; rw [Real.coe_toNNReal _ h0.le]
  rcases le_total ‖b2‖ ‖b1‖ with h | h
  · exact key2 b1 b2 h2 h3 h
  · rw [norm_sub_rev, norm_sub_rev b1]; exact key2 b2 b1 h3 h2 h

section
variable {Y : ℂ → ℂ → ℂ} {c : ℂ}

/-- the reciprocal of the inverse of the Böttcher coordinate at `∞` -/
noncomputable def gi (Y : ℂ → ℂ → ℂ) (c ζ : ℂ) : ℂ := if ζ = 0 then 0 else (Y ζ⁻¹ c)⁻¹

lemma one_lt_inv' {ζ : ℂ} (h : ζ ≠ 0) (h1 : ‖ζ‖ < 1) : 1 < ‖ζ⁻¹‖ := by
  rw [norm_inv]; exact (one_lt_inv₀ (norm_pos_iff.2 h)).2 h1

lemma Y_ne (hY : Ext Y) (h0 : Gr c 0 = 0) {w : ℂ} (hw : 1 < ‖w‖) : Y w c ≠ 0 := fun h => by
  have h2 := Real.log_pos hw
  have := hY.gr w c hw (by rw [h0]; exact h2)
  rw [h, h0] at this; linarith

lemma gi_inj (hY : Ext Y) (h0 : Gr c 0 = 0) : InjOn (gi Y c) (ball 0 1) := by
  intro ζ hζ ζ' hζ' h
  rw [mem_ball_zero_iff] at hζ hζ'
  unfold gi at h
  split_ifs at h with h1 h2 h2
  · rw [h1, h2]
  · exact absurd h.symm (inv_ne_zero (Y_ne hY h0 (one_lt_inv' h2 hζ')))
  · exact absurd h (inv_ne_zero (Y_ne hY h0 (one_lt_inv' h1 hζ)))
  · have g1 := one_lt_inv' h1 hζ
    have g2 := one_lt_inv' h2 hζ'
    exact inv_injective (hY.inj _ _ c g1 (by rw [h0]; exact Real.log_pos g1) g2 (by rw [h0]; exact Real.log_pos g2) (inv_injective h))

lemma gi_diff (hY : Ext Y) (h0 : Gr c 0 = 0) : DifferentiableOn ℂ (gi Y c) (ball 0 1) := by
  have h1 : ∀ ζ : ℂ, ζ ≠ 0 → ‖ζ‖ < 1 → DifferentiableAt ℂ (gi Y c) ζ := fun ζ hζ hζ1 => by
    have g1 := one_lt_inv' hζ hζ1
    have h2 : DifferentiableAt ℂ (fun ζ : ℂ => (Y ζ⁻¹ c)⁻¹) ζ :=
      (DifferentiableAt.comp (g := fun w => Y w c) ζ (hY.diffw _ c g1 (by rw [h0]; exact Real.log_pos g1)) (differentiableAt_inv hζ)).inv (Y_ne hY h0 g1)
    refine h2.congr_of_eventuallyEq ?_
    filter_upwards [isOpen_ne.mem_nhds hζ] with ζ' h3
    exact ite_eq_right h3
  have hc : ContinuousAt (gi Y c) 0 := by
    rw [ContinuousAt, show gi Y c 0 = 0 from ite_eq_left rfl]
    have h2 : Tendsto (fun ζ : ℂ => (Y ζ⁻¹ c / ζ⁻¹)⁻¹ * ζ) (𝓝[≠] 0) (𝓝 (1⁻¹ * 0)) :=
      (((hY.norm c).comp tendsto_inv₀_nhdsNE_zero).inv₀ one_ne_zero).mul (tendsto_id.mono_left nhdsWithin_le_nhds)
    rw [mul_zero] at h2
    have h3 : Tendsto (gi Y c) (𝓝[≠] 0) (𝓝 0) := by
      refine h2.congr' ?_
      filter_upwards [self_mem_nhdsWithin] with ζ hζ
      have hζ : ζ ≠ 0 := hζ
      rw [gi, ite_eq_right hζ, inv_div, div_mul_eq_mul_div, inv_mul_cancel₀ hζ, one_div]
    have h4 : ContinuousWithinAt (gi Y c) {0}ᶜ 0 := by rw [ContinuousWithinAt, show gi Y c 0 = 0 from ite_eq_left rfl]; exact h3
    have h5 := h4.insert
    have h6 : insert (0 : ℂ) {0}ᶜ = univ := by ext z; simp [em]
    rw [h6, continuousWithinAt_univ] at h5
    have h7 := h5.tendsto; rwa [show gi Y c 0 = 0 from ite_eq_left rfl] at h7
  refine (Complex.differentiableOn_compl_singleton_and_continuousAt_iff (isOpen_ball.mem_nhds (mem_ball_self one_pos))).1 ⟨fun ζ hζ => ?_, hc⟩
  exact (h1 ζ hζ.2 (mem_ball_zero_iff.1 hζ.1)).differentiableWithinAt

/-- "on `|Ξ| ≥ e` distortion gives `|dz|/|z| ≥ |dΞ|/(C|Ξ|)`" (Section 10.5) -/
lemma ext_log (hY : Ext Y) (h0 : Gr c 0 = 0) {w : ℂ} (hw : Real.exp 1 ≤ ‖w‖) : ‖Y w c‖ ≤ 20 * ‖w‖ * ‖deriv (fun w => Y w c) w‖ := by
  have he := Real.exp_one_gt_d9
  have hw1 : 1 < ‖w‖ := by linarith
  have hw0 : w ≠ 0 := norm_pos_iff.1 (by linarith)
  set ζ := w⁻¹ with hζ
  have hζ0 : ζ ≠ 0 := inv_ne_zero hw0
  have hζn : ‖ζ‖ ≤ 37 / 100 := by
    rw [hζ, norm_inv]
    calc ‖w‖⁻¹ ≤ (2.71 : ℝ)⁻¹ := inv_anti₀ (by norm_num) (by linarith)
      _ ≤ _ := by norm_num
  have hζ1 : ‖ζ‖ < 1 := by linarith
  have hd := gi_diff hY h0
  have hi := gi_inj hY h0
  have h1 := Koebe.growth hd hi hζ1
  have h2 := (Koebe.distortion hd hi hζ1).2
  have hr : 0 < ‖deriv (gi Y c) 0‖ := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn isOpen_ball hd hi (mem_ball_self one_pos))
  set r := ‖deriv (gi Y c) 0‖
  have e0 : gi Y c 0 = 0 := ite_eq_left rfl
  have e1 : gi Y c ζ = (Y w c)⁻¹ := by rw [gi, ite_eq_right hζ0, hζ, inv_inv]
  have hYn := Y_ne hY h0 hw1
  have e2 : deriv (gi Y c) ζ = deriv (fun w => Y w c) w * w ^ 2 / (Y w c) ^ 2 := by
    have h3 : HasDerivAt (fun w => Y w c) (deriv (fun w => Y w c) w) ζ⁻¹ := by
      rw [hζ, inv_inv]; exact (hY.diffw w c hw1 (by rw [h0]; exact Real.log_pos hw1)).hasDerivAt
    have h4 := (h3.comp ζ (hasDerivAt_inv hζ0)).inv (by simp only [Function.comp]; rw [hζ, inv_inv]; exact hYn)
    have h5 : HasDerivAt (gi Y c) (-(deriv (fun w => Y w c) w * -(ζ ^ 2)⁻¹) / (((fun w => Y w c) ∘ Inv.inv) ζ) ^ 2) ζ := by
      refine h4.congr_of_eventuallyEq ?_
      filter_upwards [isOpen_ne.mem_nhds hζ0] with ζ' h3
      exact ite_eq_right h3
    rw [h5.deriv]; simp only [Function.comp]; rw [hζ, inv_inv]; field_simp
  rw [e0, sub_zero, e1, norm_inv] at h1
  rw [e2, norm_div, norm_mul, norm_pow, norm_pow] at h2
  have hy : 0 < ‖Y w c‖ := norm_pos_iff.2 hYn
  have hwp : 0 < ‖w‖ := by linarith
  have h3 : ‖ζ‖ = ‖w‖⁻¹ := by rw [hζ, norm_inv]
  -- numerical bounds
  have h4 : r * ‖ζ‖ / (1 - ‖ζ‖) ^ 2 ≤ r * ‖ζ‖ * 3 := by
    rw [div_le_iff₀ (by nlinarith)]
    have : 1 ≤ 3 * (1 - ‖ζ‖) ^ 2 := by nlinarith
    calc r * ‖ζ‖ = r * ‖ζ‖ * 1 := by ring
      _ ≤ r * ‖ζ‖ * (3 * (1 - ‖ζ‖) ^ 2) := by gcongr
      _ = _ := by ring
  have h5 : r * (3 / 20) ≤ r * (1 - ‖ζ‖) / (1 + ‖ζ‖) ^ 3 := by
    rw [mul_div_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hr.le
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]
    have : (1 + ‖ζ‖) ^ 3 ≤ (137 / 100) ^ 3 := by gcongr; linarith
    nlinarith
  have h6 : r * (3 / 20) * ‖Y w c‖ ^ 2 ≤ ‖deriv (fun w => Y w c) w‖ * ‖w‖ ^ 2 := by
    rw [← le_div_iff₀ (by positivity)]; exact h5.trans h2
  have h7 : ‖w‖ ≤ r * 3 * ‖Y w c‖ := by
    have h8 := h1.trans h4
    rw [h3, inv_le_comm₀ hy (by positivity), mul_assoc, mul_inv, mul_inv, inv_inv] at h8
    have h9 : r⁻¹ * (‖w‖ * 3⁻¹) * (r * 3) ≤ ‖Y w c‖ * (r * 3) := by gcongr
    have h10 : r⁻¹ * (‖w‖ * 3⁻¹) * (r * 3) = ‖w‖ := by field_simp
    linarith
  have h8 : ‖w‖ * ‖Y w c‖ ≤ 20 * (‖deriv (fun w => Y w c) w‖ * ‖w‖ ^ 2) := by
    calc ‖w‖ * ‖Y w c‖ ≤ r * 3 * ‖Y w c‖ * ‖Y w c‖ := by gcongr
      _ = 20 * (r * (3 / 20) * ‖Y w c‖ ^ 2) := by ring
      _ ≤ _ := by gcongr
  refine le_of_mul_le_mul_left ?_ hwp
  calc _ ≤ _ := h8
    _ = _ := by ring
end

section
variable {Y : ℂ → ℂ → ℂ} {c : ℂ}

open Classical in
/-- the retraction to heights at most `1` -/
noncomputable def Ro (Y : ℂ → ℂ → ℂ) (c z : ℂ) : ℂ :=
  if h : ∃ w : ℂ, Real.exp 1 < ‖w‖ ∧ Y w c = z then Y (rad' (Real.exp 1) h.choose) c else z

lemma Ro_chart (hY : Ext Y) (h0 : Gr c 0 = 0) {w : ℂ} (hw : 1 < ‖w‖) : Ro Y c (Y w c) = Y (cinn (Real.exp 1) w) c := by
  have he := Real.exp_one_gt_d9
  unfold Ro cinn
  split_ifs with h h' h'
  · obtain ⟨h1, h2⟩ := h.choose_spec
    have g1 : 1 < ‖h.choose‖ := by linarith
    rw [hY.inj _ _ c g1 (by rw [h0]; exact Real.log_pos g1) hw (by rw [h0]; exact Real.log_pos hw) h2]
  · obtain ⟨h1, h2⟩ := h.choose_spec
    have g1 : 1 < ‖h.choose‖ := by linarith
    rw [hY.inj _ _ c g1 (by rw [h0]; exact Real.log_pos g1) hw (by rw [h0]; exact Real.log_pos hw) h2] at h1
    exact absurd h1 h'
  · exact absurd ⟨w, h', rfl⟩ h
  · rfl

lemma Ro_id (hY : Ext Y) (h0 : Gr c 0 = 0) {z : ℂ} (hz : Gr c z ≤ 1) : Ro Y c z = z := by
  unfold Ro
  rw [dite_eq_right]
  rintro ⟨w, h1, rfl⟩
  have he := Real.exp_one_gt_d9
  have g1 : 1 < ‖w‖ := by linarith
  rw [hY.gr _ _ g1 (by rw [h0]; exact Real.log_pos g1)] at hz
  have := (Real.lt_log_iff_exp_lt (by linarith)).2 h1
  linarith

/-- the value of `Ro` at heights at least `1` -/
lemma Ro_high (hY : Ext Y) (h0 : Gr c 0 = 0) {z : ℂ} (hz : 1 ≤ Gr c z) : ∃ w : ℂ, Real.exp 1 ≤ ‖w‖ ∧ Y w c = z ∧ Ro Y c z = Y (cinn (Real.exp 1) w) c ∧
    Gr c (Ro Y c z) = 1 := by
  have he := Real.exp_one_gt_d9
  obtain ⟨w, hw, rfl⟩ := hY.surj c z (by rw [h0]; linarith)
  rw [hY.gr _ _ hw (by rw [h0]; exact Real.log_pos hw), Real.le_log_iff_exp_le (by linarith)] at hz
  have h2 := norm_cinn (Real.exp_pos 1) hz
  refine ⟨w, hz, rfl, Ro_chart hY h0 hw, ?_⟩
  have h3 : 1 < ‖cinn (Real.exp 1) w‖ := by rw [h2]; linarith
  rw [Ro_chart hY h0 hw, hY.gr _ _ h3 (by rw [h0]; exact Real.log_pos h3), h2, Real.log_exp]

/-- the retraction to heights at most `1` increases lengths at most by a constant factor -/
lemma Ro_local (hY : Ext Y) (h0 : Gr c 0 = 0) {W : Set ℂ} (hW : W.Finite) (hW0 : (0 : ℂ) ∈ W) (hWK : ∀ e ∈ W, Gr c e = 0) {z : ℂ} (hz : z ∉ W) :
    ∃ M : ℝ≥0, (∃ s ∈ 𝓝 z, LipschitzOnWith M (Ro Y c) s) ∧ M * ed W (Ro Y c z) ≤ 4000 * ed W z := by
  have he := Real.exp_one_gt_d9
  have he' := Real.exp_one_lt_d9
  have hed := ed_nonneg W z
  rcases lt_or_ge (Gr c z) 1 with h1 | h1
  · refine ⟨1, ⟨{z | Gr c z < 1}, (isOpen_lt (Gr_continuous c) continuous_const).mem_nhds h1, fun a ha b hb => ?_⟩, ?_⟩
    · rw [Ro_id hY h0 (le_of_lt ha), Ro_id hY h0 (le_of_lt hb), ENNReal.coe_one, one_mul]
    · rw [Ro_id hY h0 h1.le, NNReal.coe_one, one_mul]; linarith
  · obtain ⟨w, hw, rfl, hR, -⟩ := Ro_high hY h0 h1
    have hw1 : 1 < ‖w‖ := by linarith
    have hop : IsOpen {w : ℂ | 1 < ‖w‖} := isOpen_lt continuous_const continuous_norm
    have hd : DifferentiableOn ℂ (fun w => Y w c) {w : ℂ | 1 < ‖w‖} := fun w hw =>
      (hY.diffw w c hw (by rw [h0]; exact Real.log_pos hw)).differentiableWithinAt
    have hi : InjOn (fun w => Y w c) {w : ℂ | 1 < ‖w‖} := fun w hw w' hw' h =>
      hY.inj _ _ c hw (by rw [h0]; exact Real.log_pos hw) hw' (by rw [h0]; exact Real.log_pos hw') h
    have hn := norm_cinn (Real.exp_pos 1) hw
    set w' := cinn (Real.exp 1) w with hw'
    have hw'1 : w' ∈ {w : ℂ | 1 < ‖w‖} := by show 1 < ‖w'‖; rw [hn]; linarith
    have hL := chart_lip hop hd hi (show w ∈ {w : ℂ | 1 < ‖w‖} from hw1) hw'1 (cinn_lip (Real.exp_pos 1) hw) (R := Ro Y c) (by
      filter_upwards [hop.mem_nhds hw1] with b hb
      exact Ro_chart hY h0 hb)
    refine ⟨_, hL, ?_⟩
    have hd1 := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn hop hd hi hw1)
    have hd2 := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn hop hd hi hw'1)
    have hwp : 0 < ‖w‖ := by linarith
    have hYp : 0 < ‖Y w c‖ := norm_pos_iff.2 (Y_ne hY h0 hw1)
    have hlog := ext_log hY h0 hw
    have hWn : W.Nonempty := ⟨0, hW0⟩
    have hz' : 0 < infDist (Y w c) W := (hW.isClosed.notMem_iff_infDist_pos hWn).1 hz
    have h2 : ‖Y w c‖⁻¹ ≤ ed W (Y w c) := by
      refine inv_anti₀ hz' ((infDist_le_dist_of_mem hW0).trans ?_)
      rw [dist_zero_right]
    have hsub : ball w' 1 ⊆ {w : ℂ | 1 < ‖w‖} := fun b hb => by
      have h3 := norm_sub_norm_le w' b
      rw [mem_ball_iff_norm, norm_sub_rev] at hb
      show 1 < ‖b‖
      rw [hn] at h3; linarith
    have h3 : ed W (Y w' c) ≤ 4 / ‖deriv (fun w => Y w c) w'‖ := by
      have h4 : ‖deriv (fun w => Y w c) w'‖ / 4 ≤ infDist (Y w' c) W := by
        rw [le_infDist hWn]
        intro e hew
        by_contra! h5
        have h50 : e ∈ ball ((fun w => Y w c) w') (1 * ‖deriv (fun w => Y w c) w'‖ / 4) := by rw [mem_ball, dist_comm, one_mul]; exact h5
        obtain ⟨b, hb, h6⟩ := Cusp.quarter' one_pos (hd.mono hsub) (hi.mono hsub) h50
        have h7 := hWK e hew
        have h8 : 1 < ‖b‖ := hsub hb
        rw [← h6] at h7
        simp only at h7
        rw [hY.gr _ _ h8 (by rw [h0]; exact Real.log_pos h8)] at h7
        linarith [Real.log_pos h8]
      rw [ed, inv_le_comm₀ (lt_of_lt_of_le (by positivity) h4) (by positivity), inv_div]; exact h4
    rw [hR]
    push_cast
    rw [Real.coe_toNNReal _ (Real.exp_pos 1).le]
    set D := ‖deriv (fun w => Y w c) w‖
    set D' := ‖deriv (fun w => Y w c) w'‖
    calc 2 * D' * (4 * Real.exp 1 / ‖w‖ * (2 * D⁻¹)) * ed W (Y w' c) ≤ 2 * D' * (4 * Real.exp 1 / ‖w‖ * (2 * D⁻¹)) * (4 / D') := by gcongr
      _ = 64 * Real.exp 1 * (‖w‖ * D)⁻¹ := by field_simp; ring
      _ ≤ 64 * Real.exp 1 * (20 * ‖Y w c‖⁻¹) := by
        gcongr
        rw [inv_le_iff_one_le_mul₀ (by positivity)]
        have : ‖Y w c‖⁻¹ * ‖Y w c‖ = 1 := inv_mul_cancel₀ hYp.ne'
        calc (1 : ℝ) = ‖Y w c‖⁻¹ * ‖Y w c‖ := this.symm
          _ ≤ ‖Y w c‖⁻¹ * (20 * ‖w‖ * D) := by gcongr
          _ = _ := by ring
      _ ≤ 4000 * ‖Y w c‖⁻¹ := by
        have := inv_pos.2 hYp
        nlinarith
      _ ≤ _ := by gcongr
end

/-! ## The last step -/

/-- the **admissible** points: height at most `1`, and internal modulus at least `1/2` in the basins of the cycle -/
def Adm (c : ℂ) (n : ℕ) (B : ℕ → ℂ → ℂ) : Set ℂ := {z | Gr c z ≤ 1 ∧ ∀ i < n, ∀ b : ℂ, ‖b‖ < 1 / 2 → B i b ≠ z}

/-- the hyperbolic density is at most twice the `W`-density -/
lemma lam_le_ed {W : Set ℂ} (hW : W.Finite) (hWn : W.Nonempty) {z : ℂ} (hz : z ∉ W) : Cusp.lam Wᶜ z ≤ 2 * ed W z := by
  have hr : 0 < infDist z W := (hW.isClosed.notMem_iff_infDist_pos hWn).1 hz
  set r := infDist z W with hr'
  have hd : ∀ t : ℂ, HasDerivAt (fun t : ℂ => z + r * t) r t := fun t => by
    simpa using ((hasDerivAt_id t).const_mul (r : ℂ)).const_add z
  refine csInf_le (Cusp.lam_bdd _ _) ⟨fun t => z + r * t, fun t _ => (hd t).differentiableAt.differentiableWithinAt, ?_, by simp, ?_, ?_⟩
  · intro t ht h
    have h1 : infDist z W ≤ dist z (z + r * t) := infDist_le_dist_of_mem h
    rw [dist_eq_norm, show z - (z + r * t) = -(r * t) by ring, norm_neg, norm_mul, norm_real, Real.norm_of_nonneg hr.le, ← hr'] at h1
    rw [mem_ball_zero_iff] at ht
    nlinarith
  · rw [(hd 0).deriv]; exact_mod_cast hr.ne'
  · rw [(hd 0).deriv, norm_real, Real.norm_of_nonneg hr.le, ed, ← hr']; rfl

lemma shortA_of_eq {U A : Set ℂ} {ρ : ℂ → ℝ} {x y x' y' : ℂ} {γ : Path x y} {γ' : Path x' y'} {ℓ : ℝ} (h : ∀ t, γ t = γ' t) (hs : ShortA U A ρ γ ℓ) :
    ShortA U A ρ γ' ℓ := by
  obtain rfl : x = x' := by have := h 0; rwa [γ.source, γ'.source] at this
  obtain rfl : y = y' := by have := h 1; rwa [γ.target, γ'.target] at this
  rwa [← Path.ext (funext h)]

/-- **Last retractions** (Section 10.5): "Finally we retract away from internal moduli less than `1/2` and heights greater than `1`". The path of the
pair is fixed by them. -/
theorem finish : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (c : ℂ) (n : ℕ), 0 < n → Gr c 0 = 0 → ∀ B, Coord c n B → ∀ (ϑ d : ℝ) (u : ℂ), 0 ≤ d → ‖u‖ = 1 →
    Lands Y c ϑ (B 0 u) → ∀ ℓ : ℝ, 0 ≤ ℓ → Cls (Sys.marks n B)ᶜ (ed (Sys.marks n B)) (bf Y c ϑ d (B 0) u) ℓ →
      ∃ (x y : ℂ) (β : Path x y), (∀ t, β t = bf Y c ϑ d (B 0) u t) ∧ ShortA (Sys.marks n B)ᶜ (Adm c n B) (Cusp.lam (Sys.marks n B)ᶜ) β (C * ℓ) := by
  refine ⟨2 * (4000 * (512 / (1 / 2) ^ 4)), by norm_num, ?_⟩
  intro Y hY c n hn hG B hB ϑ d u hd hu hl ℓ hℓ hS
  have S : Sys n B := ⟨hn, fun i hi => (hB.chart i hi).diff, fun i hi => (hB.chart i hi).cont, fun i hi => (hB.chart i hi).inj', hB.disj⟩
  set W := Sys.marks n B with hW
  have hWf : W.Finite := by
    refine ((Finset.range n).finite_toSet.image fun i => B i 0).subset ?_
    rintro _ ⟨i, hi, rfl⟩; exact ⟨i, by simpa using hi, rfl⟩
  have hW0 : (0 : ℂ) ∈ W := ⟨0, hn, (hB.zero 0 hn).symm⟩
  have hBK : ∀ i < n, ∀ b : ℂ, ‖b‖ < 1 → B i b ∈ intK c := fun i hi b hb => by
    have : B i b ∈ basin c i := by rw [← hB.img i hi]; exact mem_image_of_mem _ (mem_ball_zero_iff.2 hb)
    exact connectedComponentIn_subset _ _ this
  have hWK : ∀ e ∈ W, Gr c e = 0 := by
    rintro _ ⟨i, hi, rfl⟩; exact interior_subset (hBK i hi 0 (by simp))
  have hhalf : (1 : ℝ) - 1 / 2 = 1 / 2 := by norm_num
  have hloc : ∀ z ∉ W, _ := fun z hz => S.R_local (η := 1 / 2) (by norm_num) le_rfl (E := W) ⟨0, hW0⟩ (by
    rintro _ ⟨i, hi, rfl⟩; exact ⟨i, hi, 0, by norm_num, rfl⟩) hWf hz
  rw [hhalf] at hloc
  set A : Set ℂ := {z | ∀ i < n, ∀ b : ℂ, ‖b‖ < 1 / 2 → B i b ≠ z} with hA
  have hAW : ∀ z ∈ A, z ∉ W := by rintro z hz ⟨i, hi, rfl⟩; exact hz i hi 0 (by norm_num) rfl
  have hRA : ∀ z ∉ W, Sys.R n B (1 / 2) z ∈ A := fun z hz => (hloc z hz).2
  have hRc : ContinuousOn (Sys.R n B (1 / 2)) Wᶜ := continuousOn_of_local fun z hz => by
    obtain ⟨⟨M, h2, -⟩, -⟩ := hloc z hz; exact ⟨M, h2⟩
  have hoc : ContinuousOn (Ro Y c) Wᶜ := continuousOn_of_local fun z hz => by
    obtain ⟨M, h2, -⟩ := Ro_local hY hG hWf hW0 hWK hz; exact ⟨M, h2⟩
  have hoA : ∀ z ∈ A, z ∉ W → Ro Y c z ∈ Adm c n B := fun z hz _ => by
    rcases le_or_gt (Gr c z) 1 with h | h
    · rw [Ro_id hY hG h]; exact ⟨h, hz⟩
    · obtain ⟨w, -, -, -, h2⟩ := Ro_high hY hG h.le
      refine ⟨h2.le, fun i hi b hb h3 => ?_⟩
      have : Gr c (B i b) = 0 := interior_subset (hBK i hi b (by linarith))
      rw [h3, h2] at this; norm_num at this
  have hoW : MapsTo (Ro Y c) Wᶜ Wᶜ := fun z hz h => by
    rcases le_or_gt (Gr c z) 1 with h1 | h1
    · rw [Ro_id hY hG h1] at h; exact hz h
    · obtain ⟨w, -, -, -, h2⟩ := Ro_high hY hG h1.le
      have := hWK _ h; rw [h2] at this; norm_num at this
  obtain ⟨β, hβ, γ, g1, g2, g3⟩ := hS
  have r1 := retract (W := W) (E := W) (A := univ) (A' := A) (R := Sys.R n B (1 / 2)) (K := 512 / (1 / 2) ^ 4) (ρ := ed W) (ρ' := ed W) (by positivity)
    (ed_nonneg W) (fun z hz => (hloc z hz).1) (fun z hz => hAW _ (hRA z hz)) (fun z _ hz => hRA z hz) hRc (γ := β) (fun t => g2.left t)
    ⟨γ, g1, g2, fun _ => mem_univ _, g3⟩
  -- the path is fixed
  have hu' : u ∈ closedBall (0 : ℂ) 1 := mem_closedBall_zero_iff.2 hu.le
  have hfr : B 0 u ∉ intK c := fun h => by
    have := mem_ball_of_intK (hB.chart 0 hn) (hB.img 0 hn) hu' h
    rw [mem_ball_zero_iff, hu] at this; exact lt_irrefl _ this
  have hray : ∀ t : ℝ, rfun Y c ϑ d (B 0 u) t ∉ intK c := fun t h => by
    unfold rfun at h
    split_ifs at h with h1
    · exact hfr h
    · have h2 : Gr c (ray Y c ϑ (d + (1 / t - 1))) = 0 := interior_subset h
      have h3 := Real.log_pos (one_lt_wd ϑ (d + (1 / t - 1)))
      rw [ray, hY.gr _ _ (one_lt_wd _ _) (by rw [hG]; exact h3)] at h2
      linarith
  have hcl : ∀ b ∈ closedBall (0 : ℂ) 1, Gr c (B 0 b) = 0 := fun b hb => by
    have h1 : closure (B 0 '' ball 0 1) ⊆ {z | Gr c z = 0} := closure_minimal
      (by rintro _ ⟨b, hb, rfl⟩; exact interior_subset (hBK 0 hn b (mem_ball_zero_iff.1 hb))) (isClosed_eq (Gr_continuous c) continuous_const)
    refine h1 ?_
    have : ContinuousOn (B 0) (closure (ball 0 1)) := by rw [closure_ball (0 : ℂ) one_ne_zero]; exact (hB.chart 0 hn).cont
    refine this.image_closure ?_
    rw [closure_ball (0 : ℂ) one_ne_zero]; exact mem_image_of_mem _ hb
  have hfixA : ∀ t : I, Sys.R n B (1 / 2) (bf Y c ϑ d (B 0) u t) = bf Y c ϑ d (B 0) u t := fun t => by
    by_cases ht : (t : ℝ) ≤ 1 / 2
    · have e : bf Y c ϑ d (B 0) u t = B 0 (rd (1 / 2) u (2 * t)) := ite_eq_left ht
      obtain ⟨h1, h2⟩ := rd_norm (q := 1 / 2) (by norm_num) (by norm_num) hu (t := 2 * t) ⟨by linarith [t.2.1], by linarith⟩
      rw [e]
      rcases h2.eq_or_lt with h3 | h3
      · refine Sys.R_out fun i hi b hb h4 => ?_
        have h5 := mem_ball_of_intK (hB.chart 0 hn) (hB.img 0 hn) (mem_closedBall_zero_iff.2 h2) (h4 ▸ hBK i hi b (by linarith))
        rw [mem_ball_zero_iff, h3] at h5; exact lt_irrefl _ h5
      · rw [S.R_chart (by norm_num) hn h3, cout, ite_eq_right (not_lt.2 h1)]
    · have e : bf Y c ϑ d (B 0) u t = rfun Y c ϑ d (B 0 u) (2 * t - 1) := ite_eq_right ht
      rw [e]
      exact Sys.R_out fun i hi b hb h4 => hray _ (h4 ▸ hBK i hi b (by linarith))
  have hfixo : ∀ t : I, Ro Y c (bf Y c ϑ d (B 0) u t) = bf Y c ϑ d (B 0) u t := fun t => by
    refine Ro_id hY hG ?_
    by_cases ht : (t : ℝ) ≤ 1 / 2
    · have e : bf Y c ϑ d (B 0) u t = B 0 (rd (1 / 2) u (2 * t)) := ite_eq_left ht
      rw [e, hcl _ (rd_mem (by norm_num) (by norm_num) hu ⟨2 * t, by linarith [t.2.1], by linarith⟩)]; exact zero_le_one
    · have e : bf Y c ϑ d (B 0) u t = rfun Y c ϑ d (B 0 u) (2 * t - 1) := ite_eq_right ht
      rw [e, rfun]
      split_ifs with h1
      · rw [hcl u hu']; exact zero_le_one
      · have h3 := Real.log_pos (one_lt_wd ϑ (d + (1 / (2 * (t : ℝ) - 1) - 1)))
        rw [ray, hY.gr _ _ (one_lt_wd _ _) (by rw [hG]; exact h3), log_wd]
        refine Real.rpow_le_one_of_one_le_of_nonpos one_le_two ?_
        have h4 : 0 < 2 * (t : ℝ) - 1 := not_le.1 h1
        have : 1 ≤ 1 / (2 * (t : ℝ) - 1) := by rw [le_div_iff₀ h4]; linarith [t.2.2]
        linarith
  have r1' : ShortA Wᶜ A (ed W) β (512 / (1 / 2) ^ 4 * ℓ) := shortA_of_eq (fun t => by
    change Sys.R n B (1 / 2) (β t) = β t; rw [hβ, hfixA]) r1
  have r2 := retract (W := W) (E := W) (A := A) (A' := Adm c n B) (R := Ro Y c) (K := 4000) (ρ := ed W) (ρ' := ed W) (by norm_num) (ed_nonneg W)
    (fun z hz => Ro_local hY hG hWf hW0 hWK hz) hoW hoA hoc (γ := β) (fun t => g2.left t) r1'
  obtain ⟨γ', k1, k2, k3, k4⟩ := shortA_of_eq (γ' := β) (fun t => by change Ro Y c (β t) = β t; rw [hβ, hfixo]) r2
  refine ⟨_, _, β, hβ, γ', k1, k2, k3, ?_⟩
  refine (len_mono (C := 2) (by norm_num) fun t _ => lam_le_ed hWf ⟨0, hW0⟩ (extend_mem (U := Wᶜ) k2.right t)).trans ?_
  refine (mul_le_mul_right k4 _).trans ?_
  rw [← ENNReal.ofReal_mul (by norm_num)]
  exact ENNReal.ofReal_le_ofReal (le_of_eq (by ring))

end MLC.Centers
end
