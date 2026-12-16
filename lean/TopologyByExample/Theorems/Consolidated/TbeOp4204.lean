/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp4204`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4204/Space.lean
section _Consolidated_001

/-!
# A disc with a spiral: the space

We work in `E = ℂ × ℝ` with its sup metric. Put `ρ t = 1 - e^{-t}`, `σ t = e^{-t} (1 - e^{-t})` and
`γ t = (ρ t · e^{it}, σ t)` for `t ≥ 0`. The space `X` is the union of the unit disc
`D = {(z, 0) : ‖z‖ ≤ 1}` and the spiral `S = γ [0, ∞)`. The spiral starts at the centre `γ 0 = 0` of
the disc, lies above the plane of the disc for `t > 0`, and winds onto the boundary circle of `D`.

This is a variant of the continuum of M. Doležal, P. Ludvík, P. Pošta, P. Pyrih, M. Rmoutil and
B. Vejnar, *Arcwise connected continuum with a free arc and with the fixed set property for
monotone onto maps*, Questions Answers Gen. Topology 30 (2012) 135–137: there the spiral lies on
the unit cylinder over the boundary circle and its end point is identified with the centre of the
disc; here the spiral starts at the centre, so no quotient is needed. All properties used are
verified directly for this variant.

This file records the elementary facts about `ρ`, `σ`, `γ`, and shows that `X` is closed and
bounded, hence compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-- The ambient space `ℂ × ℝ`. -/
abbrev E : Type := ℂ × ℝ

/-- The point `e^{it}` of the unit circle. -/
def cis (t : ℝ) : ℂ := Complex.exp ((t : ℂ) * Complex.I)

/-- The radius `ρ t = 1 - e^{-t}` of the spiral at parameter `t`. -/
def rho (t : ℝ) : ℝ := 1 - Real.exp (-t)

/-- The height `σ t = e^{-t} (1 - e^{-t})` of the spiral at parameter `t`. -/
def sig (t : ℝ) : ℝ := Real.exp (-t) * (1 - Real.exp (-t))

/-- The spiral `γ t = (ρ t · e^{it}, σ t)`. -/
def gam (t : ℝ) : E := ((rho t : ℂ) * cis t, sig t)

/-- The closed unit disc in the plane `ℂ × {0}`. -/
def D : Set E := {p | ‖p.1‖ ≤ 1 ∧ p.2 = 0}

/-- The spiral `γ [0, ∞)`. -/
def S : Set E := gam '' Ici 0

/-- The underlying set `D ∪ S` of the space. -/
def XS : Set E := D ∪ S

/-- The disc with a spiral. -/
abbrev X : Type := XS

/-- The inverse `T r = -log (1 - r)` of `ρ`. -/
def T (r : ℝ) : ℝ := -Real.log (1 - r)

/-! ### The circle map -/

theorem norm_cis (t : ℝ) : ‖cis t‖ = 1 := Complex.norm_exp_ofReal_mul_I t

theorem cis_add (a b : ℝ) : cis (a + b) = cis a * cis b := by
  simp only [cis, Complex.ofReal_add, add_mul, Complex.exp_add]

theorem cis_zero : cis 0 = 1 := by simp [cis]

theorem continuous_cis : Continuous cis := by unfold cis; fun_prop

/-- The chord is at most the arc: `‖e^{ia} - e^{ib}‖ ≤ |a - b|`. -/
theorem norm_cis_sub_cis_le (a b : ℝ) : ‖cis a - cis b‖ ≤ |a - b| := by
  have h : cis a - cis b = cis b * (Complex.exp (Complex.I * ((a - b : ℝ) : ℂ)) - 1) := by
    rw [mul_sub, mul_one, mul_comm Complex.I, ← cis, ← cis_add]; ring_nf
  rw [h, norm_mul, norm_cis, one_mul]
  exact Real.norm_exp_I_mul_ofReal_sub_one_le

/-- `e^{is} = 1` with `0 ≤ s < 2π` forces `s = 0`. -/
theorem eq_zero_of_cis_eq_one {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 2 * Real.pi) (h : cis s = 1) :
    s = 0 := by
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 h
  have hn' : s = n * (2 * Real.pi) := by
    have := congrArg Complex.im hn
    simpa using this
  have hpi := Real.pi_pos
  have hn0 : (0 : ℝ) ≤ n := by
    by_contra hc; push Not at hc; nlinarith
  have hn1 : (n : ℝ) < 1 := by
    by_contra hc; push Not at hc; nlinarith
  have : n = 0 := by
    have a : (0 : ℤ) ≤ n := by exact_mod_cast hn0
    have b : n < 1 := by exact_mod_cast hn1
    omega
  simp [hn', this]

/-! ### The radius and height functions -/

theorem rho_lt_one (t : ℝ) : rho t < 1 := by unfold rho; linarith [Real.exp_pos (-t)]

theorem rho_nonneg {t : ℝ} (ht : 0 ≤ t) : 0 ≤ rho t := by
  unfold rho; linarith [Real.exp_le_one_iff.2 (neg_nonpos.2 ht)]

theorem rho_pos {t : ℝ} (ht : 0 < t) : 0 < rho t := by
  unfold rho; linarith [Real.exp_lt_one_iff.2 (neg_neg_iff_pos.2 ht)]

theorem rho_zero : rho 0 = 0 := by simp [rho]

theorem rho_strictMono : StrictMono rho := by
  intro a b hab
  unfold rho
  linarith [Real.exp_lt_exp.2 (neg_lt_neg hab)]

theorem continuous_rho : Continuous rho := by unfold rho; fun_prop

theorem continuous_sig : Continuous sig := by unfold sig; fun_prop

theorem continuous_gam : Continuous gam := by
  unfold gam
  exact ((Complex.continuous_ofReal.comp continuous_rho).mul continuous_cis).prodMk continuous_sig

theorem sig_pos {t : ℝ} (ht : 0 < t) : 0 < sig t := by
  unfold sig
  exact mul_pos (Real.exp_pos _) (by linarith [Real.exp_lt_one_iff.2 (neg_neg_iff_pos.2 ht)])

theorem sig_nonneg {t : ℝ} (ht : 0 ≤ t) : 0 ≤ sig t := by
  unfold sig
  exact mul_nonneg (Real.exp_pos _).le (by linarith [Real.exp_le_one_iff.2 (neg_nonpos.2 ht)])

theorem sig_le_one (t : ℝ) : sig t ≤ 1 := by
  unfold sig
  nlinarith [Real.exp_pos (-t), sq_nonneg (Real.exp (-t) - 1 / 2)]

theorem sig_zero : sig 0 = 0 := by simp [sig]

theorem gam_zero : gam 0 = 0 := by simp [gam, rho_zero, sig_zero]

theorem gam_fst (t : ℝ) : (gam t).1 = (rho t : ℂ) * cis t := rfl

theorem gam_snd (t : ℝ) : (gam t).2 = sig t := rfl

theorem norm_gam_fst {t : ℝ} (ht : 0 ≤ t) : ‖(gam t).1‖ = rho t := by
  rw [gam_fst, norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (rho_nonneg ht)]

theorem T_rho (t : ℝ) : T (rho t) = t := by
  simp [T, rho, Real.log_exp]

theorem one_sub_rho (t : ℝ) : 1 - rho t = Real.exp (-t) := by simp [rho]

theorem gam_injOn : InjOn gam (Ici 0) := by
  intro a ha b hb h
  have := congrArg (fun p : E ↦ ‖p.1‖) h
  simp only [norm_gam_fst (mem_Ici.1 ha), norm_gam_fst (mem_Ici.1 hb)] at this
  exact rho_strictMono.injective this

theorem gam_mem_D_iff {t : ℝ} (ht : 0 ≤ t) : gam t ∈ D ↔ t = 0 := by
  constructor
  · intro h
    by_contra hne
    exact (sig_pos (lt_of_le_of_ne ht (Ne.symm hne))).ne' h.2
  · rintro rfl
    simp [gam_zero, D]

/-! ### Lipschitz bounds -/

theorem abs_exp_neg_sub_le {t u : ℝ} (ht : 0 ≤ t) (hu : 0 ≤ u) :
    |Real.exp (-t) - Real.exp (-u)| ≤ |t - u| := by
  wlog htu : t ≤ u generalizing t u
  · rw [abs_sub_comm, abs_sub_comm t]; exact this hu ht (le_of_not_ge htu)
  have h1 : Real.exp (-u) ≤ Real.exp (-t) := Real.exp_le_exp.2 (by linarith)
  have h2 : Real.exp (-u) = Real.exp (-t) * Real.exp (-(u - t)) := by
    rw [← Real.exp_add]; ring_nf
  have h3 : 1 - (u - t) ≤ Real.exp (-(u - t)) := by
    have := Real.add_one_le_exp (-(u - t)); linarith
  have h4 : Real.exp (-t) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  rw [abs_of_nonneg (by linarith), abs_of_nonpos (by linarith)]
  have h5 : 0 ≤ u - t := by linarith
  nlinarith [Real.exp_pos (-t)]

theorem abs_rho_sub_le {t u : ℝ} (ht : 0 ≤ t) (hu : 0 ≤ u) : |rho t - rho u| ≤ |t - u| := by
  have : rho t - rho u = -(Real.exp (-t) - Real.exp (-u)) := by unfold rho; ring
  rw [this, abs_neg]; exact abs_exp_neg_sub_le ht hu

theorem abs_sig_sub_le {t u : ℝ} (ht : 0 ≤ t) (hu : 0 ≤ u) : |sig t - sig u| ≤ |t - u| := by
  set a := Real.exp (-t)
  set b := Real.exp (-u)
  have ha : 0 < a := Real.exp_pos _
  have hb : 0 < b := Real.exp_pos _
  have ha1 : a ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  have hb1 : b ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  have : sig t - sig u = (a - b) * (1 - a - b) := by simp only [sig, a, b]; ring
  rw [this, abs_mul]
  have h1 : |1 - a - b| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  calc |a - b| * |1 - a - b| ≤ |a - b| * 1 := by gcongr
    _ = |a - b| := mul_one _
    _ ≤ |t - u| := abs_exp_neg_sub_le ht hu

/-- The spiral is `2`-Lipschitz on `[0, ∞)`. -/
theorem dist_gam_le {t u : ℝ} (ht : 0 ≤ t) (hu : 0 ≤ u) : dist (gam t) (gam u) ≤ 2 * |t - u| := by
  rw [Prod.dist_eq]
  refine max_le ?_ ?_
  · rw [dist_eq_norm, gam_fst, gam_fst]
    have : (rho t : ℂ) * cis t - (rho u : ℂ) * cis u =
        ((rho t - rho u : ℝ) : ℂ) * cis t + (rho u : ℂ) * (cis t - cis u) := by
      push_cast; ring
    rw [this]
    calc ‖((rho t - rho u : ℝ) : ℂ) * cis t + (rho u : ℂ) * (cis t - cis u)‖
        ≤ ‖((rho t - rho u : ℝ) : ℂ) * cis t‖ + ‖(rho u : ℂ) * (cis t - cis u)‖ := norm_add_le _ _
      _ = |rho t - rho u| + rho u * ‖cis t - cis u‖ := by
          rw [norm_mul, norm_mul, norm_cis, mul_one, Complex.norm_real, Complex.norm_real,
            Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (rho_nonneg hu)]
      _ ≤ |t - u| + 1 * |t - u| := by
          have h1 := abs_rho_sub_le ht hu
          have h2 := norm_cis_sub_cis_le t u
          have h3 := (rho_lt_one u).le
          have h4 := rho_nonneg hu
          have h5 := norm_nonneg (cis t - cis u)
          nlinarith
      _ = 2 * |t - u| := by ring
  · rw [gam_snd, gam_snd, Real.dist_eq]
    linarith [abs_sig_sub_le ht hu, abs_nonneg (t - u)]

/-! ### Closedness and compactness -/

theorem norm_le_one_of_mem {p : E} (hp : p ∈ XS) : ‖p.1‖ ≤ 1 ∧ |p.2| ≤ 1 := by
  rcases hp with ⟨h1, h2⟩ | ⟨t, ht, rfl⟩
  · exact ⟨h1, by simp [h2]⟩
  · refine ⟨by rw [norm_gam_fst ht]; exact (rho_lt_one t).le, ?_⟩
    rw [gam_snd, abs_of_nonneg (sig_nonneg ht)]; exact sig_le_one t

theorem isClosed_D : IsClosed D :=
  (isClosed_le (continuous_norm.comp continuous_fst) continuous_const).inter
    (isClosed_eq continuous_snd continuous_const)

/-- The tail of the spiral beyond `N` lies near the boundary circle. -/
theorem tail_subset (N : ℝ) :
    S ⊆ gam '' Icc 0 N ∪ {p : E | 1 - Real.exp (-N) ≤ ‖p.1‖ ∧ |p.2| ≤ Real.exp (-N)} := by
  rintro _ ⟨t, ht, rfl⟩
  rcases le_total t N with h | h
  · exact Or.inl ⟨t, ⟨ht, h⟩, rfl⟩
  · right
    have ht' : (0 : ℝ) ≤ t := ht
    have he : Real.exp (-t) ≤ Real.exp (-N) := Real.exp_le_exp.2 (by linarith)
    refine ⟨?_, ?_⟩
    · rw [norm_gam_fst ht']; unfold rho; linarith
    · rw [gam_snd, abs_of_nonneg (sig_nonneg ht')]
      unfold sig
      have : 0 ≤ Real.exp (-t) := (Real.exp_pos _).le
      nlinarith [Real.exp_pos (-t), Real.exp_le_one_iff.2 (neg_nonpos.2 ht')]

theorem closure_S_subset : closure S ⊆ XS := by
  intro p hp
  by_cases hpS : p ∈ S
  · exact Or.inr hpS
  left
  have hb : ‖p.1‖ ≤ 1 := by
    have hc : IsClosed {q : E | ‖q.1‖ ≤ 1} :=
      isClosed_le (continuous_norm.comp continuous_fst) continuous_const
    refine closure_minimal (fun q hq ↦ ?_) hc hp
    exact (norm_le_one_of_mem (Or.inr hq)).1
  have key : ∀ n : ℕ, 1 - Real.exp (-(n : ℝ)) ≤ ‖p.1‖ ∧ |p.2| ≤ Real.exp (-(n : ℝ)) := by
    intro n
    have hcl : IsClosed (gam '' Icc 0 (n : ℝ) ∪
        {p : E | 1 - Real.exp (-(n : ℝ)) ≤ ‖p.1‖ ∧ |p.2| ≤ Real.exp (-(n : ℝ))}) := by
      refine ((isCompact_Icc.image continuous_gam).isClosed).union ?_
      exact (isClosed_le continuous_const (continuous_norm.comp continuous_fst)).inter
        (isClosed_le (continuous_abs.comp continuous_snd) continuous_const)
    rcases closure_minimal (tail_subset n) hcl hp with h | h
    · exact (hpS (image_mono Icc_subset_Ici_self h)).elim
    · exact h
  have hlim : Tendsto (fun n : ℕ ↦ Real.exp (-(n : ℝ))) atTop (𝓝 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp tendsto_natCast_atTop_atTop
  have h1 : 1 - ‖p.1‖ ≤ 0 := ge_of_tendsto' hlim (fun n ↦ by linarith [(key n).1])
  have h2 : |p.2| ≤ 0 := ge_of_tendsto' hlim (fun n ↦ (key n).2)
  exact ⟨hb, abs_nonpos_iff.1 h2⟩

theorem isClosed_XS : IsClosed XS := by
  refine isClosed_of_closure_subset ?_
  rw [XS, closure_union, isClosed_D.closure_eq]
  exact union_subset subset_union_left closure_S_subset

theorem isCompact_XS : IsCompact XS := by
  refine Metric.isCompact_of_isClosed_isBounded isClosed_XS ?_
  refine (Metric.isBounded_closedBall (x := (0 : E)) (r := 1)).subset ?_
  intro p hp
  have h := norm_le_one_of_mem hp
  rw [mem_closedBall, dist_zero_right, Prod.norm_def]
  exact max_le h.1 (by rw [Real.norm_eq_abs]; exact h.2)

instance : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_XS

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_001
