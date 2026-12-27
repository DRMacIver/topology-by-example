/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Costs

@[expose] public section

/-! # CriticalOrbit, Transport

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal
open MLC.Cusp (CuspChart Uniformization Cycle Moduli Added orb spacing rad cost pre)

/-! ## 8. Transport along `B`; Corollary 4.2 and Lemma 4.3 -/

/-- Transport along `B`: Lemma 2.5 for `E = B`, `V = {c}`. -/
structure Tr (c : ℂ) (p : ℕ) (b : ℕ → ℂ) (ρ₀ C : ℝ) : Prop where
  fwd : ∀ i, ∀ l ≤ p, ∀ h ≤ ρ₀, ∀ z, ‖z - b i‖ < h * spacing (orb p b) (b i) →
    ‖(fun z => z ^ 2 + c)^[l] z - b (i + l)‖ < C * h * spacing (orb p b) (b (i + l))
  third : ∀ i l, 1 ≤ l → l ≤ p → ∀ z, ‖z - b i‖ < ρ₀ * spacing (orb p b) (b i) →
    ‖(fun z => z ^ 2 + c)^[l] z - b (i + l)‖ < spacing (orb p b) (b (i + l)) / 3
  inj : ∀ i l, 1 ≤ l → l ≤ p → InjOn (fun z => z ^ 2 + c)^[l] (ball (b i) (ρ₀ * spacing (orb p b) (b i)))
  bwd : ∀ i l, 1 ≤ l → l ≤ p → ∀ h ≤ ρ₀, ∀ w, ‖w - b (i + l)‖ < h * spacing (orb p b) (b (i + l)) →
    ∃ z, (fun z => z ^ 2 + c)^[l] z = w ∧ ‖z - b i‖ < C * h * spacing (orb p b) (b i)

lemma spos {c : ℂ} {p : ℕ} {b : ℕ → ℂ} (hC : Cycle c p b) (hp : 2 ≤ p) (i : ℕ) : 0 < spacing (orb p b) (b i) :=
  Cusp.spacing_pos (orb p b).finite_toSet (Cusp.orb_nontrivial hC hp) _

lemma mem_orb_iff {c : ℂ} {p : ℕ} {b : ℕ → ℂ} (hC : Cycle c p b) {x : ℂ} : x ∈ orb p b ↔ ∃ i, x = b i :=
  ⟨fun h => by obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 h; exact ⟨i, rfl⟩, fun ⟨i, h⟩ => h ▸ Cusp.mem_orb hC⟩

