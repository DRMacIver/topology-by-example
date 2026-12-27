/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Endpoints

@[expose] public section

/-! # ArmLoop, Caps

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartQ

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength

lemma ex_half : ex (1 / 2) = -1 := by
  rw [ex, show (2 * π * ((1 / 2 : ℝ) : ℂ) * I : ℂ) = π * I by push_cast; ring, exp_pi_mul_I]

namespace Rays
variable {C p : ℝ} {G : Rays C p}

lemma ψ_ray_tendsto (G : Rays C p) (θ : ℝ) :
    Tendsto (fun s : ℝ => G.ψ (exp (s + 2 * π * θ * I))) (𝓝[>] 0) (𝓝 (G.ψ (ex θ))) := by
  have h1 := G.ψ_exp_cont _ (ray0_Hr θ)
  have h2 : Tendsto (fun s : ℝ => (s + 2 * π * θ * I : ℂ)) (𝓝[>] 0) (𝓝[Hr] (2 * π * θ * I)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have h3 := ((show Continuous fun s : ℝ => (s + 2 * π * θ * I : ℂ) by fun_prop).tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      rw [ofReal_zero, zero_add] at h3; exact h3
    · filter_upwards [self_mem_nhdsWithin] with s hs using ray_Hr (le_of_lt hs) θ
  exact h1.tendsto.comp h2

lemma ψ_sq (G : Rays C p) {z : ℂ} (hz : 1 ≤ ‖z‖) : G.ψ z ^ 2 = G.ψ (z ^ 2) - G.c := by rw [G.ψ_f z hz, f]; ring

/-- `ψ` is odd -/
lemma ψ_neg (G : Rays C p) {z : ℂ} (hz : 1 ≤ ‖z‖) : G.ψ (-z) = -G.ψ z := by
  have key : ∀ z : ℂ, 1 < ‖z‖ → G.ψ (-z) = -G.ψ z := fun z hz => by
    have h1 := G.ψ_sq hz.le
    have h2 := G.ψ_sq (z := -z) (by rw [norm_neg]; exact hz.le)
    rw [neg_sq, ← h1] at h2
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h2 with h | h
    · have h3 := G.ψ_inj (show 1 < ‖-z‖ by rwa [norm_neg]) hz h
      have h4 : z = 0 := by linear_combination -h3 / 2
      rw [h4, norm_zero] at hz; linarith
    · exact h
  rcases eq_or_lt_of_le hz with h | h
  · obtain ⟨θ, rfl⟩ := exists_ex h.symm
    have e : ∀ s : ℝ, exp (s + 2 * π * (θ + 1 / 2 : ℝ) * I) = -exp (s + 2 * π * θ * I) := fun s => by
      rw [exp_ray, exp_ray, ex_add, ex_half]; ring
    have h1 := G.ψ_ray_tendsto (θ + 1 / 2)
    have h2 := (G.ψ_ray_tendsto θ).neg
    rw [ex_add, ex_half, mul_neg_one] at h1
    refine tendsto_nhds_unique h1 (h2.congr' ?_)
    filter_upwards [self_mem_nhdsWithin] with s hs
    rw [e, key]; rw [exp_ray_norm]; exact Real.one_lt_exp_iff.2 hs
  · exact key z h

/-- the points over the closed exterior are in the closed exterior -/
lemma ψ_root (G : Rays C p) (m : ℕ) : ∀ {x w : ℂ}, 1 ≤ ‖w‖ → (f G.c)^[m] x = G.ψ w → ∃ w' : ℂ, 1 ≤ ‖w'‖ ∧ w' ^ 2 ^ m = w ∧ x = G.ψ w' := by
  induction m with
  | zero => intro x w hw h; exact ⟨w, hw, by simp, h⟩
  | succ m ih =>
    intro x w hw h
    rw [Function.iterate_succ_apply] at h
    obtain ⟨w₁, h1, h2, h3⟩ := ih hw h
    obtain ⟨v, hv⟩ := IsAlgClosed.exists_pow_nat_eq w₁ two_pos
    have hv1 : 1 ≤ ‖v‖ := by
      rw [← hv, norm_pow] at h1; by_contra! hlt; nlinarith [norm_nonneg v]
    have h4 : x ^ 2 = G.ψ v ^ 2 := by rw [G.ψ_sq hv1, hv, ← h3, f]; ring
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h4 with h5 | h5
    · exact ⟨v, hv1, by rw [pow_succ', pow_mul, hv, h2], h5⟩
    · exact ⟨-v, by rwa [norm_neg], by rw [pow_succ', pow_mul, neg_sq, hv, h2], by rw [h5, G.ψ_neg hv1]⟩

lemma ray_ne {s s' θ θ' : ℝ} (hs : 0 < s) (hs' : 0 ≤ s') (h : ex θ ≠ ex θ') :
    G.ψ (exp (s + 2 * π * θ * I)) ≠ G.ψ (exp (s' + 2 * π * θ' * I)) := fun he => by
  have h1 : 1 < ‖exp (s + 2 * π * θ * I : ℂ)‖ := by rw [exp_ray_norm]; exact Real.one_lt_exp_iff.2 hs
  rcases eq_or_lt_of_le hs' with h0 | h0
  · rw [← h0, exp_ray_zero] at he; exact G.ψ_ne_of_lt h1 (norm_ex _) he
  · have h2 := G.ψ_inj h1 (show 1 < ‖exp (s' + 2 * π * θ' * I : ℂ)‖ by rw [exp_ray_norm]; exact Real.one_lt_exp_iff.2 h0) he
    have h3 := congrArg norm h2
    rw [exp_ray_norm, exp_ray_norm] at h3
    rw [exp_ray, exp_ray, h3] at h2
    exact h (mul_left_cancel₀ (by exact_mod_cast (Real.exp_pos s').ne') h2)

lemma ex_ne_of_mem {a θ : ℝ} (h1 : a < θ) (h2 : θ < a + 1) : ex θ ≠ ex a := fun h => by
  have : ex (θ - a) = 1 := by
    obtain ⟨m, hm⟩ := ex_eq.1 h; exact ex_eq_one.2 ⟨m, by linarith⟩
  exact ex_ne_one (by linarith) (by linarith) this

/-- the exterior part of a sector -/
lemma Cons.exterior {v : ℤ} {a b : ℝ} (hc : G.Cons v a b) {s θ : ℝ} (hs : 0 < s) (hθ : θ ∈ Ioo a b) : G.ψ (exp (s + 2 * π * θ * I)) ∈ G.Sec a b := by
  set E : Set (ℝ × ℝ) := Ioi 0 ×ˢ Ioo a b with hE
  have hEc : IsPreconnected E := ((convex_Ioi 0).prod (convex_Ioo a b)).isPreconnected
  have hcont : ContinuousOn (fun x : ℝ × ℝ => G.ψ (exp (x.1 + 2 * π * x.2 * I))) E :=
    G.ψ_exp_cont.comp (f := fun x : ℝ × ℝ => (x.1 + 2 * π * x.2 * I : ℂ)) (by fun_prop) fun x hx => ray_Hr (le_of_lt hx.1) x.2
  have h1 := hEc.image _ hcont
  have hm := hc.lt
  have hm' := hc.lt'
  refine h1.subset_connectedComponentIn ⟨((1 : ℝ), (a + b) / 2), ⟨show (0 : ℝ) < 1 from one_pos, show a < (a + b) / 2 by linarith, show (a + b) / 2 < b by linarith⟩, rfl⟩ ?_ ⟨(s, θ), ⟨hs, hθ⟩, rfl⟩
  rintro _ ⟨x, hx, rfl⟩ hcon
  have hx2 : a < x.2 ∧ x.2 < b := hx.2
  rcases hcon with ⟨s', hs', h⟩ | ⟨s', hs', h⟩
  · exact ray_ne hx.1 hs' (ex_ne_of_mem hx2.1 (by linarith)) h
  · exact ray_ne hx.1 hs' (fun h => ex_ne_of_mem hx2.2 (by linarith) h.symm) h

lemma N_pos (G : Rays C p) : (0 : ℝ) < 2 ^ G.n - 1 := by
  have : (1 : ℝ) < 2 ^ G.n := one_lt_pow₀ one_lt_two G.n_pos.ne'
  linarith

/-- the next ray at a vertex -/
lemma exists_cons (hP : G.Portrait) {v : ℤ} {θ₁ θ₂ : ℝ} (h1 : G.ψ (ex θ₁) = G.β v 1) (h2 : G.ψ (ex θ₂) = G.β v 1) (h : θ₁ < θ₂)
    (h' : θ₂ < θ₁ + 1) : ∃ b ≤ θ₂, G.Cons v θ₁ b := by
  classical
  have hN := G.N_pos
  set N : ℝ := 2 ^ G.n - 1 with hNd
  obtain ⟨m₁, hm₁⟩ := hP.fix v θ₁ h1
  have hint : ∀ θ, θ₁ < θ → G.ψ (ex θ) = G.β v 1 → ∃ m : ℕ, 0 < m ∧ θ = θ₁ + m / N := fun θ hθ hl => by
    obtain ⟨m, hm⟩ := hP.fix v θ hl
    have h3 : (0 : ℝ) < (m - m₁ : ℤ) := by push_cast; rw [← hm, ← hm₁, ← mul_sub]; exact mul_pos hN (by linarith)
    have h4 : 0 < m - m₁ := by exact_mod_cast h3
    refine ⟨(m - m₁).toNat, by omega, ?_⟩
    have h5 : (((m - m₁).toNat : ℤ) : ℝ) = m - m₁ := by rw [Int.toNat_of_nonneg h4.le]; push_cast; ring
    rw [Int.cast_natCast] at h5
    rw [h5, ← hm, ← hm₁]; field_simp; ring
  obtain ⟨m₂, hm₂, hθ₂⟩ := hint θ₂ h h2
  have hex : ∃ m : ℕ, 0 < m ∧ G.ψ (ex (θ₁ + m / N)) = G.β v 1 := ⟨m₂, hm₂, by rw [← hθ₂]; exact h2⟩
  obtain ⟨g1, g2⟩ := Nat.find_spec hex
  have g3 : θ₁ + (Nat.find hex : ℝ) / N ≤ θ₂ := by
    rw [hθ₂]; gcongr; exact_mod_cast Nat.find_min' hex ⟨hm₂, by rw [← hθ₂]; exact h2⟩
  refine ⟨_, g3, ?_, by linarith, h1, g2, fun θ hθ hl => ?_⟩
  · have : 0 < (Nat.find hex : ℝ) / N := div_pos (by exact_mod_cast g1) hN
    linarith
  · obtain ⟨m, hm, rfl⟩ := hint θ hθ.1 hl
    have h5 := hθ.2
    have h6 : (m : ℝ) < Nat.find hex := by
      have := (div_lt_div_iff_of_pos_right hN).1 (show (m : ℝ) / N < (Nat.find hex : ℝ) / N by linarith)
      exact this
    exact Nat.find_min hex (by exact_mod_cast h6) ⟨hm, hl⟩

/-- a sector of least width exists -/
lemma exists_least (hP : G.Portrait) : ∃ v a b, G.Cons v a b ∧ ∀ v' a' b', G.Cons v' a' b' → b - a ≤ b' - a' := by
  classical
  have hN := G.N_pos
  have hint : ∀ v a b, G.Cons v a b → ∃ m : ℕ, (2 ^ G.n - 1) * (b - a) = m := fun v a b hc => by
    obtain ⟨m₁, h1⟩ := hP.fix v a hc.land_a
    obtain ⟨m₂, h2⟩ := hP.fix v b hc.land_b
    have h3 : (0 : ℝ) < (m₂ - m₁ : ℤ) := by push_cast; rw [← h1, ← h2, ← mul_sub]; exact mul_pos hN (by linarith [hc.lt])
    have h4 : 0 < m₂ - m₁ := by exact_mod_cast h3
    refine ⟨(m₂ - m₁).toNat, ?_⟩
    have h5 : (((m₂ - m₁).toNat : ℤ) : ℝ) = m₂ - m₁ := by rw [Int.toNat_of_nonneg h4.le]; push_cast; ring
    rw [Int.cast_natCast] at h5
    rw [h5, mul_sub, h1, h2]
  have hex : ∃ m : ℕ, ∃ v a b, G.Cons v a b ∧ (2 ^ G.n - 1) * (b - a) = m := by
    obtain ⟨θ, h1⟩ := G.land 1 0
    rw [ex_zero] at h1
    obtain ⟨θ', h2, h3⟩ := hP.two 1 θ h1
    obtain ⟨b, -, hb⟩ := exists_cons hP h1 h3 h2.1 h2.2
    obtain ⟨m, hm⟩ := hint _ _ _ hb
    exact ⟨m, 1, θ, b, hb, hm⟩
  obtain ⟨v, a, b, hc, hm⟩ := Nat.find_spec hex
  refine ⟨v, a, b, hc, fun v' a' b' hc' => ?_⟩
  obtain ⟨m, hm'⟩ := hint _ _ _ hc'
  have h1 : (Nat.find hex : ℝ) ≤ m := by exact_mod_cast Nat.find_min' hex ⟨v', a', b', hc', hm'⟩
  rw [← hm, ← hm'] at h1
  exact le_of_mul_le_mul_left h1 hN

/-- a sector of least width contains no vertex -/
lemma Cons.no_vertex (hP : G.Portrait) {v : ℤ} {a b : ℝ} (hc : G.Cons v a b) (hmin : ∀ v' a' b', G.Cons v' a' b' → b - a ≤ b' - a') (i : ℤ) :
    G.β i 1 ∉ G.Sec a b := fun hi => by
  obtain ⟨θ, h1⟩ := G.land i 0
  rw [ex_zero] at h1
  obtain ⟨θ', h2, h3⟩ := hP.two i θ h1
  have hin : ∀ t, G.ψ (ex t) = G.β i 1 → ∃ t' ∈ Ioo a b, ex t' = ex t := fun t ht =>
    hP.sec_ray v a b hc t 0 le_rfl (by rw [exp_ray_zero, ht]; exact hi)
  obtain ⟨t₁, k1, k2⟩ := hin θ h1
  obtain ⟨t₂, k3, k4⟩ := hin θ' h3
  have hne : t₁ ≠ t₂ := fun h => ex_ne_of_mem h2.1 h2.2 (by rw [← k2, ← k4, h])
  have hb := hc.lt'
  have key : ∀ t t', t ∈ Ioo a b → t' ∈ Ioo a b → G.ψ (ex t) = G.β i 1 → G.ψ (ex t') = G.β i 1 → t < t' → False := fun t t' ht ht' hl hl' hlt => by
    obtain ⟨b', h5, h6⟩ := exists_cons hP hl hl' hlt (by linarith [ht.1, ht'.2])
    linarith [hmin _ _ _ h6, ht.1, ht'.2]
  rcases lt_or_gt_of_ne hne with h | h
  · exact key _ _ k1 k3 (by rw [k2, h1]) (by rw [k4, h3]) h
  · exact key _ _ k3 k1 (by rw [k4, h3]) (by rw [k2, h1]) h

/-- **the branch of `f⁻¹` halves the width** -/
lemma Cons.halve (hP : G.Portrait) {v : ℤ} {a b : ℝ} (hc : G.Cons v a b) {i : ℤ} (hi : G.β i 1 = G.β v 1)
    (hcS : G.c ∉ G.Sec a b ∪ (G.Ray a ∪ G.Ray b)) : ∃ δ : ℝ, G.ψ (ex (a / 2 + δ)) = G.β (i - 1) 1 ∧ G.ψ (ex (b / 2 + δ)) = G.β (i - 1) 1 := by
  obtain ⟨L, hL, hLe⟩ := hP.sec_log v a b hc _ hcS
  set K := G.Sec a b ∪ (G.Ray a ∪ G.Ray b) with hK
  have hsq : ∀ z ∈ K, exp (L z / 2) ^ 2 = z - G.c := fun z hz => by rw [← hLe z hz, ← exp_natCast_mul]; congr 1; push_cast; ring
  have hsc : ContinuousOn (fun z => exp (L z / 2)) K := (hL.div_const 2).cexp
  have hvK : G.β v 1 ∈ K := Or.inr (Or.inl ⟨0, le_rfl, by rw [exp_ray_zero, hc.land_a]⟩)
  -- the branch at the preceding vertex
  obtain ⟨S, hSc, hSq, hSv⟩ : ∃ S : ℂ → ℂ, ContinuousOn S K ∧ (∀ z ∈ K, S z ^ 2 = z - G.c) ∧ S (G.β v 1) = G.β (i - 1) 1 := by
    have h1 := hP.β_f (i - 1)
    rw [sub_add_cancel, hi, f] at h1
    have h2 : G.β (i - 1) 1 ^ 2 = exp (L (G.β v 1) / 2) ^ 2 := by rw [hsq _ hvK, ← h1]; ring
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h2 with h | h
    · exact ⟨_, hsc, hsq, h.symm⟩
    · exact ⟨_, hsc.neg, fun z hz => by rw [Pi.neg_apply, neg_sq]; exact hsq z hz, h.symm⟩
  set E : Set (ℝ × ℝ) := Ioi 0 ×ˢ Icc a b with hE
  have hEc : IsPreconnected E := ((convex_Ioi 0).prod (convex_Icc a b)).isPreconnected
  have hEK : ∀ x ∈ E, G.ψ (exp (x.1 + 2 * π * x.2 * I)) ∈ K := fun x hx => by
    have hx2 : a ≤ x.2 ∧ x.2 ≤ b := hx.2
    have hx1 : 0 < x.1 := hx.1
    rcases eq_or_lt_of_le hx2.1 with h | h
    · exact Or.inr (Or.inl ⟨x.1, hx1.le, by rw [h]⟩)
    rcases eq_or_lt_of_le hx2.2 with h' | h'
    · exact Or.inr (Or.inr ⟨x.1, hx1.le, by rw [h']⟩)
    · exact Or.inl (hc.exterior hx1 ⟨h, h'⟩)
  have hc1 : ContinuousOn (fun x : ℝ × ℝ => S (G.ψ (exp (x.1 + 2 * π * x.2 * I)))) E :=
    hSc.comp (G.ψ_exp_cont.comp (f := fun x : ℝ × ℝ => (x.1 + 2 * π * x.2 * I : ℂ)) (by fun_prop) fun x hx => ray_Hr (le_of_lt hx.1) x.2) hEK
  have e2 : ∀ x : ℝ × ℝ, ((x.1 / 2 : ℝ) + 2 * π * (x.2 / 2 : ℝ) * I : ℂ) = (x.1 + 2 * π * x.2 * I) / 2 := fun x => by push_cast; ring
  have hc2 : ContinuousOn (fun x : ℝ × ℝ => G.ψ (exp ((x.1 / 2 : ℝ) + 2 * π * (x.2 / 2 : ℝ) * I))) E :=
    G.ψ_exp_cont.comp (f := fun x : ℝ × ℝ => ((x.1 / 2 : ℝ) + 2 * π * (x.2 / 2 : ℝ) * I : ℂ)) (by fun_prop)
      fun x hx => ray_Hr (half_pos hx.1).le _
  have hsqE : ∀ x ∈ E, S (G.ψ (exp (x.1 + 2 * π * x.2 * I))) ^ 2 = G.ψ (exp ((x.1 / 2 : ℝ) + 2 * π * (x.2 / 2 : ℝ) * I)) ^ 2 := fun x hx => by
    rw [hSq _ (hEK x hx), G.ψ_sq (one_le_exp (ray_Hr (half_pos hx.1).le _)), e2, ← exp_natCast_mul]; congr 3; push_cast; ring
  have hsign := hEc.eq_or_eq_neg_of_sq_eq hc1 hc2 (fun x hx => hsqE x hx) (fun {x} hx h0 => by
    have h3 := hsqE x hx
    rw [h0, hSq _ (hEK x hx)] at h3
    refine hcS ?_
    have h4 : G.ψ (exp (x.1 + 2 * π * x.2 * I)) = G.c := by linear_combination h3
    rw [← h4]; exact hEK x hx)
  obtain ⟨δ, hδ⟩ : ∃ δ : ℝ, ∀ x ∈ E, S (G.ψ (exp (x.1 + 2 * π * x.2 * I))) = G.ψ (exp ((x.1 / 2 : ℝ) + 2 * π * (x.2 / 2 + δ : ℝ) * I)) := by
    rcases hsign with h | h
    · exact ⟨0, fun x hx => by rw [add_zero]; exact h hx⟩
    · refine ⟨1 / 2, fun x hx => ?_⟩
      have h3 : exp ((x.1 / 2 : ℝ) + 2 * π * (x.2 / 2 + 1 / 2 : ℝ) * I) = -exp ((x.1 / 2 : ℝ) + 2 * π * (x.2 / 2 : ℝ) * I) := by
        rw [exp_ray, exp_ray, ex_add, ex_half]; ring
      rw [h3, G.ψ_neg (one_le_exp (ray_Hr (half_pos hx.1).le _))]; exact h hx
  have hend : ∀ θ ∈ Icc a b, G.ψ (ex θ) = G.β v 1 → G.ψ (ex (θ / 2 + δ)) = G.β (i - 1) 1 := fun θ hθ hl => by
    have h1 : Tendsto (fun s : ℝ => S (G.ψ (exp (s + 2 * π * θ * I)))) (𝓝[>] 0) (𝓝 (S (G.β v 1))) := by
      refine (hSc _ hvK).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨hl ▸ G.ψ_ray_tendsto θ, ?_⟩)
      filter_upwards [self_mem_nhdsWithin] with s hs using hEK (s, θ) ⟨hs, hθ⟩
    have h2 : Tendsto (fun s : ℝ => s / 2) (𝓝[>] 0) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have := ((continuous_id.div_const (2 : ℝ)).tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0)); simpa using this
      · filter_upwards [self_mem_nhdsWithin] with s hs using half_pos (show 0 < s from hs)
    have h3 := (G.ψ_ray_tendsto (θ / 2 + δ)).comp h2
    rw [← hSv]
    refine tendsto_nhds_unique h3 (h1.congr' ?_)
    filter_upwards [self_mem_nhdsWithin] with s hs using hδ (s, θ) ⟨hs, hθ⟩
  exact ⟨δ, hend a ⟨le_rfl, hc.lt.le⟩ hc.land_a, hend b ⟨hc.lt.le, le_rfl⟩ hc.land_b⟩

lemma w_notin_ray (G : Rays C p) (i : ℤ) (θ : ℝ) : G.w i ∉ G.Ray θ := by
  rintro ⟨s, hs, h⟩
  exact G.ψ_W (one_le_exp (ray_Hr hs θ)) ⟨i, h⟩

/-- **the sector of least width is the critical value sector** -/
lemma Cons.least (hP : G.Portrait) {v : ℤ} {a b : ℝ} (hc : G.Cons v a b) (hmin : ∀ v' a' b', G.Cons v' a' b' → b - a ≤ b' - a') :
    G.β 1 1 = G.β v 1 ∧ G.w 1 ∈ G.Sec a b ∧ ∀ i, G.w i ∈ G.Sec a b → G.w i = G.w 1 := by
  obtain ⟨⟨i, h1, h2⟩, h3⟩ := hP.arm_sec v a b hc
  have hall : ∀ j, G.w j ∈ G.Sec a b → G.w j = G.w i := fun j hj => by
    refine h3 j i ?_ h1 hj h2
    by_contra hne
    exact hc.no_vertex hP hmin j (hc.basin_sec hP hj (by simp) (Or.inr hne))
  have hw : G.w 1 ∈ G.Sec a b := by
    by_contra hw
    obtain ⟨δ, k1, k2⟩ := hc.halve hP h1 (by
      rw [← G.w_one]; rintro (h | h | h)
      · exact hw h
      · exact G.w_notin_ray 1 a h
      · exact G.w_notin_ray 1 b h)
    have := hc.lt
    have := hc.lt'
    obtain ⟨b', h5, h6⟩ := exists_cons hP k1 k2 (by linarith) (by linarith)
    linarith [hmin _ _ _ h6]
  have hv : G.β 1 1 = G.β v 1 := by
    by_contra hne
    exact hc.no_vertex hP hmin 1 (hc.basin_sec hP hw (by simp) (Or.inr hne))
  exact ⟨hv, hw, fun j hj => (hall j hj).trans (hall 1 hw).symm⟩

/-- … and is unique, and has least width -/
lemma S₁_least (hP : G.Portrait) {a b : ℝ} (hc : G.Cons 1 a b) (hw : G.w 1 ∈ G.Sec a b) : ∀ v' a' b', G.Cons v' a' b' → b - a ≤ b' - a' := by
  obtain ⟨v, a₀, b₀, hc₀, hmin⟩ := exists_least hP
  obtain ⟨h1, h2, -⟩ := hc₀.least hP hmin
  have hc₁ : G.Cons 1 a₀ b₀ := ⟨hc₀.lt, hc₀.lt', by rw [h1]; exact hc₀.land_a, by rw [h1]; exact hc₀.land_b, by rw [h1]; exact hc₀.no⟩
  obtain ⟨t, ht, k1⟩ := exists_ref hP hc hw
  obtain ⟨t', ht', k2⟩ := hc₁.inside hP h2 k1 (ex_ne_one (by norm_num) (by norm_num))
  obtain ⟨m, hm⟩ := ex_eq.1 k2
  have hl : ∀ θ : ℝ, G.ψ (ex (θ + m)) = G.ψ (ex θ) := fun θ => by rw [ex_add, ex_int, mul_one]
  have hl' : ∀ θ : ℝ, G.ψ (ex (θ - m)) = G.ψ (ex θ) := fun θ => by rw [← hl (θ - m), sub_add_cancel]
  have e : b - a ≤ b₀ - a₀ := by
    have g1 : a₀ ≤ a + m := by
      by_contra! h
      exact hc.no (a₀ - m) ⟨by linarith, by linarith [ht'.1, ht.2]⟩ (by rw [hl']; exact hc₁.land_a)
    have g2 : b + m ≤ b₀ := by
      by_contra! h
      exact hc.no (b₀ - m) ⟨by linarith [ht'.2, ht.1], by linarith⟩ (by rw [hl']; exact hc₁.land_b)
    linarith
  exact fun v' a' b' h => e.trans (hmin v' a' b' h)

/-- `P₀ = S₁ ∩ {G_c < 1}`; the points with `G_c ≥ 1` are the points `ψ z`, `|z| ≥ e` -/
noncomputable def P₀ (G : Rays C p) (a b : ℝ) : Set ℂ := G.Sec a b \ G.ψ '' {z | Real.exp 1 ≤ ‖z‖}

/-- **`P₀` is a Jordan domain**, and its boundary consists of the arcs of the rays of angles `a, b` up to height `1` and of the cap. ACCEPTED:
these arcs form a Jordan curve; the Riemann map of the inside extends to the closed disk (Riemann, Carathéodory). This is the first claim of
[Jas26b, Lemma 11.4], for which the paper gives no argument.
PROVED where used (`OuterB.exists_isCap`); the labels give the origin. -/
structure IsCap (G : Rays C p) (a b : ℝ) (g : ℂ → ℂ) : Prop where
  cont : ContinuousOn g (closedBall 0 1)
  inj : InjOn g (closedBall 0 1)
  diff : DifferentiableOn ℂ g (ball 0 1)
  zero : g 0 = G.w 1
  ball : g '' ball 0 1 = G.P₀ a b
  sphere : g '' sphere 0 1 = {z | ∃ s ∈ Icc (0 : ℝ) 1, ∃ θ ∈ Icc a b, (θ = a ∨ θ = b ∨ s = 1) ∧ z = G.ψ (exp (s + 2 * π * θ * I))}

/-- **[Jas26b, Lemma 11.4].** `D₁ ⊂ P₀`, and `w₁` is the only point of `W` in `P₀`; that `P₀` is a Jordan domain is `IsCap`. -/
theorem lemma_11_4 (hP : G.Portrait) {a b : ℝ} (hc : G.Cons 1 a b) (hw : G.w 1 ∈ G.Sec a b) :
    G.β 1 '' ball 0 1 ⊆ G.P₀ a b ∧ G.W ∩ G.P₀ a b = {G.w 1} := by
  have h1 : G.β 1 '' ball 0 1 ⊆ G.P₀ a b := by
    rintro _ ⟨x, hx, rfl⟩
    have hx1 := mem_ball_zero_iff.1 hx
    refine ⟨hc.basin_sec hP hw hx1.le (Or.inl fun h => by rw [h, norm_one] at hx1; exact lt_irrefl _ hx1), ?_⟩
    rintro ⟨z, hz, h⟩
    exact G.ψ_J z ((Real.one_le_exp zero_le_one).trans hz) 1 x hx1 h
  refine ⟨h1, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact (hc.least hP (S₁_least hP hc hw)).2.2 i hi.1
  · rintro _ rfl
    exact ⟨⟨1, rfl⟩, h1 ⟨0, by simp, G.β_zero 1⟩⟩

end Rays
end MLC.ArmLoop

end PartQ
