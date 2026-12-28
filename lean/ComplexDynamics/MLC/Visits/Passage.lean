/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.GreenBounds

@[expose] public section

/-! # Visits, Passage

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

/-! ## The hypotheses of the passage estimates -/

/-- The phase after `i` in the direction of `h`: `i' ≡ i + h (mod n)`, `0 ≤ i' < n`. -/
def nx {C Λ : ℝ} (Z : Sat C Λ) (i : ℕ) : ℕ := (i + Z.h) % Z.n

/-- The data of Section 16.5 for the component `Z` in the phase `i`. For `i = 0` it is the phase of the critical
point; the other phases give Proposition 16.5 for all phases. -/
noncomputable def comp {C Λ : ℝ} (p : Σ Z : Sat C Λ, Fin Z.n) : Passage.Comp where
  k := p.1.k
  F := fun v => (f (p.1.ψ (exp v)))^[p.1.n]
  z0 := fun v => (f (p.1.ψ (exp v)))^[p.2] 0
  zh := fun v => (f (p.1.ψ (exp v)))^[nx p.1 p.2] 0
  w0 := fun s => p.1.w (p.2 : ℕ) (br s)
  wh := fun s => p.1.w ((p.2 : ℕ) + p.1.h) (br s)
  w2h := fun s => p.1.w ((p.2 : ℕ) + p.1.h + p.1.h) (br s)

section
variable {C Λ : ℝ}

lemma nx_lt (Z : Sat C Λ) (i : ℕ) : nx Z i < Z.n := Nat.mod_lt _ Z.n_pos

lemma nx_dvd (Z : Sat C Λ) (i : ℕ) : (Z.n : ℤ) ∣ (i + Z.h : ℤ) - (nx Z i : ℕ) := by
  unfold nx; push_cast; exact Int.dvd_self_sub_emod

lemma nx_ne (Z : Sat C Λ) {i : ℕ} : nx Z i ≠ i := fun h => by
  have h1 := nx_dvd Z i
  rw [h, add_sub_cancel_left] at h1
  exact Cyc.not_dvd_h Z.toCyc h1

lemma iter_visit (Z : Sat C Λ) (j i : ℕ) (v : ℂ) :
    ((f (Z.ψ (exp v)))^[Z.n])^[j] ((f (Z.ψ (exp v)))^[i] 0) = uu Z j i v := by
  rw [← Function.iterate_mul, ← Function.iterate_add_apply, uu, mul_comm]

lemma comp_u (p : Σ Z : Sat C Λ, Fin Z.n) (j : ℕ) (v : ℂ) : (comp p).u j v = uu p.1 j p.2 v := iter_visit _ _ _ _
lemma comp_uh (p : Σ Z : Sat C Λ, Fin Z.n) (j : ℕ) (v : ℂ) : (comp p).uh j v = uu p.1 j (nx p.1 p.2) v :=
  iter_visit _ _ _ _
lemma comp_e (p : Σ Z : Sat C Λ, Fin Z.n) (j : ℕ) (v : ℂ) :
    (comp p).e j v = uu p.1 j (nx p.1 p.2) v - uu p.1 j p.2 v := by rw [Passage.Comp.e, comp_u, comp_uh]
lemma comp_d0 (p : Σ Z : Sat C Λ, Fin Z.n) (s : ℂ) : (comp p).d0 s = p.1.δ (p.2 : ℕ) (br s) := rfl
lemma comp_dh (p : Σ Z : Sat C Λ, Fin Z.n) (s : ℂ) : (comp p).dh s = p.1.δ ((p.2 : ℕ) + p.1.h) (br s) := rfl

lemma comp_V0 (p : Σ Z : Sat C Λ, Fin Z.n) {s : ℂ} (hs : ‖exp s‖ < rad Λ) (x : ℂ) :
    (comp p).V0 s x = p.1.V (p.2 : ℕ) (br s) x := by
  have h1 := (hs.trans_le (min_le_left _ _)).trans one_lt_two_pi
  have hδ := Cyc.δ_ne (Z := p.1.toCyc) (br_lt hs) (p.2 : ℕ)
  have he := exp_ne_zero (br s)
  rw [Passage.Comp.V0, comp_d0, ← exp_br h1, Cyc.V, Cyc.ret_n, c_br _ hs]
  simp only [comp]
  field_simp; ring

