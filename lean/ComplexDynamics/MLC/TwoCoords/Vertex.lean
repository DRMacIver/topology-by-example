/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Flow

@[expose] public section

/-! # TwoCoords, Vertex

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC.Two
open MLC.Passage

/-! ## The vertex -/

namespace Loc
variable {R : Root} {c : Comp} {C : ℝ} {j₀ : ℕ} (L : Loc R c C j₀)
include L

/-- `F_*'(α) = 1` at the vertex. -/
lemma deriv_vertex {α : ℂ} (hu : Tendsto (fun j => c.u j 0) atTop (𝓝 α)) : HasDerivAt R.F 1 α := by
  have hd : Differentiable ℂ R.F := F_diff
  have h1 : Continuous (deriv R.F) := (hd.contDiff (n := 1)).continuous_deriv le_rfl
  have t1 := (h1.tendsto α).comp hu
  have t2 : Tendsto (fun j : ℕ => deriv R.F (c.u j 0)) atTop (𝓝 1) := by
    have t3 : Tendsto (fun j : ℕ => C0 / (j : ℝ)) atTop (𝓝 0) := tendsto_const_div_atTop_nhds_zero_nat C0
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ t3
    filter_upwards [eventually_ge_atTop j₀] with j hj
    have hE := L.est hj
    have he := hE.he
    have h2 : HasDerivAt (c.D j 0) (deriv R.F (c.u j 0) - 1) 0 := by
      have a1 : HasDerivAt (c.F 0) (deriv R.F (c.u j 0)) (c.ch j 0 0) := by
        rw [L.F_eq, Est.ch_zero]; exact (hd _).hasDerivAt
      have a2 := c.ch_deriv j 0 0
      have a3 := ((HasDerivAt.comp (h₂ := c.F 0) (h := c.ch j 0) 0 a1 a2).sub a2).div_const (c.e j 0)
      refine a3.congr_deriv ?_
      field_simp
    have h3 := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (c := 0) (f := c.D j 0) (C := C0 / j) one_pos
      (D_diff hE.diff).diffContOnCl fun x hx => hE.hD x (by simpa using (mem_sphere_zero_iff_norm.1 hx).le)
    rwa [h2.deriv, div_one] at h3
  have := tendsto_nhds_unique t1 t2
  rw [← this]; exact (hd α).hasDerivAt

/-- The vertex does not lie in `D₀`. -/
lemma vertex_not_mem {α : ℂ} (hu : Tendsto (fun j => c.u j 0) atTop (𝓝 α)) (hα : R.F α = α)
    (hl : TendstoLocallyUniformlyOn (fun j => R.F^[j]) (fun _ => α) atTop (R.D 0)) : α ∉ R.D 0 := by
  intro h
  have h1 := (hl.deriv (Eventually.of_forall fun j => ((F_diff (R := R)).iterate j).differentiableOn) L.open_D).tendsto_at h
  have h2 : ∀ j : ℕ, deriv (R.F^[j]) α = 1 := fun j => by
    have := HasDerivAt.iterate α (L.deriv_vertex hu) hα j
    rw [one_pow] at this; exact this.deriv
  have h3 : deriv (fun _ : ℂ => α) α = 0 := deriv_const _ _
  have h4 : Tendsto (fun j : ℕ => deriv (R.F^[j]) α) atTop (𝓝 0) := by
    have := h1; simp only [Function.comp_def, h3] at this; exact this
  simp only [h2] at h4
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds h4)

