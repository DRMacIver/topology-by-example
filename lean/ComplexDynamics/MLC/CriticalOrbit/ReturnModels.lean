/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.ReturnEstimate

@[expose] public section

/-! # CriticalOrbit, Return Models

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal
open MLC.Cusp (Uniformization Moduli orb spacing)

/-! ### The statement -/

section
variable {c : ℂ} {p : ℕ} [NeZero p] (B : Quad.Cycle c p)

/-- The representative of `i : ZMod p` in `1, …, p`. -/
def idx (i : ZMod p) : ℕ := if i = 0 then p else i.val

lemma idx_spec (i : ZMod p) : 1 ≤ idx i ∧ idx i ≤ p ∧ ((idx i : ℕ) : ZMod p) = i := by
  unfold idx
  split_ifs with h
  · exact ⟨Nat.one_le_iff_ne_zero.2 (NeZero.ne p), le_rfl, by simp [h]⟩
  · refine ⟨Nat.pos_of_ne_zero fun h' => h ((ZMod.val_eq_zero i).1 h'), (ZMod.val_lt i).le, ?_⟩
    rw [ZMod.natCast_val, ZMod.cast_id', id]

lemma seqc_idx (i : ZMod p) : seqc B 0 (idx i) = B.b i := by rw [seqc, zero_add, (idx_spec i).2.2]

omit [NeZero p] in
lemma idx_eq {j : ℕ} (h1 : 1 ≤ j) (hj : j ≤ p) : idx (j : ZMod p) = j := by
  unfold idx
  split_ifs with h
  · rw [ZMod.natCast_eq_zero_iff] at h
    exact le_antisymm (Nat.le_of_dvd (by omega) h) hj
  · rw [ZMod.val_natCast, Nat.mod_eq_of_lt]
    refine lt_of_le_of_ne hj fun h' => h ?_
    rw [h']; simp

lemma unit_eq (h0 : ‖B.b 0‖ = B.rad) (i : ZMod p) : B.unit i = ell c p (seqc B 0) (idx i) := by
  have h1 : seqc B 0 0 = B.b 0 := by simp [seqc]
  have h2 : seqc B 0 1 = B.b 1 := by simp [seqc]
  rw [Quad.Cycle.unit, ell, h1, h2, h0]
  unfold idx
  by_cases h : i = 0
  · simp [h]
  · simp only [h, ite_false, (ZMod.val_lt i).ne]; rfl

/-- Proposition 2.6(a), (b) for the cycles of `MLC.NoTwins`. -/
lemma big_of (hU : Uniformization) {T : ℝ} (hT : 1 ≤ T) : ∃ L₀ : ℝ, ∀ (c : ℂ) (p : ℕ) [NeZero p] (B : Quad.Cycle c p), 2 ≤ p →
    ‖B.b 0‖ = B.rad → ‖B.mult‖ ≤ 2 → 1 / 2 ≤ ‖B.mult‖ → L₀ ≤ B.ratio → Big T c p (seqc B 0) := by
  obtain ⟨L₀, -, H⟩ := Cusp.prop_2_6_quant hU hT
  refine ⟨L₀, fun c p _ B hp h0 h1 h2 h3 => ?_⟩
  have hr : 0 < B.rad := B.rad_pos fun h => by rw [h, norm_zero] at h2; norm_num at h2
  have h00 : ‖seqc B 0 0‖ = B.rad := by simp [seqc, h0]
  obtain ⟨g1, -, g2⟩ := H c p (seqc B 0) B.rad' (seqc_cycle B 0) hp (moduli_seqc B hp h0 hr) (by rw [mult_seqc]; exact h1)
    (by rw [h00]; exact h3)
  refine ⟨seqc_cycle B 0, hp, by rw [h00]; exact hr, by rw [mult_seqc]; exact h1, by rw [mult_seqc]; exact h2, by linarith, g1, fun l hl x hx => ⟨?_, ?_⟩⟩
  · have := (g2 l hl).1 hx; rwa [mem_ball, dist_eq_norm] at this
  · by_contra hlt
    push Not at hlt
    exact Set.disjoint_left.1 (g2 l hl).2 (mem_image_of_mem _ hx) (mem_ball_zero_iff.2 hlt)

end

/-- **Proposition 5.2** (`d = 2`), in the form that is a hypothesis in `MLC.NoTwins`. No
extraction is needed: the statement holds for the whole sequence. -/
theorem prop52 (hU : Uniformization) : Quad.Prop52 := by
  intro c p _ B ξ hp h0 hξ hξ1 hμ hL
  have hμn := hμ.norm
  rw [hξ] at hμn
  have hBig : ∀ T ≥ (1 : ℝ), ∀ᶠ n in atTop, Big T (c n) (p n) (seqc (B n) 0) := fun T hT => by
    obtain ⟨L₀, H⟩ := big_of hU hT
    filter_upwards [hμn.eventually_le_const (by norm_num : (1 : ℝ) < 2), hμn.eventually_const_le (by norm_num : (1 / 2 : ℝ) < 1),
      hL.eventually_ge_atTop L₀] with n h1 h2 h3 using H _ _ (B n) (hp n) (h0 n) h1 h2 h3
  have hrad : ∀ n, ‖seqc (B n) 0 0‖ = (B n).rad := fun n => by simp [seqc, h0 n]
  -- the model of the return
  have hret : ∀ S > (0 : ℝ), ∀ η > (0 : ℝ), ∀ᶠ n in atTop, ∀ i : ZMod (p n), ∃ κ : ℂ,
      (‖κ‖ = ‖(B n).mult‖ / 2 ∨ ‖κ‖ = ‖(B n).mult‖ ^ 2 / 4) ∧ ∀ w : ℂ, ‖w‖ ≤ S →
        ‖(B n).ret i w - ((B n).mult * w + κ * w ^ 2)‖ ≤ η := fun S hS η hη => by
    obtain ⟨A, T₀, hA, hT₀, H⟩ := Big.return_model hS
    filter_upwards [hBig (max T₀ (A / η)) (le_max_of_le_left hT₀)] with n hn i
    obtain ⟨h1, h2, -⟩ := idx_spec i
    obtain ⟨κ, h3, h4⟩ := H _ _ _ _ (le_max_left _ _) hn (idx i) h1 h2
    rw [mult_seqc] at h3 h4
    rw [seqc_idx, ← unit_eq (B n) (h0 n)] at h4
    refine ⟨κ, h3, fun w hw => (h4 w hw).trans ?_⟩
    rw [div_le_iff₀ (lt_max_of_lt_left (by linarith)), ← div_le_iff₀' hη]
    exact le_max_right _ _
  refine ⟨id, strictMono_id, fun T hT => ?_, fun ε hε => ?_, ⟨fun T => ?_, fun i ψ hψ g hg => ?_⟩, 1 / 2048, by norm_num, ?_⟩
  · filter_upwards [hBig (4 * T) (by linarith)] with n hn
    intro i j hij
    change ZMod (p n) at i j
    obtain ⟨h1, h2, h3⟩ := idx_spec i
    obtain ⟨h4, h5, h6⟩ := idx_spec j
    have h7 := hn.disjoint hT le_rfl h1 h2 h4 h5 (fun h => hij (by rw [← h3, ← h6, h]))
    rw [seqc_idx, seqc_idx, ← unit_eq (B n) (h0 n), ← unit_eq (B n) (h0 n)] at h7
    exact h7
  · have hT : (0 : ℝ) < 3 + 20 / ε := by positivity
    have hT1 : 1 ≤ 3 + 20 / ε := by have : 0 < 20 / ε := by positivity
                                    linarith
    filter_upwards [hBig (3 + 20 / ε) hT1, (hμn.sub_const 1).norm.eventually_lt_const (show ‖(1 : ℝ) - 1‖ < ε by simpa using hε)]
      with n hn hμ'
    have hT3 : 2 < 3 + 20 / ε := by have : 0 < 20 / ε := by positivity
                                    linarith
    have hTε : 10 / (3 + 20 / ε) < ε / 2 := by
      rw [div_lt_iff₀ hT]
      have : ε / 2 * (3 + 20 / ε) = 3 / 2 * ε + 10 := by field_simp; ring
      linarith
    constructor
    · intro i hi1 hi
      have h1 := hn.crit_near hT3 hi1 hi.le
      have h2 := hn.ell_pos hi1 hi.le
      have h3 : (B n).unit (i : ZMod (p n)) = ‖Dg (c n) (seqc (B n) 0) i‖ := by
        rw [unit_eq (B n) (h0 n), idx_eq hi1 hi.le, Big.ell_lt (p := p n) hi.ne]
      rw [Big.ell_lt (p := p n) hi.ne] at h2
      have h4 : seqc (B n) 0 i = (B n).b i := by simp [seqc]
      rw [h4] at h1
      change |‖zz (c n) i - (B n).b i‖ / (B n).unit i - 1| < ε
      rw [h3, div_sub_one h2.ne', abs_div, abs_of_pos h2, div_lt_iff₀ h2]
      refine h1.trans_lt ?_
      gcongr; linarith
    · have h1 := hn.crit_near hT3 hn.cyc.pos le_rfl
      have h4 : seqc (B n) 0 (p n) = (B n).b 0 := by simp [seqc]
      have hr := hn.r_pos
      rw [hn.norm_Dg_p, h4, mult_seqc, hrad] at h1
      rw [hrad] at hr
      change |‖zz (c n) (p n) - (B n).b 0‖ / (B n).rad - 1 / 2| < ε
      have h5 := hn.mu_le
      rw [mult_seqc] at h5
      have h6 : |‖zz (c n) (p n) - (B n).b 0‖ / (B n).rad - ‖(B n).mult‖ / 2| ≤ 10 / (3 + 20 / ε) := by
        have h7 : ‖zz (c n) (p n) - (B n).b 0‖ / (B n).rad - ‖(B n).mult‖ / 2 =
            (‖zz (c n) (p n) - (B n).b 0‖ - ‖(B n).mult‖ / 2 * (B n).rad) / (B n).rad := by field_simp
        rw [h7, abs_div, abs_of_pos hr, div_le_iff₀ hr]
        refine h1.trans ?_
        have : 10 / (3 + 20 / ε) * (‖(B n).mult‖ / 2 * (B n).rad) ≤ 10 / (3 + 20 / ε) * (1 * (B n).rad) := by gcongr; linarith
        linarith
      have h8 : |‖(B n).mult‖ - 1| < ε := hμ'
      have h9 := abs_sub_le (‖zz (c n) (p n) - (B n).b 0‖ / (B n).rad) (‖(B n).mult‖ / 2) (1 / 2)
      have h10 : |‖(B n).mult‖ / 2 - 1 / 2| = |‖(B n).mult‖ - 1| / 2 := by
        rw [← sub_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
      linarith
  · set S := max T 1
    have hS : 0 < S := lt_max_of_lt_right one_pos
    refine ⟨1 + (2 * S + S ^ 2), ?_⟩
    filter_upwards [hret S hS 1 one_pos, hμn.eventually_le_const (by norm_num : (1 : ℝ) < 2)] with n hn h2 i w hw
    obtain ⟨κ, h3, h4⟩ := hn i
    have hw' : ‖w‖ ≤ S := (mem_ball_zero_iff.1 hw).le.trans (le_max_left _ _)
    have h5 := h4 w hw'
    have hκ : ‖κ‖ ≤ 1 := by rcases h3 with h | h <;> rw [h] <;> nlinarith [norm_nonneg (B n).mult]
    have h6 := norm_add_le ((B n).ret i w - ((B n).mult * w + κ * w ^ 2)) ((B n).mult * w + κ * w ^ 2)
    rw [sub_add_cancel] at h6
    have h7 := norm_add_le ((B n).mult * w) (κ * w ^ 2)
    rw [norm_mul, norm_mul, norm_pow] at h7
    have h8 : ‖(B n).mult‖ * ‖w‖ ≤ 2 * S := by gcongr
    have h9 : ‖κ‖ * ‖w‖ ^ 2 ≤ 1 * S ^ 2 := by gcongr
    exact h6.trans (by linarith)
  · have hψt := hψ.tendsto_atTop
    -- the coefficient of the limit is determined by its value at the point `S`
    have key : ∀ S > (0 : ℝ), ∃ κ : ℂ, (‖κ‖ = 1 / 2 ∨ ‖κ‖ = 1 / 4) ∧ ∀ w : ℂ, ‖w‖ ≤ S → g w = ξ * w + κ * w ^ 2 := by
      intro S hS
      have h2 : Tendsto (fun n => (B (ψ n)).ret (i (ψ n)) S) atTop (𝓝 (g S)) := (tendstoLocallyUniformlyOn_univ.2 hg).tendsto_at (mem_univ _)
      have hμψ := hμ.comp hψt
      have hS' : ((S : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hS.ne'
      set κ : ℂ := (g S - ξ * S) / (S : ℂ) ^ 2 with hκ
      -- any admissible coefficient is close to `κ`
      have h3 : ∀ η > (0 : ℝ), ∀ᶠ n in atTop, ∃ κ' : ℂ, (‖κ'‖ = ‖(B (ψ n)).mult‖ / 2 ∨ ‖κ'‖ = ‖(B (ψ n)).mult‖ ^ 2 / 4) ∧
          ‖κ' - κ‖ ≤ η ∧ ∀ w : ℂ, ‖w‖ ≤ S → ‖(B (ψ n)).ret (i (ψ n)) w - ((B (ψ n)).mult * w + κ' * w ^ 2)‖ ≤ η := by
        intro η hη
        have hη' : 0 < min η (η * S ^ 2 / 2) := by positivity
        have h4 : Tendsto (fun n => ‖((B (ψ n)).ret (i (ψ n)) S - (B (ψ n)).mult * S) - (g S - ξ * S)‖) atTop (𝓝 0) := by
          have := ((h2.sub (hμψ.mul_const (S : ℂ))).sub_const (g S - ξ * S)).norm
          simpa using this
        filter_upwards [hψt.eventually (hret S hS _ hη'), h4.eventually_lt_const (show 0 < η * S ^ 2 / 2 by positivity)] with n h5 h6
        obtain ⟨κ', h7, h8⟩ := h5 (i (ψ n))
        refine ⟨κ', h7, ?_, fun w hw => (h8 w hw).trans (min_le_left _ _)⟩
        have h9 := (h8 S (by rw [Complex.norm_real, Real.norm_of_nonneg hS.le])).trans (min_le_right _ _)
        have h10 : (κ' - κ) * (S : ℂ) ^ 2 = ((B (ψ n)).ret (i (ψ n)) S - (B (ψ n)).mult * S - (g S - ξ * S)) -
            ((B (ψ n)).ret (i (ψ n)) S - ((B (ψ n)).mult * S + κ' * (S : ℂ) ^ 2)) := by rw [hκ]; field_simp; ring
        have h11 := congrArg norm h10
        rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hS.le] at h11
        have h12 := h11.le.trans (norm_sub_le _ _)
        refine le_of_mul_le_mul_right (h12.trans ?_) (by positivity : 0 < S ^ 2)
        linarith
      refine ⟨κ, ?_, fun w hw => ?_⟩
      · by_contra hcon
        push Not at hcon
        have d1 := abs_pos.2 (sub_ne_zero.2 hcon.1)
        have d2 := abs_pos.2 (sub_ne_zero.2 hcon.2)
        set d := min |‖κ‖ - 1 / 2| |‖κ‖ - 1 / 4| with hd
        have hd0 : 0 < d := lt_min d1 d2
        have hdl : d ≤ |‖κ‖ - 1 / 2| := min_le_left _ _
        have hdr : d ≤ |‖κ‖ - 1 / 4| := min_le_right _ _
        have hμψn := hμn.comp hψt
        have a1 : Tendsto (fun n => |‖(B (ψ n)).mult‖ / 2 - 1 / 2|) atTop (𝓝 0) := by
          have := ((hμψn.div_const 2).sub_const (1 / 2)).abs; simpa using this
        have a2 : Tendsto (fun n => |‖(B (ψ n)).mult‖ ^ 2 / 4 - 1 / 4|) atTop (𝓝 0) := by
          have := (((hμψn.pow 2).div_const 4).sub_const (1 / 4)).abs; simpa using this
        obtain ⟨n, ⟨κ', h4, h5, -⟩, h6, h7⟩ := ((h3 (d / 4) (by positivity)).and
          ((a1.eventually_lt_const (show 0 < d / 4 by positivity)).and (a2.eventually_lt_const (show 0 < d / 4 by positivity)))).exists
        have h8 := (abs_norm_sub_norm_le κ' κ).trans h5
        rcases h4 with h | h
        · rw [h] at h8
          have h9 := abs_sub_le ‖κ‖ (‖(B (ψ n)).mult‖ / 2) (1 / 2)
          rw [abs_sub_comm ‖κ‖ (‖(B (ψ n)).mult‖ / 2)] at h9
          linarith
        · rw [h] at h8
          have h9 := abs_sub_le ‖κ‖ (‖(B (ψ n)).mult‖ ^ 2 / 4) (1 / 4)
          rw [abs_sub_comm ‖κ‖ (‖(B (ψ n)).mult‖ ^ 2 / 4)] at h9
          linarith
      · have h4 : Tendsto (fun n => (B (ψ n)).ret (i (ψ n)) w - ((B (ψ n)).mult * w + κ * w ^ 2)) atTop
            (𝓝 (g w - (ξ * w + κ * w ^ 2))) := ((tendstoLocallyUniformlyOn_univ.2 hg).tendsto_at (mem_univ w)).sub ((hμψ.mul_const w).add_const _)
        have h5 : Tendsto (fun n => (B (ψ n)).ret (i (ψ n)) w - ((B (ψ n)).mult * w + κ * w ^ 2)) atTop (𝓝 0) := by
          rw [tendsto_zero_iff_norm_tendsto_zero, Metric.tendsto_atTop]
          intro η hη
          obtain ⟨N, hN⟩ := eventually_atTop.1 (h3 (η / (2 * (1 + S ^ 2))) (by positivity))
          refine ⟨N, fun n hn => ?_⟩
          obtain ⟨κ', -, h6, h7⟩ := hN n hn
          rw [Real.dist_eq, sub_zero, abs_norm]
          have h8 := h7 w hw
          have h9 : (B (ψ n)).ret (i (ψ n)) w - ((B (ψ n)).mult * w + κ * w ^ 2) =
              ((B (ψ n)).ret (i (ψ n)) w - ((B (ψ n)).mult * w + κ' * w ^ 2)) + (κ' - κ) * w ^ 2 := by ring
          have h10 : ‖(κ' - κ) * w ^ 2‖ ≤ η / (2 * (1 + S ^ 2)) * S ^ 2 := by rw [norm_mul, norm_pow]; gcongr
          rw [h9]
          refine (norm_add_le _ _).trans_lt ((add_le_add h8 h10).trans_lt ?_)
          have : η / (2 * (1 + S ^ 2)) + η / (2 * (1 + S ^ 2)) * S ^ 2 = η / 2 := by field_simp
          linarith
        exact sub_eq_zero.1 (tendsto_nhds_unique h4 h5)
    obtain ⟨κ, hκ, h1⟩ := key 1 one_pos
    have hκ0 : κ ≠ 0 := norm_pos_iff.1 (by rcases hκ with h | h <;> rw [h] <;> norm_num)
    have h2 : ∀ w, g w = ξ * w + κ * w ^ 2 := fun w => by
      obtain ⟨κ', -, h3⟩ := key (1 + ‖w‖) (by positivity)
      have h4 := h1 1 (by simp)
      have h5 := h3 1 (by simp)
      have h6 : κ' = κ := by rw [h4] at h5; linear_combination -h5
      rw [← h6]; exact h3 w (by linarith)
    refine ⟨Polynomial.C κ * Polynomial.X ^ 2 + Polynomial.C ξ * Polynomial.X, ?_, fun z => ?_, ?_, ?_⟩
    · have := Polynomial.natDegree_quadratic (a := κ) (b := ξ) (c := 0) hκ0
      simpa using this
    · rw [h2]; simp; ring
    · rw [h2]; simp
    · rw [show g = fun w => ξ * w + κ * w ^ 2 from funext h2]
      have h3 : HasDerivAt (fun w : ℂ => ξ * w + κ * w ^ 2) (ξ * 1 + κ * (2 * 0)) 0 := by
        have a1 := (hasDerivAt_id' (0 : ℂ)).const_mul ξ
        have a2 : HasDerivAt (fun w : ℂ => w ^ 2) (2 * 0) 0 := by simpa using hasDerivAt_pow 2 (0 : ℂ)
        exact a1.add (a2.const_mul κ)
      rw [h3.deriv]; simp
  · filter_upwards [hBig 20 (by norm_num)] with n hn
    intro i k hk
    change ZMod (p n) at i
    change k ≤ p n at hk
    obtain ⟨h1, h2, h3⟩ := idx_spec i
    obtain ⟨j, hj1, hj, hjk, G, g1, g2, g3, g4, g5⟩ := hn.branch le_rfl h1 h2 hk
    have h4 : i - (k : ZMod (p n)) = j := by
      rw [← h3]
      rcases hjk with h | h
      · rw [← h]; push_cast; ring
      · have : ((idx i + p n : ℕ) : ZMod (p n)) = idx i := by simp
        rw [← this, ← h]; push_cast; ring
    have h5 : seqc (B n) 0 j = (B n).b (i - k) := by rw [h4]; simp [seqc]
    have h6 : (B n).unit (i - k) = ell (c n) (p n) (seqc (B n) 0) j := by rw [h4, unit_eq (B n) (h0 n), idx_eq hj1 hj]
    rw [seqc_idx, ← unit_eq (B n) (h0 n)] at g1 g2 g4 g5
    rw [seqc_idx, h5] at g3
    rw [h5, ← h6] at g5
    exact ⟨G, g1, g2, g3, g4, g5⟩

/-- Formula (2.6) in the form that is a hypothesis in `MLC.NoTwins`, from `Cusp.prop_2_6`. -/
theorem prop26 (hU : Uniformization) : Quad.Prop26 := by
  intro c p _ B hp hr h0 hμ hL
  have h00 : ∀ n, seqc (B n) 0 0 = (B n).b 0 := fun n => by simp [seqc]
  have h1 := (Cusp.prop_2_6 hU (c := c) (n := p) (b := fun n => seqc (B n) 0) (r' := fun n => (B n).rad')
    (fun n => seqc_cycle (B n) 0) hp (fun n => moduli_seqc (B n) (hp n) (h0 n) (hr n))
    (fun n => by rw [mult_seqc]; exact hμ n) (hL.congr fun n => by rw [h00, h0]; rfl)).2
  rw [Metric.tendstoLocallyUniformly_iff]
  intro ε hε x
  refine ⟨ball 0 (‖x‖ + 1), isOpen_ball.mem_nhds (mem_ball_zero_iff.2 (by linarith)), ?_⟩
  filter_upwards [h1 (‖x‖ + 1) (by positivity) (ε / 2) (half_pos hε)] with n hn z hz
  have h2 := hn z (mem_ball_zero_iff.1 hz).le
  rw [mult_seqc, h00] at h2
  rw [dist_zero_left]
  exact h2.trans_lt (half_lt_self hε)

/-- **Theorem 1.1 (no twins)** of [Jas26d] for `d = 2`, with the hypotheses of `Quad.no_twins` discharged: only the ACCEPTED
textbook inputs remain. -/
theorem no_twins_of_textbook (hU : Uniformization) (hS : Near.Schottky) (δ : ℝ) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ¬ ∃ (c : ℂ) (p : ℕ) (_ : NeZero p) (B W : Quad.Cycle c p), range B.b ≠ range W.b ∧
      (∃ ξ : ℂ, ‖ξ‖ = 1 ∧ δ ≤ ‖ξ - 1‖ ∧ ‖B.mult - ξ‖ < η) ∧ ∃ ξ : ℂ, ‖ξ‖ = 1 ∧ δ ≤ ‖ξ - 1‖ ∧ ‖W.mult - ξ‖ < η :=
  Quad.no_twins (prop26 hU) (cor42 hU hS) (prop44 hU hS) (prop51 hU) δ hδ

end MLC.Crit

end
