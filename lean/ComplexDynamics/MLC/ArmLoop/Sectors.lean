/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Rays

@[expose] public section

/-! # ArmLoop, Sectors

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartN

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength

lemma log_le_two_sqrt' {x : ℝ} (hx : 0 ≤ x) : Real.log x ≤ 2 * √x := log_le_two_sqrt hx

/-- the choice of `K = C L`, `x₁ = L²` in Proposition 9.5(a), and of `p⋆` -/
lemma choice {C : ℝ} (hC : 1 ≤ C) : ∃ c₃ : ℝ, 1 ≤ c₃ ∧ ∀ L : ℝ, c₃ ≤ √L → 2 ≤ C * L ∧ 1 ≤ L ∧
    (⌈C * (Real.log (2 * (C * L)) + Real.log L)⌉₊ : ℝ) + 1 ≤ L ^ 2 ∧
      C * (1 + ⌈C * (Real.log (2 * (C * L)) + Real.log L)⌉₊ + √(C * L)) ≤ C * (1 + c₃ + C) * √L := by
  have hl : 0 ≤ Real.log (2 * C) := Real.log_nonneg (by linarith)
  refine ⟨C * Real.log (2 * C) + 4 * C + 3, by nlinarith [mul_nonneg (by linarith : 0 ≤ C) hl], fun L hL => ?_⟩
  set c₃ := C * Real.log (2 * C) + 4 * C + 3 with hc₃
  have hCl := mul_nonneg (by linarith : 0 ≤ C) hl
  set x := √L with hx
  have hx1 : 2 ≤ x := by linarith
  have hL0 : 0 < L := by by_contra! h; rw [hx, Real.sqrt_eq_zero_of_nonpos h] at hx1; linarith
  have hxL : x ^ 2 = L := Real.sq_sqrt hL0.le
  have hL4 : 4 ≤ L := by rw [← hxL]; nlinarith
  have h1 : Real.log L ≤ 2 * x := log_le_two_sqrt' hL0.le
  have h2 : Real.log (2 * (C * L)) = Real.log (2 * C) + Real.log L := by
    rw [← mul_assoc, Real.log_mul (by positivity) hL0.ne']
  have hlL : 0 ≤ Real.log L := Real.log_nonneg (by linarith)
  have h3 : (⌈C * (Real.log (2 * (C * L)) + Real.log L)⌉₊ : ℝ) + 2 ≤ c₃ * x := by
    have h4 := (Nat.ceil_lt_add_one (show 0 ≤ C * (Real.log (2 * (C * L)) + Real.log L) by rw [h2]; positivity)).le
    have h5 : C * (Real.log (2 * (C * L)) + Real.log L) ≤ C * (Real.log (2 * C) + 4 * x) :=
      mul_le_mul_of_nonneg_left (by rw [h2]; linarith) (by linarith)
    rw [hc₃]; nlinarith
  have h6 : √(C * L) ≤ C * x := by
    rw [Real.sqrt_mul (by linarith), ← hx]; gcongr
    rw [Real.sqrt_le_left (by linarith)]; nlinarith
  refine ⟨by nlinarith, by linarith, ?_, ?_⟩
  · have h7 : c₃ * x ≤ L ^ 2 := by
      have : c₃ * x ≤ x * x := by gcongr
      nlinarith
    linarith
  · have h8 : 1 + (⌈C * (Real.log (2 * (C * L)) + Real.log L)⌉₊ : ℝ) + √(C * L) ≤ (1 + c₃ + C) * x := by nlinarith
    calc _ ≤ C * ((1 + c₃ + C) * x) := by gcongr
      _ = _ := by ring

lemma exists_pstar (c : ℝ) : ∃ ps : ℝ, 1 ≤ ps ∧ ∀ p : ℝ, ps ≤ p → c ≤ √(Lp p) := by
  refine ⟨max 1 (Real.exp (c ^ 2)), le_max_left _ _, fun p hp => ?_⟩
  refine (le_abs_self c).trans (Real.abs_le_sqrt ?_)
  have h1 : 1 ≤ p := (le_max_left _ _).trans hp
  change c ^ 2 ≤ Real.log (10 * p)
  rw [Real.le_log_iff_exp_le (by linarith)]
  linarith [(le_max_right _ _).trans hp]

namespace Rays
variable {C p : ℝ}

lemma ray_Hr {s : ℝ} (hs : 0 ≤ s) (θ : ℝ) : (s + 2 * π * θ * I : ℂ) ∈ Hr := by
  have : (s + 2 * π * θ * I : ℂ).re = s := by
    rw [show (s + 2 * π * θ * I : ℂ) = s + ((2 * π * θ : ℝ) : ℂ) * I by push_cast; ring, add_re, ofReal_re, mul_I_re, ofReal_im]; ring
  rw [Hr, mem_ofPred_eq, this]; exact hs

lemma one_le_exp {y : ℂ} (hy : y ∈ Hr) : 1 ≤ ‖exp y‖ := by rw [norm_exp]; exact Real.one_le_exp hy

variable (G : Rays C p)

lemma ψ_W {z : ℂ} (hz : 1 ≤ ‖z‖) : G.ψ z ∈ G.Wᶜ := by
  rintro ⟨i, hi⟩
  exact G.ψ_J z hz i 0 (by simp) (by rw [G.β_zero, hi])

lemma ψ_exp_cont : ContinuousOn (fun y => G.ψ (exp y)) Hr := G.ψ_cont.comp (by fun_prop) fun _ hy => one_le_exp hy

variable {G}
lemma IsEnd.lt {φ ϑ s : ℝ} {u : ℂ} (h : G.IsEnd φ ϑ s u) (hs : 0 ≤ s) : ‖u‖ < 1 := by
  obtain ⟨B, -, h1, -, -, rfl⟩ := h; exact h1 _ (ray_Hr hs ϑ)
variable (G)

lemma A_ray (φ : ℝ) : (-(2 * π * φ * I) : ℂ) ∈ Hr ∧ exp (-(-(2 * π * φ * I) : ℂ)) = ex φ := by
  refine ⟨?_, by rw [neg_neg]; rfl⟩
  have := ray_Hr (le_refl (0 : ℝ)) (-φ)
  convert this using 1; push_cast; ring

/-- the lift of the exterior exists -/
lemma exists_B {φ ϑ : ℝ} (h : G.ψ (ex ϑ) = G.β 1 (ex φ)) : ∃ B : ℂ → ℂ, ContinuousOn B Hr ∧ (∀ y ∈ Hr, ‖B y‖ < 1) ∧
    (∀ y ∈ Hr, G.pr (B y) = G.ψ (exp y)) ∧ B (2 * π * ϑ * I) = G.A (-(2 * π * φ * I)) := by
  have h0 : (2 * π * ϑ * I : ℂ) ∈ Hr := by have := ray_Hr (le_refl (0 : ℝ)) ϑ; simpa using this
  refine G.pr_univ.lift_convex G.X_open Hr_convex G.ψ_exp_cont (fun y hy => G.ψ_W (one_le_exp hy)) h0 (G.A_lt (A_ray φ).1) ?_
  rw [G.A_pr (A_ray φ).1, (A_ray φ).2, ← h]; rfl

/-- **[Jas26b, Lemma 11.1].** -/
theorem lemma_11_1 (hC : 1 ≤ C) : ∃ K₃ ps : ℝ, 1 ≤ K₃ ∧ 1 ≤ ps ∧ ∀ p : ℝ, ps ≤ p → ∀ G : Rays C p, G.Input → ∀ φ ϑ : ℝ, G.IsPair 1 φ ϑ →
    φ ∈ Ioo (-(1 / 2) : ℝ) (1 / 2) → ∀ d : ℝ, 2 * G.n * Lp p ^ 2 ≤ d → ∀ u, G.IsEnd φ ϑ (2 ^ (-d)) u →
      dd 0 u ≤ Real.log G.D.k + K₃ * √(Lp p) ∧ ∃ t ∈ Icc (0 : ℝ) (Real.log 2), dd u (G.A t) ≤ K₃ * √(Lp p) := by
  obtain ⟨c₃, hc₃, hch⟩ := choice hC
  obtain ⟨K₂, hK₂, hnear⟩ := near_arm hC
  obtain ⟨ps, hps, hpL⟩ := exists_pstar c₃
  refine ⟨C * (1 + c₃ + C) + K₂, ps, by nlinarith, hps, fun p hp G hG φ ϑ hpair hφ d hd u hu => ?_⟩
  have hx := hpL p hp
  obtain ⟨h1, h2, h3, h4⟩ := hch _ hx
  have hx1 : 1 ≤ √(Lp p) := hc₃.trans hx
  have hn : (0 : ℝ) < G.n := by exact_mod_cast G.n_pos
  have hL2 : 1 ≤ Lp p ^ 2 := one_le_pow₀ h2
  have hdn : 2 * Lp p ^ 2 ≤ d / G.n := by rw [le_div_iff₀ hn]; linarith
  have hd' : G.n * (d / G.n) = d := mul_div_cancel₀ _ hn.ne'
  have hd0 : 0 ≤ d := le_trans (by positivity) hd
  have h5 := hG.prop_9_5a (C * Lp p) (Lp p ^ 2) (d / G.n) h1 (by positivity) (by linarith)
    (fun i φ ϑ hp d' h1 _ => hG.prop_10_7 i φ ϑ hp d' h1) φ ϑ hpair hφ d (by
      calc G.n * (Lp p ^ 2 + ⌈C * (Real.log (2 * (C * Lp p)) + Real.log (Lp p))⌉₊ + 1) ≤ G.n * (2 * Lp p ^ 2) := by gcongr; linarith
        _ ≤ d := by linarith) (by rw [hd']) u hu
  have h6 : dd 0 u ≤ Real.log G.D.k + C * (1 + c₃ + C) * √(Lp p) := h5.trans (by linarith)
  have hX : 0 ≤ C * (1 + c₃ + C) * √(Lp p) := by positivity
  have hu1 : ‖u‖ < 1 := hu.lt (by positivity)
  obtain ⟨t, ht, h7⟩ := hnear p G u _ hu1 hX h6 (hG.lemma_9_3a φ ϑ hpair hφ d hd0 u hu)
  have h8 : K₂ ≤ K₂ * √(Lp p) := le_mul_of_one_le_right (by linarith) hx1
  exact ⟨h6.trans (by rw [add_mul]; nlinarith), t, ht, h7.trans (by rw [add_mul]; linarith)⟩

/-! ### Sectors -/

/-- the external ray of angle `θ` with its landing point -/
def Ray (θ : ℝ) : Set ℂ := {z | ∃ s : ℝ, 0 ≤ s ∧ z = G.ψ (exp (s + 2 * π * θ * I))}

/-- **Sectors** (Section 11.3): the open domain bounded by the rays of angles `a < b` that contains the rays with angles between -/
noncomputable def Sec (a b : ℝ) : Set ℂ := connectedComponentIn (G.Ray a ∪ G.Ray b)ᶜ (G.ψ (exp ((1 : ℝ) + 2 * π * ((a + b) / 2 : ℝ) * I)))

/-- the rays of angles `a < b` are consecutive at the vertex of `D_v` -/
structure Cons (v : ℤ) (a b : ℝ) : Prop where
  lt : a < b
  lt' : b < a + 1
  land_a : G.ψ (ex a) = G.β v 1
  land_b : G.ψ (ex b) = G.β v 1
  no : ∀ θ ∈ Ioo a b, G.ψ (ex θ) ≠ G.β v 1

/-- The vertices, arms and rays: facts of plane topology, and Lemma 5.2. -/
structure Portrait : Prop where
  /-- ACCEPTED (Jordan curve theorem for the two rays): a ray or a landing point in a sector has its angle between the two angles -/
  sec_ray : ∀ v a b, G.Cons v a b → ∀ θ s : ℝ, 0 ≤ s → G.ψ (exp (s + 2 * π * θ * I)) ∈ G.Sec a b → ∃ θ' ∈ Ioo a b, ex θ' = ex θ
  /-- ACCEPTED (Schoenflies: a closed sector is homeomorphic to a closed half-plane, so it is simply connected) -/
  sec_log : ∀ v a b, G.Cons v a b → ∀ q ∉ G.Sec a b ∪ (G.Ray a ∪ G.Ray b), ∃ L : ℂ → ℂ, ContinuousOn L (G.Sec a b ∪ (G.Ray a ∪ G.Ray b)) ∧
    ∀ z ∈ G.Sec a b ∪ (G.Ray a ∪ G.Ray b), exp (L z) = z - q
  /-- ACCEPTED (plane topology: disjoint rays from the points of the Jordan curve `∂D₁` to `∞`, in the same cyclic order as the points) -/
  order : ∀ a b, G.Cons 1 a b → G.w 1 ∈ G.Sec a b → ∀ φ φ' θ θ' : ℝ, 0 < φ → φ < φ' → φ' < 1 → θ ∈ Ioo a b → θ' ∈ Ioo a b →
    G.ψ (ex θ) = G.β 1 (ex φ) → G.ψ (ex θ') = G.β 1 (ex φ') → θ < θ'
  /-- NEW, [Jas26b, Lemma 5.2(a)] (from [Mil00b]): the vertex of `D_v` is the only vertex on `∂D_v` … -/
  vertex_only : ∀ i v, ∀ b : ℂ, ‖b‖ ≤ 1 → G.β i b = G.β v 1 → b = 1
  /-- … at least two rays land at each vertex … -/
  two : ∀ v θ, G.ψ (ex θ) = G.β v 1 → ∃ θ' ∈ Ioo θ (θ + 1), G.ψ (ex θ') = G.β v 1
  /-- … and the arms and the rays alternate: each sector at a vertex contains exactly one of the arms there. -/
  arm_sec : ∀ v a b, G.Cons v a b → (∃ i, G.β i 1 = G.β v 1 ∧ G.w i ∈ G.Sec a b) ∧
    ∀ i j, G.β i 1 = G.β v 1 → G.β j 1 = G.β v 1 → G.w i ∈ G.Sec a b → G.w j ∈ G.Sec a b → G.w i = G.w j
  /-- NEW, [Jas26b, Lemma 5.2] (the vertices form a cycle; from the internal coordinates, Lemma 5.1(a)): `f` maps the vertex of `D_i` to that of
  `D_{i+1}` -/
  β_f : ∀ i, f G.c (G.β i 1) = G.β (i + 1) 1
  /-- NEW, [Jas26b, Lemma 5.2(b)] (from [Mil00b, Lemma 2.7 and Theorem 1.1]): `F` fixes the rays at the vertices -/
  fix : ∀ v θ, G.ψ (ex θ) = G.β v 1 → ∃ m : ℤ, (2 ^ G.n - 1) * θ = m

lemma ψ_iter (m : ℕ) {z : ℂ} (hz : 1 ≤ ‖z‖) : (f G.c)^[m] (G.ψ z) = G.ψ (z ^ 2 ^ m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih, ← G.ψ_f _ (by rw [norm_pow]; exact one_le_pow₀ hz), ← pow_mul, ← pow_succ]

lemma ψ_ne_of_lt {z y : ℂ} (hz : 1 < ‖z‖) (hy : ‖y‖ = 1) : G.ψ z ≠ G.ψ y := (G.ψ_out z hz).1 y hy

lemma exp_ray_norm (s θ : ℝ) : ‖exp (s + 2 * π * θ * I : ℂ)‖ = Real.exp s := by
  rw [exp_ray, norm_mul, norm_ex, mul_one, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]

lemma exp_ray_zero (θ : ℝ) : exp ((0 : ℝ) + 2 * π * θ * I : ℂ) = ex θ := by rw [ofReal_zero, zero_add]; rfl

/-- a point of a closed basin on a ray is the landing point -/
lemma basin_ray {i : ℤ} {b : ℂ} (hb : ‖b‖ ≤ 1) {θ : ℝ} (h : G.β i b ∈ G.Ray θ) : G.β i b = G.ψ (ex θ) := by
  obtain ⟨s, hs, h⟩ := h
  rcases eq_or_lt_of_le hs with h0 | h0
  · rw [h, ← h0, exp_ray_zero]
  · exact absurd h.symm ((G.ψ_out _ (by rw [exp_ray_norm]; exact Real.one_lt_exp_iff.2 h0)).2 i b hb)

lemma isPreconnected_closedBall_diff : IsPreconnected (closedBall (0 : ℂ) 1 \ {1}) := by
  refine (StarConvex.isPathConnected (a := (0 : ℂ)) ?_ (show (0 : ℂ) ∈ closedBall (0 : ℂ) 1 \ {1} by simp)).isConnected.isPreconnected
  intro x hx s t hs ht hst
  rw [smul_zero, zero_add]
  have hx' := mem_closedBall_zero_iff.1 hx.1
  have ht1 : t ≤ 1 := by linarith
  have hn : ‖t • x‖ = t * ‖x‖ := by rw [norm_smul, Real.norm_of_nonneg ht]
  refine ⟨mem_closedBall_zero_iff.2 (by rw [hn]; nlinarith [norm_nonneg x]), fun h => hx.2 ?_⟩
  have h1 : t • x = 1 := h
  rw [h1, norm_one] at hn
  have h2 : t = 1 := by nlinarith [norm_nonneg x]
  rw [h2, one_smul] at h1; exact h1

variable {G}

lemma Cons.basin_sec (hP : G.Portrait) {v : ℤ} {a b : ℝ} (hc : G.Cons v a b) {i : ℤ} (hi : G.w i ∈ G.Sec a b) {x : ℂ} (hx : ‖x‖ ≤ 1)
    (hne : x ≠ 1 ∨ G.β i 1 ≠ G.β v 1) : G.β i x ∈ G.Sec a b := by
  have key : ∀ S : Set ℂ, IsPreconnected S → S ⊆ closedBall 0 1 → (0 : ℂ) ∈ S → x ∈ S → (∀ y ∈ S, y ≠ 1 ∨ G.β i 1 ≠ G.β v 1) → G.β i x ∈ G.Sec a b := by
    intro S hS hSb h0 hxS hSn
    have h1 : IsPreconnected (G.β i '' S) := hS.image _ ((G.β_cont i).mono hSb)
    have h2 : G.β i '' S ⊆ (G.Ray a ∪ G.Ray b)ᶜ := by
      rintro _ ⟨y, hy, rfl⟩ hy'
      have hyn := mem_closedBall_zero_iff.1 (hSb hy)
      have h3 : G.β i y = G.β v 1 := by
        rcases hy' with h | h
        · rw [G.basin_ray hyn h, hc.land_a]
        · rw [G.basin_ray hyn h, hc.land_b]
      have h4 := hP.vertex_only i v y hyn h3
      rcases hSn y hy with h | h
      · exact h h4
      · exact h (by rw [h4] at h3; exact h3)
    have h3 : G.w i ∈ G.β i '' S := ⟨0, h0, G.β_zero i⟩
    have h4 := h1.subset_connectedComponentIn h3 h2 ⟨x, hxS, rfl⟩
    rw [Sec, connectedComponentIn_eq hi]; exact h4
  by_cases h : G.β i 1 = G.β v 1
  · have hx1 : x ≠ 1 := hne.resolve_right (fun h' => h' h)
    exact key _ isPreconnected_closedBall_diff sdiff_subset ⟨by simp, by simp⟩ ⟨mem_closedBall_zero_iff.2 hx, hx1⟩ fun y hy => Or.inl hy.2
  · exact key _ (convex_closedBall 0 1).isPreconnected subset_rfl (by simp) (mem_closedBall_zero_iff.2 hx) fun y _ => Or.inr h

/-- the rays that land on `∂D₁` off `α` lie in `S₁` -/
lemma Cons.inside (hP : G.Portrait) {a b : ℝ} (hc : G.Cons 1 a b) (h1 : G.w 1 ∈ G.Sec a b) {θ φ : ℝ} (h : G.ψ (ex θ) = G.β 1 (ex φ))
    (hφ : ex φ ≠ 1) : ∃ θ' ∈ Ioo a b, ex θ' = ex θ := by
  refine hP.sec_ray 1 a b hc θ 0 le_rfl ?_
  rw [exp_ray_zero, h]
  exact hc.basin_sec hP h1 (norm_ex φ).le (Or.inl hφ)

end Rays
end MLC.ArmLoop

end PartN