/-- The facts on the vertex that Section 21 uses. -/
theorem vertex_18 : ∃ α, R.F α = α ∧ deriv R.F α = 1 ∧ ∃ c' > (0 : ℝ),
    (∃ l₀ : ℕ, ∀ l ≥ l₀, InjOn c.psi (ball (l : ℂ) (c' * l)) ∧ ∀ y ∈ ball (l : ℂ) (c' * l), deriv c.psi y ≠ 0) ∧
    ∀ ε > (0 : ℝ), ∃ l₀ : ℕ, ∀ l ≥ l₀, ∀ y ∈ ball (l : ℂ) (c' * l), ‖c.psi y - α‖ < ε := by
  obtain ⟨α, h1, h2, h3, h4⟩ := L.vertex
  have e : ∀ l : ℕ, 1 / 2000 * (l : ℝ) = l / 2000 := fun l => by ring
  refine ⟨α, h2, (L.deriv_vertex h3).deriv, 1 / 2000, by norm_num, ?_, fun ε hε => ?_⟩
  · obtain ⟨l₁, -, hb⟩ := exists_big C j₀ 0
    refine ⟨l₁, fun l hl => ?_⟩
    rw [e]
    obtain ⟨a1, a2⟩ := L.prop_18_4c (hb.mono hl)
    obtain ⟨n1, n2, -⟩ := L.big_num (hb.mono hl)
    refine ⟨a1, fun y hy => ?_⟩
    have := norm_pos_iff.2 (L.he n1)
    rw [← norm_pos_iff]
    exact lt_of_lt_of_le (by positivity) (a2 y hy).1
  · obtain ⟨l₀, h⟩ := L.prop_18_4d h3 h4 hε
    exact ⟨l₀, fun l hl => by rw [e]; exact h l hl⟩

end Loc

/-- The closure of the critical orbit meets the grand orbit of `D₀` only in the points `u_i`, `i ≥ 1`. -/
theorem post_18 {R : Root} {c : Comp} {C : ℝ} {j₀ : ℕ} (L : Loc R c C j₀) (hB : Basins R) (hn : 0 < R.n) :
    ∀ w ∈ closure {z | ∃ m ≥ 1, z = (f R.c)^[m] 0}, ∀ l : ℕ, R.F^[l] w ∈ R.D 0 → ∃ i ≥ 1, w = R.F^[i] 0 := by
  obtain ⟨hzi, hdis, hFD, α, hα⟩ := lemma_18_1a hB hn
  have hzD : ∀ m, R.z m ∈ R.D m := fun m => mem_connectedComponentIn (hzi m)
  have hmaps : ∀ m < R.n, MapsTo R.F (R.D m) (R.D m) := fun m hm x hx => (hFD m hm) ▸ mem_image_of_mem _ hx
  -- the class of `s + 1`
  have hcl : ∀ s < R.n, R.z (s + 1) ∈ R.D ((s + 1) % R.n) := fun s hs => by
    rcases Nat.lt_or_ge (s + 1) R.n with h | h
    · rw [Nat.mod_eq_of_lt h]; exact hzD _
    · have e : s + 1 = R.n := by omega
      rw [e, Nat.mod_self]
      have := hmaps 0 hn (hzD 0)
      have h2 := R.F_z 1 0
      rw [Function.iterate_one, one_mul, add_zero] at h2
      rwa [h2] at this
  set T : ℕ → Set ℂ := fun s => insert (α ((s + 1) % R.n)) (range fun j => R.F^[j] (R.z (s + 1))) with hT
  have hTc : IsClosed (⋃ s ∈ Finset.range R.n, T s) := by
    refine isClosed_biUnion_finset fun s hs => ?_
    have hs := Finset.mem_range.1 hs
    have := (hα _ (Nat.mod_lt (s + 1) hn)).1.tendsto_at (hcl s hs)
    exact this.isCompact_insert_range.isClosed
  have hsub : closure {z | ∃ m ≥ 1, z = (f R.c)^[m] 0} ⊆ ⋃ s ∈ Finset.range R.n, T s := by
    refine closure_minimal ?_ hTc
    rintro _ ⟨m, hm, rfl⟩
    refine mem_biUnion (Finset.mem_coe.2 (Finset.mem_range.2 (Nat.mod_lt (m - 1) hn))) (Or.inr ⟨(m - 1) / R.n, ?_⟩)
    dsimp only
    rw [R.F_z, Root.z]; congr 2
    have := Nat.div_add_mod (m - 1) R.n
    rw [mul_comm] at this; omega
  intro w hw l hl
  obtain ⟨s, hs, hws⟩ := mem_iUnion₂.1 (hsub hw)
  have hs := Finset.mem_range.1 hs
  obtain ⟨α₀, a1, a2, a3, -⟩ := L.vertex
  rcases hws with rfl | ⟨j, rfl⟩
  · exfalso
    set x := α ((s + 1) % R.n)
    have hfix : R.F x = x := (hα _ (Nat.mod_lt (s + 1) hn)).2.1
    have hit : ∀ j : ℕ, R.F^[j] x = x := fun j => Function.iterate_fixed hfix j
    rw [hit] at hl
    have h1 := a1.tendsto_at hl
    simp only [hit] at h1
    have h2 : x = α₀ := tendsto_nhds_unique tendsto_const_nhds h1
    rw [h2] at hl
    exact L.vertex_not_mem a3 a2 a1 hl
  · dsimp only at hl ⊢
    have h1 := (hmaps _ (Nat.mod_lt (s + 1) hn)).iterate l ((hmaps _ (Nat.mod_lt (s + 1) hn)).iterate j (hcl s hs))
    have h2 : (s + 1) % R.n = 0 := by
      by_contra h
      exact disjoint_left.1 (hdis 0 hn _ (Nat.mod_lt (s + 1) hn) (Ne.symm h)) hl h1
    have h3 : s + 1 = R.n := by
      rcases Nat.lt_or_ge (s + 1) R.n with h | h
      · rw [Nat.mod_eq_of_lt h] at h2; omega
      · omega
    refine ⟨j + 1, by omega, ?_⟩
    have h4 : R.F^[j + 1] 0 = R.z ((j + 1) * R.n + 0) := by rw [← R.F_z]; rfl
    rw [h4, R.F_z, h3]; congr 1; ring

/-! ## The results in the form of Section 21 -/

/-- PROVED (`TwoRiemann.riemann`): the Riemann mapping theorem (textbook; Mathlib has only a part of it at present). -/
def RiemannMapping : Prop :=
  ∀ V : Set ℂ, IsOpen V → IsSimplyConnected V → V ≠ univ → ∃ φ, Conf φ V

lemma Conf.isSimplyConnected {φ : ℂ → ℂ} {V : Set ℂ} (h : Conf φ V) : IsSimplyConnected V := by
  have h1 : IsSimplyConnected Hp := by
    have : ContractibleSpace Hp := convex_Hp.contractibleSpace ⟨I, I_mem⟩
    exact (inferInstance : SimplyConnectedSpace Hp)
  have h2 : Hp ≃ₜ V :=
    { toFun := fun z => ⟨φ z, h.mem z.2⟩
      invFun := fun z => ⟨Conf.inv φ z, h.inv_mem z.2⟩
      left_inv := fun z => Subtype.ext (h.inv_map z.2)
      right_inv := fun z => Subtype.ext (h.map_inv z.2)
      continuous_toFun := (h.diff.continuousOn.domRestrict).subtype_mk _
      continuous_invFun := (h.inv_diff.continuousOn.domRestrict).subtype_mk _ }
  exact (h2.toHomotopyEquiv.simplyConnectedSpace_iff).1 h1

/-- The rotation about `i` by the angle `t`. -/
lemma Conf.rot {φ : ℂ → ℂ} {V : Set ℂ} (h : Conf φ V) (t : ℝ) :
    Conf (fun z => φ (cay (exp (t * I) * chi z))) V := by
  have hn : ∀ t : ℝ, ∀ x ∈ ball (0 : ℂ) 1, exp (t * I) * x ∈ ball (0 : ℂ) 1 := fun t x hx => by
    rw [mem_ball_zero_iff, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]; simpa using hx
  have hm : ∀ z ∈ Hp, cay (exp (t * I) * chi z) ∈ Hp := fun z hz => cay_mem (hn t _ (chi_mem hz))
  refine ⟨?_, ?_, ?_⟩
  · exact h.diff.comp (cay_diff.comp (chi_diff.const_mul _) fun z hz => hn t _ (chi_mem hz)) hm
  · intro x hx y hy hxy
    have h1 := cay_inj (hn t _ (chi_mem hx)) (hn t _ (chi_mem hy)) (h.inj (hm x hx) (hm y hy) hxy)
    exact chi_inj hx hy (mul_left_cancel₀ (Complex.exp_ne_zero _) h1)
  · ext z; constructor
    · rintro ⟨x, hx, rfl⟩; exact h.mem (hm x hx)
    · intro hz
      obtain ⟨w, hw, rfl⟩ := (h.img ▸ hz : z ∈ φ '' Hp)
      have h2 := hn (-t) _ (chi_mem hw)
      refine ⟨cay (exp ((-t : ℝ) * I) * chi w), cay_mem h2, ?_⟩
      dsimp only
      rw [chi_cay h2, ← mul_assoc, ← Complex.exp_add]
      have e : (t : ℂ) * I + ((-t : ℝ) : ℂ) * I = 0 := by push_cast; ring
      rw [e, Complex.exp_zero, one_mul, cay_chi hw]

/-- Two points of `V` lie on a geodesic, in the form of `Chains.HypSeg`. -/
theorem hypSeg_of_conf {φ : ℂ → ℂ} {V : Set ℂ} (h : Conf φ V) {z w : ℂ} (hz : z ∈ V) (hw : w ∈ V) :
    ∃ k, Chains.HypSeg V k (hypDist V z w) z w := by
  obtain ⟨φ₁, h1, h1I⟩ := h.exists_center hz
  set b : ℍ := ⟨Conf.inv φ₁ w, h1.inv_mem hw⟩ with hb
  have hbw : φ₁ b = w := h1.map_inv hw
  set L := dist UpperHalfPlane.I b with hL
  have hd : hypDist V z w = L := by rw [← h1I, ← hbw]; exact h1.hypDist_eq UpperHalfPlane.I b
  set t := ‖chi b‖ with ht
  have ht1 : t < 1 := by simpa using chi_mem (coe_mem b)
  have h2 := h1.rot (arg (chi b))
  -- the point `e^L i`
  have hexp : Real.exp L = (1 + t) / (1 - t) := by
    rw [hL, dist_comm, dist_I, Real.exp_log (div_pos (by positivity) (by linarith))]
  have hcay : (exp L * I : ℂ) = cay t := by
    rw [← Complex.ofReal_exp, hexp, cay]; push_cast; ring
  have htb : (t : ℂ) ∈ ball (0 : ℂ) 1 := by
    rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _)]; exact ht1
  have him : ∀ s : ℂ, (exp s * I).im = Real.exp s.re * Real.cos s.im := fun s => by
    simp [Complex.exp_re]
  have hsm : ∀ s ∈ Chains.hstrip, exp s * I ∈ Hp := fun s hs => by
    change 0 < (exp s * I).im
    rw [him]
    exact mul_pos (Real.exp_pos _) (Real.cos_pos_of_mem_Ioo (abs_lt.1 hs))
  rw [hd]
  refine ⟨fun s => φ₁ (cay (exp (arg (chi b) * I) * chi (exp s * I))), ?_, ?_, ?_, ?_, ?_, dist_nonneg⟩
  · exact h2.diff.comp (by fun_prop) hsm
  · intro x hx y hy hxy
    have h3 := mul_right_cancel₀ I_ne_zero (h2.inj (hsm x hx) (hsm y hy) hxy)
    have hx' := abs_lt.1 (show |x.im| < π / 2 from hx)
    have hy' := abs_lt.1 (show |y.im| < π / 2 from hy)
    have hpi := Real.pi_pos
    rw [← Complex.log_exp (x := x) (by linarith [hx'.1]) (by linarith [hx'.2]), h3,
      Complex.log_exp (by linarith [hy'.1]) (by linarith [hy'.2])]
  · ext q; constructor
    · rintro ⟨s, hs, rfl⟩; exact h2.mem (hsm s hs)
    · intro hq
      obtain ⟨x, hx, rfl⟩ := (h2.img ▸ hq : q ∈ (fun z => φ₁ (cay (exp (arg (chi b) * I) * chi z))) '' Hp)
      have hx0 : 0 < x.im := hx
      have h4 : 0 < (-I * x).re := by simpa using hx0
      refine ⟨Complex.log (-I * x), ?_, ?_⟩
      · change |(Complex.log (-I * x)).im| < π / 2
        rw [Complex.log_im]; exact Complex.abs_arg_lt_pi_div_two_iff.2 (Or.inl h4)
      · have h5 : -I * x ≠ 0 := fun h => by rw [h] at h4; simp at h4
        have h6 : exp (Complex.log (-I * x)) * I = x := by
          rw [Complex.exp_log h5]; linear_combination (-x) * I_sq
        simp only [h6]
  · simp only [Complex.exp_zero, one_mul, chi_I, mul_zero, cay_zero, h1I]
  · rw [hcay, chi_cay htb]
    have : exp (arg (chi b) * I) * t = chi b := by
      rw [mul_comm, ht]; exact Complex.norm_mul_exp_arg_mul_I _
    rw [this, cay_chi (coe_mem b)]; exact hbw