/-- the directed coordinate of a visit -/
lemma vis_uu (Z : Sat C Λ) {s : ℂ} (hs : ‖exp s‖ < rad Λ) (j i : ℕ) :
    vis Z.toCyc j i (br s) = (uu Z j i (exp s) - Z.w (i : ℕ) (br s)) / Z.δ (i : ℕ) (br s) := by
  rw [vis, c_br Z hs]; rfl

/-- cutoffs in terms of `v` -/
lemma eventually_v {p : Cyc C Λ × ℂ × ℤ → Prop} (h : ∀ᶠ x in lim C Λ, p x) :
    ∃ k₀ : ℕ, ∃ η : ℝ, 0 < η ∧ η < rad Λ ∧ ∀ (Z : Cyc C Λ), k₀ ≤ Z.k → ∀ s : ℂ, ‖exp s‖ ≤ η → ∀ i : ℤ, p (Z, br s, i) := by
  obtain ⟨N, r, h⟩ := Cyc.eventually_lim.1 h
  have hr := rad_pos (Λ := Λ)
  refine ⟨N, min (rad Λ / 2) (Real.exp r / 4), by positivity, (min_le_left _ _).trans_lt (by linarith),
    fun Z hk s hs i => h Z _ i hk ?_⟩
  have h1 : ‖exp s‖ ≤ 1 := hs.trans ((min_le_left _ _).trans (by
    have : rad Λ ≤ 1 := min_le_left _ _
    linarith))
  have h2 := hs.trans (min_le_right _ _)
  rw [norm_exp] at h2
  refine (br_re h1).trans_lt ?_
  rw [← Real.exp_lt_exp, Real.exp_add, Real.exp_log two_pos]; linarith [Real.exp_pos r]

