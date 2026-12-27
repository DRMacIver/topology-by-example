/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Cycles

@[expose] public section

/-! # LemmaA2, Symmetries

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 6. Lemma A.2(c): symmetric sets of marks -/

lemma LocConv.mem {ι : Type*} {l : Filter ι} [l.NeBot] {A : ι → Set ℂ} {S : Set ℂ} (h : LocConv l A S)
    (hS : IsClosed S) {x : ι → ℂ} {a : ℂ} (hx : ∀ᶠ n in l, x n ∈ A n) (hxa : Tendsto x l (𝓝 a)) : a ∈ S := by
  rw [← hS.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, h1, h2, h3⟩ := (hx.and ((hxa.eventually (ball_mem_nhds a (show 0 < min (ε / 2) 1 by positivity))).and
    (h (‖a‖ + 1) (ε / 3) (by positivity)))).exists
  have h2' : dist (x n) a < min (ε / 2) 1 := h2
  have h4 : ‖x n‖ ≤ ‖a‖ + 1 := by
    have := norm_add_le (x n - a) a
    rw [sub_add_cancel, ← dist_eq_norm] at this
    linarith [h2'.trans_le (min_le_right _ _)]
  obtain ⟨y, hy, hxy⟩ := h3.1 _ h1 h4
  rw [← dist_eq_norm] at hxy
  refine ⟨y, hy, ?_⟩
  have := dist_triangle a (x n) y
  rw [dist_comm a (x n)] at this
  linarith [h2'.trans_le (min_le_left _ _)]

lemma LocConv.exists_tendsto {ι : Type*} {l : Filter ι} {A : ι → Set ℂ} {S : Set ℂ} (h : LocConv l A S)
    (hf : ∀ n, (A n).Finite) (hne : ∀ n, (A n).Nonempty) {a : ℂ} (ha : a ∈ S) :
    ∃ x : ι → ℂ, (∀ n, x n ∈ A n) ∧ Tendsto x l (𝓝 a) := by
  have := fun n => (hf n).isCompact.exists_isMinOn (hne n) (f := fun x => ‖x - a‖) (by fun_prop)
  choose x hx hm using this
  refine ⟨x, hx, ?_⟩
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [h ‖a‖ (ε / 2) (by positivity)] with n hn
  obtain ⟨y, hy, hya⟩ := hn.2 a ha le_rfl
  rw [dist_eq_norm]
  exact ((hm n hy).trans hya).trans_lt (by linarith)

/-- The number `η_a` with `g_a(x) = a + η_a x`, read off from the limit set `S`: `1` if `S` is infinite, and
`1 - N a / Σ` if `S` is finite with `N` points of sum `Σ` (so that `g_a` is the rotation about the mean of `S`). -/
noncomputable def etaOf (S : Set ℂ) (a : ℂ) : ℂ := by
  classical
  exact if h : S.Finite then 1 - h.toFinset.card * a / ∑ b ∈ h.toFinset, b else 1

/-- The algebra of Lemma A.2(c). `S` is a set with mutual distances at least `1` that contains `0` and `1`, and the
maps `g_a(x) = a + η_a x`, `a ∈ S`, commute at `0` and map `S` onto itself. -/
structure Sym (S : Set ℂ) (η : ℂ → ℂ) : Prop where
  zero : (0 : ℂ) ∈ S
  one : (1 : ℂ) ∈ S
  sep : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → 1 ≤ ‖a - b‖
  norm : ∀ a ∈ S, ‖η a‖ = 1
  comm : ∀ a ∈ S, ∀ b ∈ S, a + η a * b = b + η b * a
  maps : ∀ a ∈ S, ∀ b ∈ S, a + η a * b ∈ S
  surj : ∀ a ∈ S, ∀ b ∈ S, (b - a) / η a ∈ S

lemma finite_of_sep {S : Set ℂ} (hs : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → 1 ≤ ‖a - b‖) {R : ℝ} (hR : ∀ a ∈ S, ‖a‖ ≤ R) :
    S.Finite := by
  have h1 : TotallyBounded S := (isCompact_closedBall (0 : ℂ) R).totallyBounded.subset fun a ha => by
    simpa using hR a ha
  obtain ⟨t, -, htf, ht⟩ := Metric.finite_approx_of_totallyBounded h1 (1 / 2) (by norm_num)
  have h2 : ∀ a ∈ S, ∃ y ∈ t, dist a y < 1 / 2 := fun a ha => by simpa using ht ha
  choose! y hy hy' using h2
  refine Set.Finite.of_injOn (f := y) (fun a ha => hy a ha) (fun a ha b hb hab => ?_) htf
  by_contra hne
  have h3 := hs a ha b hb hne
  rw [← dist_eq_norm] at h3
  have h4 := dist_triangle_right a b (y a)
  have h5 := hy' a ha
  have h6 := hy' b hb
  rw [← hab] at h6; linarith

namespace Sym
variable {S : Set ℂ} {η : ℂ → ℂ} (s : Sym S η)
include s

lemma ne {a : ℂ} (ha : a ∈ S) : η a ≠ 0 := norm_pos_iff.1 (by rw [s.norm a ha]; exact one_pos)

lemma center {b : ℂ} (hb : b ∈ S) (h : η b ≠ 1) {a : ℂ} (ha : a ∈ S) : a = b / (1 - η b) * (1 - η a) := by
  have h1 : 1 - η b ≠ 0 := sub_ne_zero.2 h.symm
  have := s.comm a ha b hb
  field_simp
  linear_combination this

lemma finite_of_rotation {b : ℂ} (hb : b ∈ S) (h : η b ≠ 1) : S.Finite :=
  finite_of_sep s.sep (R := ‖b / (1 - η b)‖ * 2) fun a ha => by
    rw [s.center hb h ha, norm_mul]
    gcongr
    have := norm_sub_le 1 (η a)
    rw [norm_one, s.norm a ha] at this; linarith

/-- If `S` is infinite, every `g_a` is a translation. -/
theorem translation (h : S.Infinite) {a : ℂ} (ha : a ∈ S) : η a = 1 := by
  by_contra h1
  exact h (s.finite_of_rotation ha h1)

lemma not_all (h : S.Finite) : ∃ b ∈ S, η b ≠ 1 := by
  by_contra hcon
  push Not at hcon
  have : ∀ n : ℕ, (n : ℂ) ∈ S := fun n => by
    induction n with
    | zero => simpa using s.zero
    | succ n ih =>
      have := s.maps 1 s.one n ih
      rw [hcon 1 s.one, one_mul, add_comm] at this
      simpa using this
  exact (Set.infinite_range_of_injective (f := fun n : ℕ => (n : ℂ)) Nat.cast_injective)
    (h.subset (by rintro _ ⟨n, rfl⟩; exact this n))

/-- `η` is determined by `S`. -/
theorem eta_eq {a : ℂ} (ha : a ∈ S) : η a = etaOf S a := by
  classical
  unfold etaOf
  split_ifs with h
  swap; · exact s.translation h ha
  set T := h.toFinset
  have hT : ∀ x, x ∈ T ↔ x ∈ S := fun x => h.mem_toFinset
  have key : ∀ a ∈ S, ∑ b ∈ T, b = T.card * a + η a * ∑ b ∈ T, b := fun a ha => by
    have h1 : ∑ b ∈ T, b = ∑ b ∈ T, (a + η a * b) := by
      refine Finset.sum_bij' (fun b _ => (b - a) / η a) (fun b _ => a + η a * b) ?_ ?_ ?_ ?_ ?_
      · exact fun b hb => (hT _).2 (s.surj a ha b ((hT _).1 hb))
      · exact fun b hb => (hT _).2 (s.maps a ha b ((hT _).1 hb))
      · intro b _; have := s.ne ha; field_simp; ring
      · intro b _; have := s.ne ha; field_simp; ring
      · intro b _; have := s.ne ha; field_simp; ring
    rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.mul_sum] at h1
    exact h1
  have hN : (T.card : ℂ) ≠ 0 := by
    exact_mod_cast (Finset.card_pos.2 ⟨0, (hT 0).2 s.zero⟩).ne'
  have h0 : ∑ b ∈ T, b ≠ 0 := fun h0 => by
    have := key 1 s.one
    rw [h0, mul_zero, mul_one, add_zero] at this
    exact hN this.symm
  have := key a ha
  field_simp
  linear_combination -this

/-- **The finite case**: `S` is a regular polygon with center `x₀` (the points `x₀ - ω x₀` with `ω^N = 1`,
`N = #S`), and every `g_a` is a rotation about `x₀`; it takes `0` to `a`. -/
theorem polygon (h : S.Finite) : ∃ x₀ : ℂ, x₀ ≠ 0 ∧ (∀ a ∈ S, a + η a * x₀ = x₀) ∧
    S = {z | ∃ ω : ℂ, ω ^ S.ncard = 1 ∧ z = x₀ - ω * x₀} := by
  classical
  obtain ⟨b, hb, hb1⟩ := s.not_all h
  have h1 : 1 - η b ≠ 0 := sub_ne_zero.2 hb1.symm
  set x₀ := b / (1 - η b)
  have hc : ∀ a ∈ S, a = x₀ * (1 - η a) := fun a ha => s.center hb hb1 ha
  have hx₀ : x₀ ≠ 0 := fun h0 => by
    have := hc 1 s.one; rw [h0, zero_mul] at this; exact one_ne_zero this
  refine ⟨x₀, hx₀, fun a ha => by linear_combination hc a ha, ?_⟩
  set T := h.toFinset
  have hT : ∀ x, x ∈ T ↔ x ∈ S := fun x => h.mem_toFinset
  have hcard : S.ncard = T.card := Set.ncard_eq_toFinset_card S h
  have hinj : InjOn η S := fun a ha a' ha' he => by rw [hc a ha, hc a' ha', he]
  have hmul : ∀ a ∈ S, ∀ d ∈ S, η (a + η a * d) = η a * η d := fun a ha d hd => by
    have h2 := hc _ (s.maps a ha d hd)
    have h3 : x₀ * (η (a + η a * d) - η a * η d) = 0 := by
      linear_combination h2 - hc a ha - η a * hc d hd
    exact sub_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left hx₀)
  have hpow : ∀ a ∈ S, η a ^ S.ncard = 1 := fun a ha => by
    have h2 : ∏ d ∈ T, η d = ∏ d ∈ T, (η a * η d) := by
      refine Finset.prod_bij' (fun d _ => (d - a) / η a) (fun d _ => a + η a * d) ?_ ?_ ?_ ?_ ?_
      · exact fun b hb => (hT _).2 (s.surj a ha b ((hT _).1 hb))
      · exact fun b hb => (hT _).2 (s.maps a ha b ((hT _).1 hb))
      · intro b _; have := s.ne ha; field_simp; ring
      · intro b _; have := s.ne ha; field_simp; ring
      · intro d hd
        rw [← hmul a ha _ (s.surj a ha d ((hT _).1 hd))]
        congr 1; have := s.ne ha; field_simp; ring
    rw [Finset.prod_mul_distrib, Finset.prod_const] at h2
    have h3 : ∏ d ∈ T, η d ≠ 0 := Finset.prod_ne_zero_iff.2 fun d hd => s.ne ((hT d).1 hd)
    rw [hcard]
    exact mul_right_cancel₀ h3 (by rw [one_mul]; exact h2.symm)
  have hpos : 0 < S.ncard := by rw [hcard]; exact Finset.card_pos.2 ⟨0, (hT 0).2 s.zero⟩
  have hsub : T.image η ⊆ Polynomial.nthRootsFinset S.ncard (1 : ℂ) := fun w hw => by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hw
    exact (Polynomial.mem_nthRootsFinset hpos 1).2 (hpow a ((hT a).1 ha))
  have heq : T.image η = Polynomial.nthRootsFinset S.ncard (1 : ℂ) := by
    refine Finset.eq_of_subset_of_card_le hsub ?_
    rw [Finset.card_image_of_injOn (fun a ha b hb hab => hinj ((hT a).1 ha) ((hT b).1 hb) hab), ← hcard]
    exact (Multiset.toFinset_card_le _).trans (Polynomial.card_nthRoots _ _)
  ext z
  constructor
  · intro hz
    exact ⟨η z, hpow z hz, by linear_combination hc z hz⟩
  · rintro ⟨ω, hω, rfl⟩
    have h2 : ω ∈ T.image η := heq ▸ (Polynomial.mem_nthRootsFinset hpos 1).2 hω
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 h2
    have := hc a ((hT a).1 ha)
    rw [show x₀ - η a * x₀ = a by linear_combination -this]
    exact (hT a).1 ha

end Sym

/-! ## 7. Lemma A.2(c) along a sequence -/

/-- `F i → g` locally uniformly on the plane. -/
def ToFun {ι : Type*} (l : Filter ι) (F : ι → ℂ → ℂ) (g : ℂ → ℂ) : Prop :=
  ∀ R ε : ℝ, 0 < ε → ∀ᶠ i in l, ∀ x : ℂ, ‖x‖ ≤ R → ‖F i x - g x‖ ≤ ε

section one
variable {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j : ℕ} {L ε R : ℝ}

/-- `Ψ⁻¹ ∘ f^m ∘ Ψ = Ψ⁻¹(b_m) + (ℓ_m/ℓ) T_m`. -/
lemma partial_eq (hμ : B.mult ≠ 0) (hj : ell B j ≠ 0) (m : ℕ) (x : ℂ) :
    PsiI B j 0 ((f c)^[m] (Psi B j 0 x)) = PsiI B j 0 (pt B m) + Dm B m * TT B j m x := by
  rw [← Psi_TT B hμ hj m x, Psi, PsiI, PsiI, lm_zero, lm]
  field_simp; ring

/-- If the mark of `b_m` is bounded, `|ℓ_m/ℓ|` is close to `1`. -/
lemma Good.ratio (g : Good B j L ε) (hε : 0 < ε) (hε' : ε ≤ 1 / 4) (hcl : Closest B j) {m : ℕ} (hm : m ≤ p)
    (hR : ‖PsiI B j 0 (pt B m)‖ ≤ R) (hL : 4 * R + 10 ≤ L) :
    1 - 2 * ε ≤ ‖Dm B m‖⁻¹ ∧ ‖Dm B m‖⁻¹ ≤ 1 + 2 * ε := by
  have hR0 := (norm_nonneg _).trans hR
  have hl : 0 < ‖ell B j‖ := norm_pos_iff.2 g.ell_ne
  have hD : 0 < ‖Dm B m‖ := norm_pos_iff.2 (Dm_ne B g.mult_ne m)
  have hlm : ‖lm B j m‖ = ‖ell B j‖ * ‖Dm B m‖ := norm_mul _ _
  have hlm0 : 0 < ‖lm B j m‖ := by rw [hlm]; positivity
  have hinv : ‖Dm B m‖⁻¹ = ‖ell B j‖ / ‖lm B j m‖ := by rw [hlm]; field_simp
  have h1 : ‖ell B j‖ ≤ sp B m := by
    have hmem : pt B (m + j) ∈ pts B \ {pt B m} := ⟨pt_mem B _, pt_add_ne g.ell_ne m⟩
    refine (le_infDist ⟨_, hmem⟩).2 fun z ⟨hz, hz'⟩ => ?_
    rw [dist_comm, dist_eq_norm]
    exact hcl.sep hz (pt_mem B m) hz'
  have h2 : ‖Dm B m‖⁻¹ ≤ 1 + 2 * ε := by
    have h3 := (abs_le.1 (g.spacing hε hcl hm (by linarith))).2
    rw [hinv]
    have : ‖ell B j‖ / ‖lm B j m‖ ≤ sp B m / ‖lm B j m‖ := by gcongr
    linarith
  refine ⟨?_, h2⟩
  have h4 : ‖PsiI B j m (pt B 0)‖ ≤ 2 * R := by
    have : ‖PsiI B j m (pt B 0)‖ = ‖PsiI B j 0 (pt B m)‖ * ‖Dm B m‖⁻¹ := by
      rw [norm_PsiI, norm_PsiI, lm_zero, hlm, norm_sub_rev]; field_simp
    rw [this]
    have : ‖Dm B m‖⁻¹ ≤ 2 := by linarith
    calc _ ≤ R * 2 := by gcongr
      _ = _ := by ring
  have h5 : PsiI B j m (pt B 0) - PsiI B j m (pt B j) = -(ell B j / lm B j m) := by
    rw [PsiI_sub, ell]; ring
  have h6 : ‖PsiI B j m (pt B 0) - PsiI B j m (pt B j)‖ = ‖Dm B m‖⁻¹ := by
    rw [h5, norm_neg, norm_div, hinv]
  have h7 : ‖PsiI B j m (pt B j)‖ ≤ 2 * R + 2 := by
    have := norm_sub_le (PsiI B j m (pt B 0)) (PsiI B j m (pt B 0) - PsiI B j m (pt B j))
    rw [sub_sub_cancel, h6] at this; linarith
  rw [← h6]
  exact g.sep hε hcl hm (pt_mem B 0) (pt_mem B j) (fun h => g.ell_ne (by rw [ell, h, sub_self]))
    (by linarith) (by linarith)

end one

section seq
variable {ι : Type*} {l : Filter ι} {c : ι → ℂ} {p : ι → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ι → ℕ}

/-- The marks `Ψ⁻¹(B)`. -/
noncomputable def marks {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j m : ℕ) : Set ℂ := PsiI B j m '' pts B

/-- The hypotheses under which (c) is proved: all disks are eventually good, `b_0, b_j` is a closest pair, and the
marks converge to `S`. -/
structure Lim (l : Filter ι) (B : ∀ n, Cycle (c n) (p n)) (j : ι → ℕ) (S : Set ℂ) : Prop where
  good : ∀ L ε : ℝ, 0 < ε → ∀ᶠ n in l, Good (B n) (j n) L ε
  closest : ∀ n, Closest (B n) (j n)
  closed : IsClosed S
  conv : LocConv l (fun n => marks (B n) (j n) 0) S

lemma Lim.mono {S : Set ℂ} (h : Lim l B j S) {l' : Filter ι} (hl : l' ≤ l) : Lim l' B j S :=
  ⟨fun L ε hε => hl (h.good L ε hε), h.closest, h.closed, fun R ε hε => hl (h.conv R ε hε)⟩

lemma marks_finite {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j m : ℕ) : (marks B j m).Finite :=
  (pts_finite B).image _

lemma pt_mem_marks {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j m k : ℕ) : PsiI B j m (pt B k) ∈ marks B j m :=
  mem_image_of_mem _ (pt_mem B k)

/-- For every `a` in the limit set there are indices `m(a)`. -/
lemma Lim.exists_index {S : Set ℂ} (h : Lim l B j S) {a : ℂ} (ha : a ∈ S) :
    ∃ m : ι → ℕ, (∀ n, m n < p n) ∧ Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) l (𝓝 a) := by
  obtain ⟨x, hx, hxa⟩ := h.conv.exists_tendsto (fun _ => marks_finite _ _ _) (fun _ => ⟨_, pt_mem_marks _ _ _ 0⟩) ha
  have : ∀ n, ∃ m < p n, PsiI (B n) (j n) 0 (pt (B n) m) = x n := fun n => by
    obtain ⟨z, hz, hzx⟩ := hx n
    obtain ⟨m, hm, rfl⟩ := exists_pt (B n) hz
    exact ⟨m, hm, hzx⟩
  choose m hm hmx using this
  exact ⟨m, hm, by simpa only [hmx] using hxa⟩

lemma Lim.sep [l.NeBot] {S : Set ℂ} (h : Lim l B j S) {a b : ℂ} (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b) :
    1 ≤ ‖a - b‖ := by
  obtain ⟨m, hm, hma⟩ := h.exists_index ha
  obtain ⟨k, hk, hkb⟩ := h.exists_index hb
  refine ge_of_tendsto (hma.sub hkb).norm ?_
  have h1 := (hma.sub hkb).eventually_ne (sub_ne_zero.2 hab)
  filter_upwards [h1, h.good 1 1 one_pos] with n hn g
  exact (h.closest n).marks g.ell_ne (pt_mem _ _) (pt_mem _ _) fun he => hn (by rw [he, sub_self])

lemma Lim.zero_mem [l.NeBot] {S : Set ℂ} (h : Lim l B j S) : (0 : ℂ) ∈ S :=
  h.conv.mem h.closed (x := fun n => PsiI (B n) (j n) 0 (pt (B n) 0)) (Eventually.of_forall fun _ => pt_mem_marks _ _ _ 0)
    (by simp only [PsiI_pt]; exact tendsto_const_nhds)

lemma PsiI_ptj {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j : ℕ} (hj : ell B j ≠ 0) : PsiI B j 0 (pt B j) = 1 := by
  rw [PsiI, lm_zero, ell]; exact div_self hj

lemma Lim.one_mem [l.NeBot] {S : Set ℂ} (h : Lim l B j S) : (1 : ℂ) ∈ S :=
  h.conv.mem h.closed (x := fun n => PsiI (B n) (j n) 0 (pt (B n) (j n)))
    (Eventually.of_forall fun _ => pt_mem_marks _ _ _ _)
    (tendsto_const_nhds.congr' ((h.good 1 1 one_pos).mono fun _ g => (PsiI_ptj g.ell_ne).symm))

/-- `|(f^m)'(b_0)| → 1` if the marks of `b_m` stay bounded. -/
lemma Lim.norm_Dm {S : Set ℂ} (h : Lim l B j S) {m : ι → ℕ} (hm : ∀ᶠ n in l, m n ≤ p n) {R : ℝ}
    (hR : ∀ᶠ n in l, ‖PsiI (B n) (j n) 0 (pt (B n) (m n))‖ ≤ R) : Tendsto (fun n => ‖Dm (B n) (m n)‖) l (𝓝 1) := by
  suffices H : Tendsto (fun n => ‖Dm (B n) (m n)‖⁻¹) l (𝓝 1) by simpa using H.inv₀ one_ne_zero
  rw [Metric.tendsto_nhds]
  intro ε hε
  set ε' := min (ε / 4) (1 / 4)
  have h0 : 0 < ε' := by positivity
  have h1 : ε' ≤ ε / 4 := min_le_left _ _
  filter_upwards [h.good (4 * R + 10) ε' h0, hm, hR] with n g hn hRn
  have := g.ratio h0 (min_le_right _ _) (h.closest n) hn hRn le_rfl
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith [this.1, this.2]

/-- The partial returns converge once their derivatives at `0` do. -/
lemma Lim.toFun {S : Set ℂ} (h : Lim l B j S) {m : ι → ℕ} (hm : ∀ᶠ n in l, m n ≤ p n) {a η : ℂ}
    (ha : Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) l (𝓝 a))
    (hη : Tendsto (fun n => Dm (B n) (m n)) l (𝓝 η)) :
    ToFun l (fun n x => PsiI (B n) (j n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x))) (fun x => a + η * x) := by
  intro R ε hε
  set R' := max R 0
  have hR' : 0 ≤ R' := le_max_right _ _
  have hq : 0 < ε / (3 * (R' + 1)) := by positivity
  have hq2 : 0 < ε / (3 * (‖η‖ + 1)) := by positivity
  filter_upwards [h.good R' _ hq2, hm, ha.eventually (ball_mem_nhds _ (show 0 < ε / 3 by positivity)),
    hη.eventually (ball_mem_nhds _ hq), hη.eventually (ball_mem_nhds _ one_pos)] with n g hn h1 h2 h3 x hx
  have h1 : ‖PsiI (B n) (j n) 0 (pt (B n) (m n)) - a‖ < ε / 3 := by rw [← dist_eq_norm]; exact h1
  have h2 : ‖Dm (B n) (m n) - η‖ < ε / (3 * (R' + 1)) := by rw [← dist_eq_norm]; exact h2
  have h3 : ‖Dm (B n) (m n) - η‖ < 1 := by rw [← dist_eq_norm]; exact h3
  have hxR : ‖x‖ ≤ R' := hx.trans (le_max_left _ _)
  have h4 := g.T_near (m n) hn x hxR
  have h5 : ‖Dm (B n) (m n)‖ ≤ ‖η‖ + 1 := by
    have := norm_add_le (Dm (B n) (m n) - η) η
    rw [sub_add_cancel] at this; linarith
  rw [partial_eq g.mult_ne g.ell_ne]
  have h6 : PsiI (B n) (j n) 0 (pt (B n) (m n)) + Dm (B n) (m n) * TT (B n) (j n) (m n) x - (a + η * x) =
      (PsiI (B n) (j n) 0 (pt (B n) (m n)) - a) + Dm (B n) (m n) * (TT (B n) (j n) (m n) x - x) +
        (Dm (B n) (m n) - η) * x := by ring
  rw [h6]
  have h7 : ‖Dm (B n) (m n) * (TT (B n) (j n) (m n) x - x)‖ ≤ ε / 3 := by
    rw [norm_mul]
    calc _ ≤ (‖η‖ + 1) * (ε / (3 * (‖η‖ + 1))) := by gcongr
      _ = ε / 3 := by field_simp
  have h8 : ‖(Dm (B n) (m n) - η) * x‖ ≤ ε / 3 := by
    rw [norm_mul]
    calc _ ≤ ε / (3 * (R' + 1)) * (R' + 1) := by gcongr; linarith
      _ = ε / 3 := by field_simp
  exact norm_add₃_le.trans (by linarith)

lemma ToFun.tendsto {F : ι → ℂ → ℂ} {g : ℂ → ℂ} (h : ToFun l F g) (hg : Continuous g) {x : ι → ℂ} {a : ℂ}
    (hx : Tendsto x l (𝓝 a)) : Tendsto (fun n => F n (x n)) l (𝓝 (g a)) := by
  have h1 : Tendsto (fun n => g (x n)) l (𝓝 (g a)) := (hg.tendsto a).comp hx
  have h2 : Tendsto (fun n => F n (x n) - g (x n)) l (𝓝 0) := by
    rw [Metric.tendsto_nhds]; intro ε hε
    filter_upwards [h (‖a‖ + 1) (ε / 2) (by positivity), hx.eventually (ball_mem_nhds a one_pos)] with n h3 h4
    have h4 : dist (x n) a < 1 := h4
    rw [dist_zero_right]
    refine (h3 _ ?_).trans_lt (by linarith)
    have := norm_add_le (x n - a) a
    rw [sub_add_cancel, ← dist_eq_norm] at this; linarith
  simpa using h2.add h1

/-- Along an ultrafilter the derivatives converge, and the limits have the algebraic structure `Sym`. -/
theorem Lim.sym {𝒰 : Ultrafilter ι} {S : Set ℂ} (h : Lim (𝒰 : Filter ι) B j S) :
    ∃ η : ℂ → ℂ, Sym S η ∧ ∀ a ∈ S, ∀ m : ι → ℕ, (∀ᶠ n in 𝒰, m n < p n) →
      Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) 𝒰 (𝓝 a) → Tendsto (fun n => Dm (B n) (m n)) 𝒰 (𝓝 (η a)) := by
  have h1 : ∀ a ∈ S, ∃ m : ι → ℕ, (∀ n, m n < p n) ∧
      Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) 𝒰 (𝓝 a) := fun a ha => h.exists_index ha
  choose! m hm hma using h1
  have hb : ∀ a, ∀ k : ι → ℕ, Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (k n))) 𝒰 (𝓝 a) →
      ∀ᶠ n in 𝒰, ‖PsiI (B n) (j n) 0 (pt (B n) (k n))‖ ≤ ‖a‖ + 1 := fun a k hk =>
    (hk.norm.eventually_lt_const (lt_add_one _)).mono fun n hn => hn.le
  have h2 : ∀ a ∈ S, ∃ η, Tendsto (fun n => Dm (B n) (m a n)) 𝒰 (𝓝 η) ∧ ‖η‖ = 1 := fun a ha => by
    have h3 := h.norm_Dm (m := m a) (Eventually.of_forall fun n => (hm a ha n).le) (hb a _ (hma a ha))
    obtain ⟨η, hη, -⟩ := exists_lim (𝒰 := 𝒰) (B := 2) (h3.eventually_le_const one_lt_two)
    exact ⟨η, hη, tendsto_nhds_unique hη.norm h3⟩
  choose! η hη hη1 using h2
  have hW : ∀ a ∈ S, ToFun 𝒰 (fun n x => PsiI (B n) (j n) 0 ((f (c n))^[m a n] (Psi (B n) (j n) 0 x)))
      (fun x => a + η a * x) := fun a ha =>
    h.toFun (Eventually.of_forall fun n => (hm a ha n).le) (hma a ha) (hη a ha)
  have hsum : ∀ a ∈ S, ∀ b ∈ S, Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m b n + m a n))) 𝒰 (𝓝 (a + η a * b)) :=
    fun a ha b hb => by
      refine ((hW a ha).tendsto (by fun_prop) (hma b hb)).congr' ?_
      filter_upwards [h.good 1 1 one_pos] with n g
      rw [Psi_PsiI _ g.mult_ne g.ell_ne, iter_pt]
  have hne : ∀ a ∈ S, η a ≠ 0 := fun a ha => norm_pos_iff.1 (by rw [hη1 a ha]; exact one_pos)
  refine ⟨η, ⟨h.zero_mem, h.one_mem, fun a ha b hb => h.sep ha hb, hη1, fun a ha b hb => ?_, fun a ha b hb => ?_,
    fun a ha b hb => ?_⟩, fun a ha k hk hka => ?_⟩
  · have := hsum b hb a ha
    simp only [add_comm (m a _)] at this
    exact tendsto_nhds_unique (hsum a ha b hb) this
  · exact h.conv.mem h.closed (Eventually.of_forall fun n => pt_mem_marks _ _ _ _) (hsum a ha b hb)
  · -- the point of the cycle that `f^{m(a)}` maps to `b_{m(b)}`
    have h3 : Tendsto (fun n => PsiI (B n) (j n) (m a n) (pt (B n) (m b n))) 𝒰 (𝓝 ((b - a) / η a)) := by
      refine (((hma b hb).sub (hma a ha)).div (hη a ha) (hne a ha)).congr' ?_
      filter_upwards [h.good 1 1 one_pos] with n g
      have h4 := Dm_ne (B n) g.mult_ne (m a n)
      have h5 := g.ell_ne
      rw [Pi.div_apply, PsiI_sub, lm_zero, PsiI, lm]; field_simp
    have h4 : ∀ ε > 0, ∀ᶠ n in 𝒰, ∃ x ∈ marks (B n) (j n) 0,
        ‖x - PsiI (B n) (j n) (m a n) (pt (B n) (m b n))‖ ≤ ε := fun ε hε => by
      filter_upwards [h.good (2 * (‖(b - a) / η a‖ + 1) + 3 * ε) ε hε,
        h3.norm.eventually_lt_const (lt_add_one _)] with n g h5
      obtain ⟨w, hw, -, -, h6⟩ := g.exists_mark hε (hm a ha n).le (pt_mem (B n) (m b n)) (by linarith)
      exact ⟨_, mem_image_of_mem _ hw, h6⟩
    rw [← h.closed.closure_eq, Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨n, ⟨x, hx, h5⟩, h6, h7⟩ := ((h4 (min (ε / 4) 1) (by positivity)).and ((h3.eventually (ball_mem_nhds _
      (show 0 < min (ε / 4) 1 by positivity))).and (h.conv (‖(b - a) / η a‖ + 2) (ε / 4) (by positivity)))).exists
    have h6 : dist (PsiI (B n) (j n) (m a n) (pt (B n) (m b n))) ((b - a) / η a) < min (ε / 4) 1 := h6
    rw [← dist_eq_norm] at h5
    have h8 := dist_triangle x (PsiI (B n) (j n) (m a n) (pt (B n) (m b n))) ((b - a) / η a)
    have h9 := min_le_left (ε / 4) 1
    have h10 := min_le_right (ε / 4) 1
    obtain ⟨y, hy, hxy⟩ := h7.1 x hx (by
      have := norm_add_le (x - (b - a) / η a) ((b - a) / η a)
      rw [sub_add_cancel, ← dist_eq_norm] at this; linarith)
    rw [← dist_eq_norm] at hxy
    refine ⟨y, hy, ?_⟩
    have := dist_triangle_left ((b - a) / η a) y x
    linarith
  · refine (hη a ha).congr' ?_
    have h3 := ((hma a ha).sub hka).norm
    rw [sub_self, norm_zero] at h3
    filter_upwards [h3.eventually_lt_const one_pos, hk, h.good 1 1 one_pos] with n h4 h5 g
    by_cases he : pt (B n) (m a n) = pt (B n) (k n)
    · rw [pt_inj (B n) (hm a ha n) h5 he]
    · exact absurd h4 (not_lt.2 ((h.closest n).marks g.ell_ne (pt_mem _ _) (pt_mem _ _) he))

end seq

end MLC.Ident