/-- **All results of Section 18 that Section 21 uses**, in its form (`Chains.Root`), with constants `cΩ`, `aΩ`, `CΩ`, `Y`
that do not depend on the component. -/
theorem chains_root {ι : Type*} {R : ι → Root} {S : ι → ℕ → Comp} {r : ℝ} (H : RootHyp R S r) (hRM : RiemannMapping) :
    ∃ aΩ CΩ Y : ℝ, ∃ k₀ : ℕ, ∀ i, k₀ ≤ (R i).k →
      Chains.Root (f (R i).c) (R i).n (S i 0).psi (S i 0).phi ((R i).D 0)
        (fun a r => Om ((R i).D 0) (S i 0) a.toNat r) cOm aΩ CΩ Y := by
  obtain ⟨C, j₀, k₁, h1⟩ := H.loc
  obtain ⟨J, k₂, h2⟩ := exists_fine H.passage δ7_pos
  obtain ⟨Y, C₇, hY, hC₇, -, h7⟩ := prop_18_7 C j₀ J
  obtain ⟨CΩ, hCΩ, h8⟩ := prop_18_8 C j₀
  refine ⟨max (max 1 (2 * j₀)) (32000 * C), CΩ, Y, max k₁ k₂, fun i hi => ?_⟩
  simp only [max_le_iff] at hi
  have L := h1 i hi.1
  have hn := H.n_pos i
  have hf := h2 ⟨(i, 0), hn⟩ (by rw [H.k_eq]; exact hi.2)
  obtain ⟨u1, u2⟩ := h7 (R i) (S i 0) L hf
  set c := S i 0
  obtain ⟨p1, p2, p3, p4, p5, p6⟩ := L.prop_18_2a
  obtain ⟨q1, q2⟩ := L.prop_18_4b
  -- integers `a ≥ aΩ`
  have int : ∀ a : ℤ, max (max 1 (2 * (j₀ : ℝ))) (32000 * C) ≤ a → 2 * j₀ ≤ a.toNat ∧ 32000 * C ≤ a.toNat ∧
      ((a.toNat : ℕ) : ℝ) = a ∧ ((a.toNat : ℕ) : ℂ) = a := by
    intro a ha
    simp only [max_le_iff] at ha
    have h0 : (0 : ℤ) ≤ a := by
      have : (0 : ℝ) ≤ a := by linarith [ha.1.1]
      exact_mod_cast this
    have e : ((a.toNat : ℕ) : ℤ) = a := Int.toNat_of_nonneg h0
    have e1 : ((a.toNat : ℕ) : ℝ) = a := by exact_mod_cast e
    have e2 : ((a.toNat : ℕ) : ℂ) = a := by exact_mod_cast congrArg (Int.cast : ℤ → ℂ) e
    refine ⟨?_, by rw [e1]; exact ha.2, e1, e2⟩
    have h3 : ((2 * j₀ : ℕ) : ℝ) ≤ (a.toNat : ℕ) := by rw [e1]; push_cast; exact ha.1.2
    exact_mod_cast h3
  have hG : ∀ z : ℂ, z.im < -Y → z ∈ Chains.hornDom (R i).F c.psi ((R i).D 0) ∧
      ‖Chains.hornG (R i).F c.psi c.phi ((R i).D 0) z‖ ≤ C₇ / |z.im| ∧
      ‖Chains.hornG (R i).F c.psi c.phi ((R i).D 0) z‖ ≤ 1 := by
    intro z hz
    obtain ⟨a1, a2⟩ := u2 z hz
    refine ⟨a1, ?_⟩
    classical
    rw [Chains.hornG, dite_eq_left a1]
    exact a2 _ (Nat.find_spec a1)
  exact
  { f_diff := f_diff _
    isOpen_D₀ := L.open_D
    maps := L.mapsD
    zero_mem := L.zero_mem
    φ_diff := p3
    φ_zero := p5
    φ_add := p4
    Ω_open := fun a r ha hr hra => by
      obtain ⟨i1, i2, i3, i4⟩ := int a ha
      have := L.lemma_18_3a i1 i2 hr (by rw [i3]; exact hra)
      exact ⟨this.1, this.2.1⟩
    Ω_conf := fun a r ha hr hra => by
      obtain ⟨i1, i2, i3, i4⟩ := int a ha
      have := L.lemma_18_3a i1 i2 hr (by rw [i3]; exact hra)
      exact ⟨this.2.2.2.1, by rw [this.2.2.2.2.1, i4]⟩
    Ω_mono := fun a a' r r' ha hr hra ha' hr' hra' hs => by
      obtain ⟨i1, i2, i3, i4⟩ := int a ha
      obtain ⟨i1', i2', i3', i4'⟩ := int a' ha'
      exact L.lemma_18_3c i1 i2 hr (by rw [i3]; exact hra) hr' (by rw [i4, i4']; exact hs)
        (L.lemma_18_3a i1' i2' hr' (by rw [i3']; exact hra')).2.2.1
    Ψ_diff := q1
    Ψ_semi := q2
    branch := fun V hVo hVs hdis y₀ hy => by
      refine L.lemma_18_6 (hRM V hVo hVs ?_) hdis hy
      rintro rfl
      exact disjoint_left.1 hdis (mem_univ ((f (R i).c)^[1] 0)) (subset_closure ⟨1, le_rfl, rfl⟩)
    one_le := hY
    upper := fun z hz ⟨j, hj⟩ => u1 z hz j hj
    lower := fun z hz => ⟨(hG z hz).1, (hG z hz).2.2⟩
    decay := ⟨C₇, fun z hz => (hG z hz).2.1⟩
    pull := fun a m' l ha hm hma p hp => by
      obtain ⟨i1, i2, i3, i4⟩ := int a ha
      obtain ⟨⟨φ, hφ⟩, hd⟩ := h8 (R i) c L (H.basins i) hn a.toNat m' l i1 i2 (by rw [i3]; exact hma) p hp
      refine ⟨hφ.isSimplyConnected, fun z hz w hw => ?_⟩
      obtain ⟨k, hk⟩ := hypSeg_of_conf hφ hz.1 hw.1
      exact ⟨k, _, hk, hd z hz.1 w hw.1 (by rw [i4]; exact hz.2.2) (by rw [i4]; exact hw.2.2)⟩
    post := post_18 L (H.basins i) hn }