/-- **Transport along `B`**, with constants that depend on `K` only. -/
theorem transport (hU : Uniformization) (K : ℝ) : ∃ ρ₀ C : ℝ, 0 < ρ₀ ∧ ρ₀ < 1 / 3 ∧ 1 ≤ C ∧
    ∀ (δ ε : ℝ) (c : ℂ) (p : ℕ) (b : ℕ → ℂ), ε ≤ 1 / 2 → Hyp δ K ε c p b → Tr c p b ρ₀ C := by
  obtain ⟨S, hS0, hS⟩ := transport_cost hU K
  obtain ⟨ρ₀, C, h1, h2, h3, H⟩ := Cusp.lemma_2_5 hU hS0
  refine ⟨ρ₀, C, h1, h2, h3, fun δ ε c p b hε h => ?_⟩
  obtain ⟨r', hr, -⟩ := h.mod
  have hC := h.cyc
  have hA := added_c hC h.two hr
  have hch : ∀ e, ∃ q, e ∈ orb p b → CuspChart (orb p b : Set ℂ) e q := fun e => by
    by_cases he : e ∈ orb p b
    · obtain ⟨q, hq⟩ := hU.chart _ hA.fin hA.nontriv e he; exact ⟨q, fun _ => hq⟩
    · exact ⟨id, fun h => absurd h he⟩
  choose pr hpr using hch
  have H1 := H c p b (orb p b) {c} pr hC hr.ne hA (fun i => hpr _ (Cusp.mem_orb hC)) (hS δ ε c p b hε h)
  have hs := spos hC h.two
  have key : ∀ {i j : ℕ} {q g : ℂ → ℂ}, Cusp.Compar (orb p b : Set ℂ) (b i) (b j) q ρ₀ C g → ∀ t ≤ ρ₀, ∀ z,
      ‖z - b i‖ < t * spacing (orb p b) (b i) → ‖g z - b j‖ < C * t * spacing (orb p b) (b j) := by
    intro i j q g hg t ht z hz
    have h4 := (hg.bound z (by rw [mem_ball, dist_eq_norm]; exact hz.trans_le (by have := hs i; gcongr))).2
    have h5 : ‖z - b i‖ / spacing (orb p b) (b i) < t := by rwa [div_lt_iff₀ (hs i)]
    rw [div_le_iff₀ (hs j)] at h4
    refine h4.trans_lt ?_
    have := hs j
    gcongr
  refine ⟨fun i l hl t ht z hz => ?_, fun i l h0 hl z hz => ?_, fun i l h0 hl => (H1 i l h0 hl).1.inj, fun i l h0 hl t ht w hw => ?_⟩
  · rcases Nat.eq_zero_or_pos l with rfl | h0
    · refine hz.trans_le ?_
      have h4 : 0 < t := pos_of_mul_pos_left ((norm_nonneg _).trans_lt hz) (hs i).le
      have := hs i
      simp only [add_zero]; gcongr; nlinarith
    · exact key (H1 i l h0 hl).1 t ht z hz
  · have := (H1 i l h0 hl).1.maps' (by rw [mem_ball, dist_eq_norm]; exact hz)
    rwa [mem_ball, dist_eq_norm] at this
  · obtain ⟨-, Ψ, h4, -, h5⟩ := H1 i l h0 hl
    exact ⟨Ψ w, h5 w (by rw [mem_ball, dist_eq_norm]; exact hw.trans_le (by have := hs (i + l); gcongr)), key h4 t ht w hw⟩

section
variable {c : ℂ} {p : ℕ} {b : ℕ → ℂ} {δ K ε : ℝ}

lemma Hyp.mono {ε' : ℝ} (h : Hyp δ K ε c p b) (hε : ε ≤ ε') : Hyp δ K ε' c p b :=
  ⟨h.cyc, h.two, h.mod, h.near.trans_le hε, h.away⟩

lemma Hyp.r_pos (h : Hyp δ K ε c p b) : 0 < ‖b 0‖ := by
  obtain ⟨r', hr, -⟩ := h.mod; exact norm_pos_iff.2 hr.pos

lemma Hyp.low (h : Hyp δ K ε c p b) (i : ℕ) : ‖b 0‖ ≤ ‖b i‖ := by
  obtain ⟨r', hr, -⟩ := h.mod; exact hr.low i

lemma Hyp.one_le (h : Hyp δ K ε c p b) : 1 ≤ K := by
  obtain ⟨r', hr, hK⟩ := h.mod
  obtain ⟨j, -, -, hj⟩ := hr.mem
  have h1 := (hr.low j).trans (hj.le.trans hK)
  have := h.r_pos
  by_contra hcon; push Not at hcon; nlinarith

/-- (4.1). -/
lemma Hyp.spacing_le (h : Hyp δ K ε c p b) (i : ℕ) : spacing (orb p b) (b i) ≤ (1 + K) * ‖b i‖ := by
  obtain ⟨r', hr, hK⟩ := h.mod
  have hC := h.cyc
  have h1 := h.one_le
  by_cases hi : b i = b 0
  · obtain ⟨j, h0, hj, hj'⟩ := hr.mem
    have h2 := Cusp.spacing_le (E := (orb p b : Set ℂ)) (e := b i) (x := b j) (Cusp.mem_orb hC) (by
      rw [hi]; simpa using ne_of_lt hC 0 h0 hj)
    have h3 := norm_sub_le (b j) (b i)
    rw [hi] at h2 h3 ⊢
    nlinarith
  · have h2 := Cusp.spacing_le (E := (orb p b : Set ℂ)) (e := b i) (x := b 0) (Cusp.mem_orb hC) (Ne.symm hi)
    have h3 := norm_sub_le (b 0) (b i)
    have := hr.low i
    nlinarith [norm_nonneg (b i)]