/-- **The hypotheses of Sections 16.5 and 16.6 hold** for the family of all satellite components and all phases, with
absolute constants (they depend on `C` and `Λ` only). -/
theorem passageHyp (hC : 0 < C) (hS : Schottky) :
    Passage.PassageHyp (comp : (Σ Z : Sat C Λ, Fin Z.n) → Passage.Comp) (rad Λ) where
  r_pos := rad_pos
  analytic := fun p => iter_an p.1 _
  analytic_z0 := fun p v hv => iter_an_comp p.1 _ (by simpa using hv) analyticAt_const
  analytic_zh := fun p v hv => iter_an_comp p.1 _ (by simpa using hv) analyticAt_const
  fixed := fun p s hs => by
    have := Cyc.iter_w (Z := p.1.toCyc) (br_lt hs) (p.2 : ℕ) p.1.n
    rw [p.1.per, c_br _ hs] at this
    exact this
  mult := fun p s hs => by
    have := (p.1.mult (p.2 : ℕ) _ (br_lt hs)).deriv
    rw [one_add_exp_br ((hs.trans_le (min_le_left _ _)).trans one_lt_two_pi), c_br _ hs] at this
    exact this
  d0_ne := fun p s hs => Cyc.δ_ne (Z := p.1.toCyc) (br_lt hs) _
  lemma_16_4 := fun ε hε hε' => by
    obtain ⟨k₀, J₀, Cε, h⟩ := lemma_16_4 (C := C) (Λ := Λ) hC hS (half_pos hε) (by linarith)
    obtain ⟨J₁, hJ₁⟩ := exists_nat_gt (4 * π / ε)
    refine ⟨k₀, max J₀ (J₁ + 1), fun p hk J hJ v hv => ?_⟩
    have hJ1 : (J₁ : ℝ) < J := by exact_mod_cast (le_max_right _ _).trans hJ
    have h1 := hJ₁.trans hJ1
    rw [div_lt_iff₀ hε] at h1
    have hJ0 : (0 : ℝ) < J := (Nat.cast_nonneg _).trans_lt hJ1
    rw [norm_mul, Complex.norm_natCast] at hv
    have h2 : ‖v‖ ≤ ε / 2 := by
      by_contra! h; nlinarith
    have h3 := (h p.1 hk (J + 1) (((le_max_left _ _).trans hJ).trans (Nat.le_succ J)) v (by
      rw [norm_mul, Complex.norm_natCast]; push_cast; linarith)).1
    rw [comp_e, sub_ne_zero]
    intro h4
    have hi := p.2.2
    have h5 := h3 (show J * p.1.n + nx p.1 p.2 ∈ Iic ((J + 1) * p.1.n) by
      rw [mem_Iic, add_mul, one_mul]; exact Nat.add_le_add_left (nx_lt _ _).le _)
      (show J * p.1.n + p.2 ∈ Iic ((J + 1) * p.1.n) by
        rw [mem_Iic, add_mul, one_mul]; exact Nat.add_le_add_left hi.le _) h4
    exact nx_ne p.1 (Nat.add_left_cancel h5)
  prop_15_5b := fun δ hδ => by
    obtain ⟨k₀, η, hη, -, h⟩ := eventually_v ((Metric.tendsto_nhds.1 (Cyc.ratio_tendsto (C := C) (Λ := Λ) hC hS)) δ hδ)
    refine ⟨k₀, η, hη, fun p hk s hs => ?_⟩
    have := h p.1.toCyc hk s hs (p.2 : ℕ)
    rw [dist_eq_norm] at this
    exact this.le
  prop_15_6a := fun A δ hδ => by
    obtain ⟨k₀, η, hη, hη', h⟩ := eventually_v (Cyc.prop_15_6_a (C := C) (Λ := Λ) hC hS (A := max A 1) (le_max_right _ _) hδ)
    refine ⟨k₀, η, hη, fun p hk s hs x hx => ?_⟩
    rw [comp_V0 p (hs.trans_lt hη')]
    exact (h p.1.toCyc hk s hs (p.2 : ℕ) x (hx.trans (le_max_left _ _))).1
  prop_16_3 := fun K hK hKc r' hr' hr1 δ hδ => by
    obtain ⟨k₀, J₀, h⟩ := prop_16_3 (C := C) (Λ := Λ) hC hS hK hKc hr' hr1 hδ
    obtain ⟨J₁, hJ₁, h1⟩ := small_v (rad_pos (Λ := Λ))
    refine ⟨k₀, max J₀ J₁, fun p hk J hJ s hs j hj hjJ => ?_⟩
    have hJ1 : 1 ≤ J := hJ₁.trans ((le_max_right _ _).trans hJ)
    have hsr : ‖exp s‖ < rad Λ := h1 J ((le_max_right _ _).trans hJ) _ (by
      have h2 := Passage.norm_exp_lt (hKc hs)
      have hJ0 : (0 : ℝ) < J := by exact_mod_cast hJ1
      rw [exp_add, ← ofReal_exp, Real.exp_log hJ0, mul_comm, ofReal_natCast] at h2
      exact h2.le)
    have h2 := h p.1 hk J ((le_max_left _ _).trans hJ) s hs j hj hjJ
    refine ⟨?_, ?_⟩
    · have h3 := h2 p.2 p.2.2.le
      rw [vis_uu _ hsr] at h3
      rw [comp_u]; exact h3
    · have h3 := h2 (nx p.1 p.2) (nx_lt _ _).le
      rw [vis_uu _ hsr] at h3
      have hd := nx_dvd p.1 p.2
      rw [comp_uh, comp_dh, Cyc.δ_congr hd]
      change ‖(_ - p.1.w ((p.2 : ℕ) + p.1.h) (br s)) / _ - _‖ ≤ δ
      rw [Cyc.w_congr hd]; exact h3

/-- The same for the phase of the critical point only: the family of all `Sat C Λ`. -/
theorem passageHyp_zero (hC : 0 < C) (hS : Schottky) :
    Passage.PassageHyp (fun Z : Sat C Λ => comp ⟨Z, 0, Z.n_pos⟩) (rad Λ) := by
  have H := passageHyp (C := C) (Λ := Λ) hC hS
  exact ⟨H.r_pos, fun _ => H.analytic _, fun _ => H.analytic_z0 _, fun _ => H.analytic_zh _, fun _ => H.fixed _,
    fun _ => H.mult _, fun _ => H.d0_ne _, fun ε h h' => (H.lemma_16_4 ε h h').imp fun _ h => h.imp fun _ h _ => h _,
    fun δ h => (H.prop_15_5b δ h).imp fun _ h => h.imp fun _ h => ⟨h.1, fun _ => h.2 _⟩,
    fun A δ h => (H.prop_15_6a A δ h).imp fun _ h => h.imp fun _ h => ⟨h.1, fun _ => h.2 _⟩,
    fun K h1 h2 r h3 h4 δ h5 => (H.prop_16_3 K h1 h2 r h3 h4 δ h5).imp fun _ h => h.imp fun _ h _ => h _⟩

end

end MLC.Visits