/-- The facts of Section 18 in `Chains.Julia`; the first two (compactness of the filled Julia set and connectedness of
its complement) are the ACCEPTED fields of that structure. -/
theorem chains_julia {ι : Type*} {R : ι → Root} {S : ι → ℕ → Comp} {r : ℝ} (H : RootHyp R S r) :
    ∃ k₀ : ℕ, ∀ i, k₀ ≤ (R i).k → IsCompact (Kf (R i).c) → IsPreconnected (Kf (R i).c)ᶜ →
      Chains.Julia (f (R i).c) (R i).n (S i 0).psi ((R i).D 0) := by
  obtain ⟨C, j₀, k₁, h1⟩ := H.loc
  exact ⟨k₁, fun i hi hK hK' => ⟨hK, hK', rfl, (h1 i hi).vertex_18⟩⟩

/-! ## The statements for the family

`S i 0` is the component `i` in phase 0: `ch j 0 x` is the point with the position `x` in the chart at the turn `j`,
`A j 0`, `b j 0` are the incoming and outgoing coordinates `A_j`, `b_j` at the root. All constants are chosen before the
component `i`. "For large `k`" is `k₀ ≤ k`. -/

section family
variable {ι : Type*} {R : ι → Root} {S : ι → ℕ → Comp} {r : ℝ} (H : RootHyp R S r)
include H