/-- `dist(c, B) = r ^ 2`. -/
lemma Hyp.dist_c (h : Hyp δ K ε c p b) (i : ℕ) : ‖b 0‖ ^ 2 ≤ ‖c - b i‖ := by
  obtain ⟨r', hr, -⟩ := h.mod
  obtain ⟨-, -, h1, h2, -⟩ := Cusp.lemma_2_4_b_sets h.cyc hr
  rw [← h1]; exact h2 _ (Cusp.mem_orb h.cyc)

/-- Two points of the cycle within a third of their spacings are equal. -/
lemma eq_of_near (hC : Cycle c p b) {i j : ℕ} (h : ‖b j - b i‖ < spacing (orb p b) (b i)) : b j = b i := by
  by_contra hne
  exact absurd (Cusp.spacing_le (E := (orb p b : Set ℂ)) (e := b i) (Cusp.mem_orb hC) hne) (not_le.2 h)

/-- If `x` is close to the critical point then `c` is not seen from the cycle in a set that contains `P x` (this is
the use of Lemma 3.3 in the proofs of 4.2 and 4.3). -/
lemma not_seen (h : Hyp δ K ε c p b) {cl a α : ℝ} (hcl : 0 < cl) {E : Set ℂ}
    (H : ∀ e ∈ E, ∀ q, CuspChart E e q → ∀ t : ℂ, ‖t‖ ≤ a → ∀ e' ∈ E, e' ≠ e → cl * ‖e - e'‖ ≤ ‖q t - e'‖)
    (hα : α ^ 2 * (1 + cl) < cl) {x : ℂ} (hx : ‖x‖ < α * ‖b 0‖) (hxE : x ^ 2 + c ∈ E) {i : ℕ}
    (hi : b i ∈ E) {q : ℂ → ℂ} (hq : CuspChart E (b i) q) {t : ℂ} (ht : ‖t‖ ≤ a) (hqt : q t = c) : False := by
  have hr := h.r_pos
  have h1 : ‖c - (x ^ 2 + c)‖ = ‖x‖ ^ 2 := by rw [← norm_pow, ← norm_neg]; congr 1; ring
  have h2 : ‖x‖ ^ 2 < α ^ 2 * ‖b 0‖ ^ 2 := by rw [← mul_pow]; gcongr
  have h3 := h.dist_c i
  have hα1 : α ^ 2 < 1 := by by_contra hcon; push Not at hcon; nlinarith
  have h4 : ‖c - b i‖ ≤ ‖x‖ ^ 2 + ‖b i - (x ^ 2 + c)‖ := by
    rw [← h1]
    have := norm_sub_le_norm_sub_add_norm_sub c (x ^ 2 + c) (b i)
    rwa [norm_sub_rev (x ^ 2 + c)] at this
  have hr2 : 0 < ‖b 0‖ ^ 2 := by positivity
  have hne : x ^ 2 + c ≠ b i := fun h5 => by
    rw [h5] at h1; rw [h1] at h3; nlinarith
  have h5 := H _ hi q hq t ht _ hxE hne
  rw [hqt, h1] at h5
  nlinarith

end

/-- A constant `α` with `α ^ 2 (1 + c) < c`. -/
lemma exists_alpha {cl m : ℝ} (hcl : 0 < cl) (hm : 0 < m) : ∃ α, 0 < α ∧ α ≤ m ∧ α ^ 2 * (1 + cl) < cl := by
  have h1 : 0 < cl / (2 * (1 + cl)) := by positivity
  have h2 : cl / (2 * (1 + cl)) < 1 := by rw [div_lt_one (by positivity)]; linarith
  refine ⟨min m (cl / (2 * (1 + cl))), lt_min hm h1, min_le_left _ _, ?_⟩
  have h3 := min_le_right m (cl / (2 * (1 + cl)))
  have h4 := lt_min hm h1
  calc _ ≤ (cl / (2 * (1 + cl))) * 1 * (1 + cl) := by rw [sq]; gcongr; exact h3.trans h2.le
    _ = cl / 2 := by field_simp
    _ < cl := by linarith

/-- **Corollary 4.2** (`d = 2`): the other cycles of period at most `p` do not come close to the critical point. -/
theorem cor_4_2 (hU : Uniformization) (hS : Near.Schottky) {δ : ℝ} (hδ : 0 < δ) (K : ℝ) :
    ∃ ε > 0, ∃ α > 0, ∀ (c : ℂ) (p : ℕ) (b : ℕ → ℂ), Hyp δ K ε c p b → ∀ (q : ℕ) (w : ℕ → ℂ), Cycle c q w → q ≤ p →
      orb q w ≠ orb p b → ∀ i, α * ‖b 0‖ ≤ ‖w i‖ := by
  obtain ⟨ρ₀, C, hρ0, hρ1, hC1, hT⟩ := transport hU K
  obtain ⟨Cu, cl, hc1, hc2⟩ := exists_const hU
  set K' := max K 1 with hK'
  have hK'1 : 1 ≤ K' := le_max_right _ _
  set h := min ρ₀ (1 / (2 * C * (1 + K'))) with hh
  have hh0 : 0 < h := lt_min hρ0 (by positivity)
  obtain ⟨ε, hε, θ, hθ, H⟩ := prop_4_1 hU hS hδ K hh0
  have hθ1 : 1 - θ < 1 := by linarith
  obtain ⟨α, hα0, hα1, hα2⟩ := exists_alpha (hc1 _ hθ1).2 (show (0 : ℝ) < 1 / 2 by norm_num)
  refine ⟨min ε (1 / 2), lt_min hε (by norm_num), α, hα0, fun c p b hyp q w hw hq hne m => ?_⟩
  by_contra hcon
  push Not at hcon
  have hC := hyp.cyc
  have hp := hyp.two
  have hTr := hT δ _ c p b (min_le_right _ _) hyp
  have hr := hyp.r_pos
  have hs := spos hC hp
  -- the two cycles are disjoint
  have hdisj : Disjoint (orb p b) (orb q w) := by
    rw [Finset.disjoint_left]
    intro x hx hx'
    obtain ⟨i, rfl⟩ := (mem_orb_iff hC).1 hx
    obtain ⟨j, hj⟩ := (mem_orb_iff hw).1 hx'
    have h1 : ∀ l, b (i + l) = w (j + l) := fun l => by rw [← iter hC, ← iter hw, hj]
    refine hne (Finset.Subset.antisymm (fun y hy => ?_) fun y hy => ?_)
    · obtain ⟨k, rfl⟩ := (mem_orb_iff hw).1 hy
      obtain ⟨l, -, hl⟩ := reach hw j k
      rw [← hl, ← h1]; exact Cusp.mem_orb hC
    · obtain ⟨k, rfl⟩ := (mem_orb_iff hC).1 hy
      obtain ⟨l, -, hl⟩ := reach hC i k
      rw [← hl, h1]; exact Cusp.mem_orb hw
  -- separation
  have hsep : ∃ i, ∀ x ∈ orb q w, h * spacing (orb p b) (b i) ≤ ‖x - b i‖ := by
    refine ⟨0, fun x hx => ?_⟩
    by_contra hlt
    push Not at hlt
    obtain ⟨a, rfl⟩ := (mem_orb_iff hw).1 hx
    obtain ⟨l, hl, hl'⟩ := reach hw a m
    have h1 := hTr.fwd 0 l (hl.le.trans hq) h (min_le_left _ _) _ hlt
    rw [iter hw, hl', zero_add] at h1
    have h2 := hyp.spacing_le l
    have h3 : C * h ≤ 1 / (2 * (1 + K')) := by
      calc _ ≤ C * (1 / (2 * C * (1 + K'))) := by gcongr; exact min_le_right _ _
        _ = _ := by field_simp
    have h4 : C * h * spacing (orb p b) (b l) ≤ ‖b l‖ / 2 := by
      calc _ ≤ 1 / (2 * (1 + K')) * ((1 + K') * ‖b l‖) := by
            have := hs l
            gcongr
            exact h2.trans (by gcongr; exact le_max_left _ _)
        _ = _ := by field_simp
    have h5 := norm_sub_norm_le (b l) (w m)
    rw [norm_sub_rev] at h5
    have h6 := hyp.low l
    nlinarith
  have himg : ∀ x ∈ orb p b ∪ orb q w, x ^ 2 + c ∈ insert c ((orb p b ∪ orb q w : Finset ℂ) : Set ℂ) := fun x hx => by
    refine mem_insert_of_mem _ ?_
    rcases Finset.mem_union.1 hx with h2 | h2
    · obtain ⟨i, rfl⟩ := (mem_orb_iff hC).1 h2
      rw [← hC.step]; exact Finset.mem_union_left _ (Cusp.mem_orb hC)
    · obtain ⟨i, rfl⟩ := (mem_orb_iff hw).1 h2
      rw [← hw.step]; exact Finset.mem_union_right _ (Cusp.mem_orb hw)
  obtain ⟨-, e, he, h1⟩ := H c p b (hyp.mono (min_le_left _ _)) (orb q w) hdisj
    (Finset.card_image_le.trans (by simpa using hq)) hsep c himg (mem_insert _ _)
  · obtain ⟨i, rfl⟩ := (mem_orb_iff hC).1 he
    have hE' := (Cusp.orb_nontrivial hC hp).mono (show (orb p b : Set ℂ) ⊆ (orb p b ∪ orb q w : Finset ℂ) by
      exact_mod_cast Finset.subset_union_left)
    have hE := (orb p b ∪ orb q w).finite_toSet
    have hi : b i ∈ ((orb p b ∪ orb q w : Finset ℂ) : Set ℂ) := Finset.mem_union_left _ he
    obtain ⟨g, hg⟩ := hU.chart _ hE hE' _ hi
    obtain ⟨t, ht, hgt⟩ := h1 g hg
    refine not_seen hyp (hc1 _ hθ1).2 (fun e he q hq t ht => (hc2 _ hθ1 _ hE hE' e he q hq t ht).2) hα2 hcon ?_ hi hg ht hgt
    rw [← hw.step]; exact Finset.mem_union_right _ (Cusp.mem_orb hw)

/-- **Lemma 4.3(a)** (`d = 2`). -/
theorem lemma_4_3_a (hU : Uniformization) (hS : Near.Schottky) {δ : ℝ} (hδ : 0 < δ) (K : ℝ) :
    ∃ ε > 0, ∃ α > 0, ∀ (c : ℂ) (p : ℕ) (b : ℕ → ℂ), Hyp δ K ε c p b → ∀ x : ℂ, ‖x‖ < α * ‖b 0‖ →
      ∀ l ≤ p, (fun z => z ^ 2 + c)^[l] x ∉ orb p b := by
  obtain ⟨ρ₀, C, hρ0, hρ1, hC1, hT⟩ := transport hU K
  obtain ⟨Cu, cl, hc1, hc2⟩ := exists_const hU
  obtain ⟨ε, hε, θ, hθ, H⟩ := prop_4_1 hU hS hδ K hρ0
  have hθ1 : 1 - θ < 1 := by linarith
  obtain ⟨α, hα0, hα1, hα2⟩ := exists_alpha (hc1 _ hθ1).2 (show (0 : ℝ) < 1 / 2 by norm_num)
  refine ⟨min ε (1 / 2), lt_min hε (by norm_num), α, hα0, fun c p b hyp x hx j => ?_⟩
  have hC := hyp.cyc
  have hp := hyp.two
  have hTr := hT δ _ c p b (min_le_right _ _) hyp
  have hr := hyp.r_pos
  have hs := spos hC hp
  induction j using Nat.strong_induction_on with
  | _ j ih =>
  intro hj hmem
  obtain ⟨m, hm⟩ := (mem_orb_iff hC).1 hmem
  have hxr : ‖x‖ < ‖b 0‖ := by nlinarith
  rcases Nat.lt_or_ge j 2 with hj2 | hj2
  · interval_cases j
    · have := hyp.low m
      rw [Function.iterate_zero_apply] at hm
      rw [hm] at hxr; linarith
    · rw [Function.iterate_one] at hm
      have h1 := hyp.dist_c m
      rw [← hm, show c - (x ^ 2 + c) = -(x ^ 2) by ring, norm_neg, norm_pow] at h1
      have : ‖x‖ ^ 2 < ‖b 0‖ ^ 2 := by gcongr
      linarith
  set T : Finset ℂ := (Finset.range j).image fun l => (fun z => z ^ 2 + c)^[l] x with hTdef
  have hTm : ∀ l < j, (fun z => z ^ 2 + c)^[l] x ∈ T := fun l hl => Finset.mem_image.2 ⟨l, Finset.mem_range.2 hl, rfl⟩
  have hTm' : ∀ y ∈ T, ∃ l < j, y = (fun z => z ^ 2 + c)^[l] x := fun y hy => by
    obtain ⟨l, hl, rfl⟩ := Finset.mem_image.1 hy; exact ⟨l, Finset.mem_range.1 hl, rfl⟩
  have hdisj : Disjoint (orb p b) T := by
    rw [Finset.disjoint_right]
    intro y hy
    obtain ⟨l, hl, rfl⟩ := hTm' y hy
    exact ih l hl (by omega)
  have hsep : ∃ i, ∀ y ∈ T, ρ₀ * spacing (orb p b) (b i) ≤ ‖y - b i‖ := by
    refine ⟨0, fun y hy => ?_⟩
    by_contra hlt
    push Not at hlt
    obtain ⟨l, hl, rfl⟩ := hTm' y hy
    have h1 := hTr.third 0 (j - l) (by omega) (by omega) _ hlt
    have h2 : (fun z => z ^ 2 + c)^[j - l] ((fun z => z ^ 2 + c)^[l] x) = b m := by
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel hl.le, hm]
    rw [h2] at h1
    have h3 := eq_of_near hC (h1.trans (by linarith [hs (0 + (j - l))]))
    have h4 := hTr.inj 0 (j - l) (by omega) (by omega) (by rw [mem_ball, dist_eq_norm]; exact hlt)
      (mem_ball_self (mul_pos hρ0 (hs 0))) (by rw [h2, iter hC, h3])
    exact ih l hl (by omega) (h4 ▸ Cusp.mem_orb hC)
  have himg : ∀ y ∈ orb p b ∪ T, y ^ 2 + c ∈ insert c ((orb p b ∪ T : Finset ℂ) : Set ℂ) := fun y hy => by
    refine mem_insert_of_mem _ ?_
    rcases Finset.mem_union.1 hy with h2 | h2
    · obtain ⟨i, rfl⟩ := (mem_orb_iff hC).1 h2
      rw [← hC.step]; exact Finset.mem_union_left _ (Cusp.mem_orb hC)
    · obtain ⟨l, hl, rfl⟩ := hTm' y h2
      have h3 : ((fun z => z ^ 2 + c)^[l] x) ^ 2 + c = (fun z => z ^ 2 + c)^[l + 1] x := by
        rw [Function.iterate_succ_apply']
      rw [h3]
      rcases Nat.lt_or_ge (l + 1) j with h4 | h4
      · exact Finset.mem_union_right _ (hTm _ h4)
      · rw [show l + 1 = j by omega, hm]; exact Finset.mem_union_left _ (Cusp.mem_orb hC)
  obtain ⟨-, e, he, h1⟩ := H c p b (hyp.mono (min_le_left _ _)) T hdisj
    (Finset.card_image_le.trans (by simpa using hj)) hsep c himg (mem_insert _ _)
  · obtain ⟨i, rfl⟩ := (mem_orb_iff hC).1 he
    have hE' := (Cusp.orb_nontrivial hC hp).mono (show (orb p b : Set ℂ) ⊆ (orb p b ∪ T : Finset ℂ) by
      exact_mod_cast Finset.subset_union_left)
    have hE := (orb p b ∪ T).finite_toSet
    have hi : b i ∈ ((orb p b ∪ T : Finset ℂ) : Set ℂ) := Finset.mem_union_left _ he
    obtain ⟨g, hg⟩ := hU.chart _ hE hE' _ hi
    obtain ⟨t, ht, hgt⟩ := h1 g hg
    exact not_seen hyp (hc1 _ hθ1).2 (fun e he q hq t ht => (hc2 _ hθ1 _ hE hE' e he q hq t ht).2) hα2 hx
      (Finset.mem_union_right _ (by simpa using hTm 1 (by omega))) hi hg ht hgt

/-- The critical orbit: `z_0 = 0`, `z_1 = c`, … -/
noncomputable def zz (c : ℂ) (l : ℕ) : ℂ := (fun z => z ^ 2 + c)^[l] 0

lemma zz_succ (c : ℂ) (l : ℕ) : zz c (l + 1) = zz c l ^ 2 + c := Function.iterate_succ_apply' _ _ _

lemma zz_one (c : ℂ) : zz c 1 = c := by simp [zz]

/-- The points `z_0, …, z_{j-1}`. -/
noncomputable def head (c : ℂ) (j : ℕ) : Finset ℂ := (Finset.range j).image (zz c)

lemma mem_head {c : ℂ} {j : ℕ} {y : ℂ} : y ∈ head c j ↔ ∃ l < j, y = zz c l := by
  simp [head, eq_comm]

lemma head_image {c : ℂ} {p : ℕ} {b : ℕ → ℂ} (hC : Cycle c p b) {j : ℕ} :
    ∀ x ∈ orb p b ∪ head c j, x ^ 2 + c ∈ insert (zz c j) ((orb p b ∪ head c j : Finset ℂ) : Set ℂ) := by
  intro y hy
  rcases Finset.mem_union.1 hy with h2 | h2
  · obtain ⟨i, rfl⟩ := (mem_orb_iff hC).1 h2
    rw [← hC.step]; exact mem_insert_of_mem _ (Finset.mem_union_left _ (Cusp.mem_orb hC))
  · obtain ⟨l, hl, rfl⟩ := mem_head.1 h2
    rw [← zz_succ]
    rcases Nat.lt_or_ge (l + 1) j with h4 | h4
    · exact mem_insert_of_mem _ (Finset.mem_union_right _ (mem_head.2 ⟨_, h4, rfl⟩))
    · rw [show l + 1 = j by omega]; exact mem_insert _ _

lemma head_crit {c : ℂ} {p : ℕ} {b : ℕ → ℂ} {j : ℕ} (hj : 1 ≤ j) :
    c ∈ insert (zz c j) ((orb p b ∪ head c j : Finset ℂ) : Set ℂ) := by
  rcases Nat.lt_or_ge 1 j with h | h
  · exact mem_insert_of_mem _ (Finset.mem_union_right _ (mem_head.2 ⟨1, h, (zz_one c).symm⟩))
  · rw [show j = 1 by omega, zz_one]; exact mem_insert _ _

/-- **Lemma 4.3** (`d = 2`): (a) and (b), with the same `ε`. -/
theorem lemma_4_3 (hU : Uniformization) (hS : Near.Schottky) {δ : ℝ} (hδ : 0 < δ) (K : ℝ) :
    ∃ ε > 0, ∃ α > 0, ∀ (c : ℂ) (p : ℕ) (b : ℕ → ℂ), Hyp δ K ε c p b →
      (∀ x : ℂ, ‖x‖ < α * ‖b 0‖ → ∀ l ≤ p, (fun z => z ^ 2 + c)^[l] x ∉ orb p b) ∧
      InjOn (zz c) (Iic p) := by
  obtain ⟨ε₁, hε₁, α, hα, H₁⟩ := lemma_4_3_a hU hS hδ K
  set K' := max K 1 with hK'
  have hK'1 : 1 ≤ K' := le_max_right _ _
  set h := min (1 / 3) (1 / (1 + K')) with hh
  have hh0 : 0 < h := lt_min (by norm_num) (by positivity)
  obtain ⟨ε, hε, θ, hθ, H⟩ := prop_4_1 hU hS hδ K hh0
  refine ⟨min ε ε₁, lt_min hε hε₁, α, hα, fun c p b hyp => ?_⟩
  have h43 := H₁ c p b (hyp.mono (min_le_right _ _))
  have hC := hyp.cyc
  have hp := hyp.two
  have hr := hyp.r_pos
  have hs := spos hC hp
  have hzB : ∀ l ≤ p, zz c l ∉ orb p b := fun l hl => h43 0 (by simpa using mul_pos hα hr) l hl
  refine ⟨h43, ?_⟩
  have key : ∀ j, 1 ≤ j → j ≤ p → ∀ l < j, zz c l ≠ zz c j := by
    intro j hj1 hj l hl heq
    have hdisj : Disjoint (orb p b) (head c j) := by
      rw [Finset.disjoint_right]
      intro y hy
      obtain ⟨m, hm, rfl⟩ := mem_head.1 hy
      exact hzB m (by omega)
    have hsep : ∃ i, ∀ y ∈ head c j, h * spacing (orb p b) (b i) ≤ ‖y - b i‖ := by
      by_contra hcon
      push Not at hcon
      choose y hy hy' using hcon
      choose m hm hm' using fun i => mem_head.1 (hy i)
      have hm0 : ∀ i, m i ≠ 0 := fun i h0 => by
        have h1 := hy' i
        rw [hm' i, h0, show zz c 0 = 0 from rfl, zero_sub, norm_neg] at h1
        have h2 := hyp.spacing_le i
        have h3 : h * spacing (orb p b) (b i) ≤ 1 / (1 + K') * ((1 + K') * ‖b i‖) := by
          have := hs i
          gcongr
          · exact min_le_right _ _
          · exact h2.trans (by gcongr; exact le_max_left _ _)
        rw [one_div, inv_mul_cancel_left₀ (by positivity)] at h3
        linarith
      obtain ⟨i, hi, i', hi', hne, h1⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
        (s := Finset.range p) (t := Finset.Ico 1 j) (f := m) (by simp; omega)
        (fun i _ => by simpa using ⟨Nat.one_le_iff_ne_zero.2 (hm0 i), hm i⟩)
      have hbne : b i ≠ b i' := fun h => hne (hC.inj (by simpa using hi) (by simpa using hi') h)
      have h2 := hy' i
      have h3 := hy' i'
      rw [hm' i] at h2
      rw [hm' i', ← h1] at h3
      have h4 := Cusp.spacing_le (E := (orb p b : Set ℂ)) (e := b i) (Cusp.mem_orb hC) hbne.symm
      have h5 := Cusp.spacing_le (E := (orb p b : Set ℂ)) (e := b i') (Cusp.mem_orb hC) hbne
      have h6 := norm_sub_le_norm_sub_add_norm_sub (b i) (zz c (m i)) (b i')
      rw [norm_sub_rev (b i) (zz c _)] at h6
      rw [norm_sub_rev] at h4
      have h7 : h ≤ 1 / 3 := min_le_left _ _
      have := hs i; have := hs i'
      nlinarith
    have h1 := (H c p b (hyp.mono (min_le_left _ _)) (head c j) hdisj
      (Finset.card_image_le.trans (by simpa using hj)) hsep (zz c j) (head_image hC) (head_crit hj1)).1
    exact h1 (Finset.mem_union_right _ (mem_head.2 ⟨l, hl, heq.symm⟩))
  intro i hi j hj hij
  rcases lt_trichotomy i j with h1 | h1 | h1
  · exact absurd hij (key j (by omega) hj i h1)
  · exact h1
  · exact absurd hij.symm (key i (by omega) hi j h1)

end MLC.Crit

end