/-- **Proposition 18.2.** (a) The limit `ϕ(z) = lim A_j(F_*^j(z))` exists on `D₀`, locally uniformly; `ϕ` is holomorphic,
`ϕ ∘ F_* = ϕ + 1`, `ϕ(0) = 0`, `ϕ(u_j) = j`, and `|ϕ| ≤ C_b` on the hyperbolic ball of radius `b` about `0`.
(b) (18.1) on the disk `|x| < 1/200` of the chart at the turn `j ≥ jϕ`, so `rϕ = 1/200` (the paper has `1/(1200π)`). -/
theorem prop_18_2 : ∃ k₀ : ℕ,
    (∀ i, k₀ ≤ (R i).k →
      (∀ z ∈ (R i).D 0, Tendsto (fun j => (S i 0).A j 0 ((R i).F^[j] z)) atTop (𝓝 ((S i 0).phi z))) ∧
      TendstoLocallyUniformlyOn (fun j z => (S i 0).A j 0 ((R i).F^[j] z)) (S i 0).phi atTop ((R i).D 0) ∧
      DifferentiableOn ℂ (S i 0).phi ((R i).D 0) ∧ (∀ z ∈ (R i).D 0, (S i 0).phi ((R i).F z) = (S i 0).phi z + 1) ∧
      (S i 0).phi 0 = 0 ∧ ∀ j, (S i 0).phi ((R i).F^[j] 0) = j) ∧
    (∀ b : ℝ, ∃ Cb : ℝ, ∀ i, k₀ ≤ (R i).k → ∀ z ∈ (R i).D 0, hypDist ((R i).D 0) 0 z ≤ b → ‖(S i 0).phi z‖ ≤ Cb) ∧
    ∃ Cϕ : ℝ, ∃ jϕ : ℕ, ∀ i, k₀ ≤ (R i).k → ∀ j, jϕ ≤ j → ∀ x : ℂ, ‖x‖ < 1 / 200 → (S i 0).ch j 0 x ∈ (R i).D 0 ∧
      ‖(S i 0).phi ((S i 0).ch j 0 x) - j - (S i 0).A j 0 ((S i 0).ch j 0 x)‖ ≤ Cϕ / j := by
  obtain ⟨C, j₀, k₀, h⟩ := H.loc
  refine ⟨k₀, fun i hi => (h i hi).prop_18_2a, fun b => ?_, 2 * C, j₀, fun i hi j hj x hx =>
    ⟨(h i hi).disk j hj x (by linarith), (h i hi).prop_18_2b hj hx⟩⟩
  obtain ⟨Cb, J, -, -, h2⟩ := ball_18_2 C j₀ b
  refine ⟨Cb, fun i hi z hz hzb => ?_⟩
  obtain ⟨Φ, h3, h4, h5⟩ := (h i hi).conj
  have e := h3.map_inv hz
  set ζ : ℍ := ⟨Conf.inv Φ z, h3.inv_mem hz⟩
  have e' : Φ ζ = z := e
  have h6 := h3.hypDist_eq UpperHalfPlane.I ζ
  rw [e', show Φ (UpperHalfPlane.I : ℍ) = 0 from h4] at h6
  rw [h6, dist_comm] at hzb
  have := (h2 (R i) (S i 0) (h i hi) Φ h3 h4 h5 ζ hzb).2.2.2
  rwa [e'] at this

/-- **Lemma 18.3**, with `Ω_a(r) = Om D₀ c a r`, the component of `ϕ⁻¹(D(a,r))` in `D₀` that contains `u_a`. -/
theorem lemma_18_3 : ∃ aΩ k₀ : ℕ, ∀ i, k₀ ≤ (R i).k → ∀ a : ℕ, aΩ ≤ a → ∀ r : ℝ, 0 < r → r ≤ 2 * cOm * a →
    (InjOn (S i 0).phi (Om ((R i).D 0) (S i 0) a r) ∧
      (S i 0).phi '' Om ((R i).D 0) (S i 0) a r = ball (a : ℂ) r ∧
      Om ((R i).D 0) (S i 0) a r ⊆ (S i 0).ch a 0 '' ball 0 (1 / 400)) ∧
    (∀ j : ℕ, |(j : ℝ) - a| < r → (R i).F^[j] 0 ∈ Om ((R i).D 0) (S i 0) a r) ∧
    ∀ a' : ℕ, aΩ ≤ a' → ∀ r' : ℝ, 0 < r' → r' ≤ 2 * cOm * a' → ball (a' : ℂ) r' ⊆ ball (a : ℂ) r →
      Om ((R i).D 0) (S i 0) a' r' ⊆ Om ((R i).D 0) (S i 0) a r := by
  obtain ⟨C, j₀, k₀, h⟩ := H.loc
  obtain ⟨aΩ, -, hb⟩ := exists_big C j₀ 0
  refine ⟨aΩ, k₀, fun i hi a ha r hr hra => ?_⟩
  have L := h i hi
  have hba := hb.mono ha
  obtain ⟨-, -, -, h4, h5, h6⟩ := L.lemma_18_3a hba.ge hba.C_le hr hra
  refine ⟨⟨h4, h5, by rw [h6]; exact image_mono fun x hx => hx.1⟩, fun j hj => ?_, fun a' ha' r' hr' hra' hs => ?_⟩
  · rw [← L.u_eq]; exact L.lemma_18_3b hba.ge hba.C_le hr hra hj
  · have hba' := hb.mono ha'
    exact L.lemma_18_3c hba.ge hba.C_le hr hra hr' hs (L.lemma_18_3a hba'.ge hba'.C_le hr' hra').2.2.1

/-- **Proposition 18.4**, with `c'₂ = 1/2000`: (a) existence of `Ψ_l(y) = lim F_*^{m-l}(P_m(y))`, its place in the chart at
the turn `l`, `b_l(Ψ_l(y)) = y + O(1/l)` with the derivative `1 + O(l⁻²)`; (b) `Ψ` is entire, `Ψ(l+y) = Ψ_l(y)` and
`F_*(Ψ(y+1)) = Ψ(y)`; (c) univalence and the derivative on `|y| < c'₂ l`; (d) `Ψ(l+y) → α`. -/
theorem prop_18_4 : ∃ C₁₈ : ℝ, ∃ lΨ k₀ : ℕ, ∀ i, k₀ ≤ (R i).k →
    (Differentiable ℂ (S i 0).psi ∧ ∀ y, (R i).F ((S i 0).psi (y + 1)) = (S i 0).psi y) ∧
    (∀ l : ℕ, lΨ ≤ l →
      (∀ y : ℂ, ‖y‖ < l / 2000 →
        Tendsto (fun m => (R i).F^[m] ((S i 0).P (l + m) y)) atTop (𝓝 ((S i 0).psi (l + y))) ∧
        (∃ x, (S i 0).psi (l + y) = (S i 0).ch l 0 x ∧ ‖x - (-1 / 2)‖ < 1 / 200 ∧ (S i 0).bx l 0 x = (S i 0).Bi l y) ∧
        ‖(S i 0).Bi l y - y‖ ≤ C₁₈ / l ∧ DifferentiableAt ℂ ((S i 0).Bi l) y ∧
        ‖deriv ((S i 0).Bi l) y - 1‖ ≤ C₁₈ / l ^ 2) ∧
      InjOn (S i 0).psi (ball (l : ℂ) (l / 2000)) ∧
      ∀ y ∈ ball (l : ℂ) (l / 2000), ‖(S i 0).e l 0‖ / (4 * π * l) ≤ ‖deriv (S i 0).psi y‖ ∧
        ‖deriv (S i 0).psi y‖ ≤ ‖(S i 0).e l 0‖ / l) ∧
    ∃ α, (R i).F α = α ∧ Tendsto (fun j => (R i).F^[j] 0) atTop (𝓝 α) ∧
      ∀ ε > (0 : ℝ), ∃ l₀ : ℕ, ∀ l ≥ l₀, ∀ y ∈ ball (l : ℂ) (l / 2000), ‖(S i 0).psi y - α‖ < ε := by
  obtain ⟨C, j₀, k₀, h⟩ := H.loc
  obtain ⟨lΨ, -, hb⟩ := exists_big C j₀ 0
  refine ⟨16000 * C, lΨ, k₀, fun i hi => ?_⟩
  have L := h i hi
  refine ⟨L.prop_18_4b, fun l hl => ⟨fun y hy => ?_, L.prop_18_4c (hb.mono hl)⟩, ?_⟩
  · have hbl := hb.mono hl
    obtain ⟨n1, n2, n3, -⟩ := L.big_num hbl
    obtain ⟨a1, a2, a3, -⟩ := L.prop_18_4a hbl (y := y) (by linarith)
    obtain ⟨a5, a6⟩ := L.prop_18_4a' hbl hy
    exact ⟨a1, a2, a3.trans (by gcongr; linarith), a5, a6⟩
  · obtain ⟨α, -, h2, h3, h4⟩ := L.vertex
    exact ⟨α, h2, h3.congr fun j => L.u_eq j, fun ε hε => L.prop_18_4d h3 h4 hε⟩

/-- **Lemma 18.6**, with the Riemann mapping theorem as a hypothesis. -/
theorem lemma_18_6 (hRM : RiemannMapping) : ∃ k₀ : ℕ, ∀ i, k₀ ≤ (R i).k → ∀ V : Set ℂ, IsOpen V → IsSimplyConnected V →
    Disjoint V (closure {z | ∃ m ≥ 1, z = (f (R i).c)^[m] 0}) → ∀ y₀, (S i 0).psi y₀ ∈ V →
      deriv (S i 0).psi y₀ ≠ 0 ∧ ∃ Λ : ℂ → ℂ, DifferentiableOn ℂ Λ V ∧ Λ ((S i 0).psi y₀) = y₀ ∧
        ∀ z ∈ V, (S i 0).psi (Λ z) = z := by
  obtain ⟨aΩ, CΩ, Y, k₀, h⟩ := chains_root H hRM
  exact ⟨k₀, fun i hi => (h i hi).branch⟩

/-- **Proposition 18.7** for the family; `y ∈ E` means `F_*^j(Ψ(y)) ∈ D₀` for some `j`, and then
`G(y) = y + ϕ(F_*^j(Ψ(y))) - j` for every such `j`. -/
theorem prop_18_7_family : ∃ Y C₇ : ℝ, ∃ k₀ : ℕ, 1 ≤ Y ∧ ∀ i, k₀ ≤ (R i).k →
    (∀ y : ℂ, Y < y.im → ∀ j : ℕ, (R i).F^[j] ((S i 0).psi y) ∉ (R i).D 0) ∧
    ∀ y : ℂ, y.im < -Y → (∃ j : ℕ, (R i).F^[j] ((S i 0).psi y) ∈ (R i).D 0) ∧
      ∀ j : ℕ, (R i).F^[j] ((S i 0).psi y) ∈ (R i).D 0 →
        ‖y + (S i 0).phi ((R i).F^[j] ((S i 0).psi y)) - j‖ ≤ C₇ / |y.im| ∧
        ‖y + (S i 0).phi ((R i).F^[j] ((S i 0).psi y)) - j‖ ≤ 1 := by
  obtain ⟨C, j₀, k₁, h1⟩ := H.loc
  obtain ⟨J, k₂, h2⟩ := exists_fine H.passage δ7_pos
  obtain ⟨Y, C₇, hY, -, -, h7⟩ := prop_18_7 C j₀ J
  refine ⟨Y, C₇, max k₁ k₂, hY, fun i hi => ?_⟩
  simp only [max_le_iff] at hi
  exact h7 (R i) (S i 0) (h1 i hi.1) (h2 ⟨(i, 0), H.n_pos i⟩ (by rw [H.k_eq]; exact hi.2))

/-- **Proposition 18.8** for the family. -/
theorem prop_18_8_family : ∃ CΩ : ℝ, ∃ aΩ k₀ : ℕ, ∀ i, k₀ ≤ (R i).k →
    ∀ a m' L : ℕ, aΩ ≤ a → (m' : ℝ) + 1 / 2 ≤ 2 * cOm * a →
    ∀ p, (R i).F^[L] p ∈ Om ((R i).D 0) (S i 0) a (m' + 1 / 2) →
      let V := connectedComponentIn ((R i).F^[L] ⁻¹' Om ((R i).D 0) (S i 0) a (m' + 1 / 2)) p
      (∃ φ, Conf φ V) ∧ ∀ z ∈ V, ∀ w ∈ V, ‖(S i 0).phi ((R i).F^[L] z) - a‖ ≤ m' →
        ‖(S i 0).phi ((R i).F^[L] w) - a‖ ≤ m' → hypDist V z w ≤ CΩ * (m' + 1) := by
  obtain ⟨C, j₀, k₀, h⟩ := H.loc
  obtain ⟨CΩ, -, h8⟩ := prop_18_8 C j₀
  obtain ⟨aΩ, -, hb⟩ := exists_big C j₀ 0
  exact ⟨CΩ, aΩ, k₀, fun i hi a m' L ha hm p hp => h8 (R i) (S i 0) (h i hi) (H.basins i) (H.n_pos i) a m' L
    (hb.mono ha).ge (hb.mono ha).C_le hm p hp⟩

end family

end MLC.Two
