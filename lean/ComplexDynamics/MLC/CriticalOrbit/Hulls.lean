/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Limits

@[expose] public section

/-! # CriticalOrbit, Hulls

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial

namespace MLC.Crit
variable {𝒰 : Ultrafilter ℕ}

/-! ## 2. Polynomial hulls, and why the limit of the return has one fixed point -/

/-- The polynomial hull. For `K` in the plane it is `K` with its holes filled in. -/
def hull (K : Set ℂ) : Set ℂ := {z | ∀ (P : ℂ[X]) (C : ℝ), (∀ x ∈ K, ‖P.eval x‖ ≤ C) → ‖P.eval z‖ ≤ C}

/-- Uniform limits of polynomials on `X`. -/
def Approx (X : Set ℂ) (g : ℂ → ℂ) : Prop := ∀ η > 0, ∃ P : ℂ[X], ∀ z ∈ X, ‖P.eval z - g z‖ ≤ η

variable {K : Set ℂ} {g G : ℂ → ℂ}

lemma subset_hull (K : Set ℂ) : K ⊆ hull K := fun _ hz _ _ h => h _ hz

lemma isCompact_hull (hK : IsCompact K) : IsCompact (hull K) := by
  have h1 : hull K = ⋂ (P : ℂ[X]) (C : ℝ) (_ : ∀ x ∈ K, ‖P.eval x‖ ≤ C), {z | ‖P.eval z‖ ≤ C} := by
    ext z; simp [hull]
  have h2 : IsClosed (hull K) := by
    rw [h1]
    exact isClosed_iInter fun P => isClosed_iInter fun C => isClosed_iInter fun _ =>
      isClosed_le P.continuous.norm continuous_const
  obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.1 hK.isBounded
  refine (isCompact_closedBall (0 : ℂ) C).of_isClosed_subset h2 fun z hz => ?_
  simpa using hz Polynomial.X C (by simpa using hC)

lemma Approx.le (h : Approx (hull K) g) {C : ℝ} (hC : ∀ x ∈ K, ‖g x‖ ≤ C) {z : ℂ} (hz : z ∈ hull K) :
    ‖g z‖ ≤ C := by
  refine le_of_forall_pos_le_add fun η hη => ?_
  obtain ⟨P, hP⟩ := h (η / 2) (by linarith)
  have h1 := hz P (C + η / 2) fun x hx => by
    have h2 := hP x (subset_hull K hx)
    have h3 := norm_add_le (P.eval x - g x) (g x)
    rw [sub_add_cancel] at h3
    linarith [hC x hx]
  have h2 := hP z hz
  have h3 := norm_sub_le (P.eval z) (P.eval z - g z)
  rw [sub_sub_cancel] at h3
  linarith

lemma approx_poly (X : Set ℂ) (P : ℂ[X]) : Approx X P.eval := fun η hη => ⟨P, fun z _ => by simpa using hη.le⟩

lemma Approx.continuousOn {X : Set ℂ} (h : Approx X g) : ContinuousOn g X := by
  intro z hz
  rw [ContinuousWithinAt, Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨P, hP⟩ := h (ε / 4) (by linarith)
  have h1 : ∀ᶠ x in 𝓝[X] z, dist (P.eval x) (P.eval z) < ε / 4 :=
    mem_nhdsWithin_of_mem_nhds (Metric.tendsto_nhds.1 P.continuous.continuousAt _ (by linarith))
  filter_upwards [h1, self_mem_nhdsWithin] with x hx hxX
  rw [dist_eq_norm_sub] at hx ⊢
  have h2 := hP x hxX
  have h3 := hP z hz
  calc ‖g x - g z‖ = ‖(P.eval x - P.eval z) - (P.eval x - g x) + (P.eval z - g z)‖ := by ring_nf
    _ ≤ ‖P.eval x - P.eval z‖ + ‖P.eval x - g x‖ + ‖P.eval z - g z‖ :=
      (norm_add_le _ _).trans (by gcongr; exact norm_sub_le _ _)
    _ < ε := by linarith

lemma Approx.comp {X : Set ℂ} (hX : IsCompact X) (hg : Approx X g) (hG : Approx X G) (hm : MapsTo G X X) :
    Approx X (g ∘ G) := by
  intro η hη
  obtain ⟨P, hP⟩ := hg (η / 2) (by linarith)
  obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.1 hX.isBounded
  have hu := (isCompact_closedBall (0 : ℂ) (C + 1)).uniformContinuousOn_of_continuous P.continuous.continuousOn
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.1 hu (η / 2) (by linarith)
  obtain ⟨R, hR⟩ := hG (min 1 (δ / 2)) (lt_min one_pos (by linarith))
  refine ⟨P.comp R, fun z hz => ?_⟩
  have h1 := hR z hz
  have h2 := hC _ (hm hz)
  have h3 : ‖R.eval z‖ ≤ C + 1 := by
    have := norm_add_le (R.eval z - G z) (G z)
    rw [sub_add_cancel] at this
    linarith [min_le_left (1 : ℝ) (δ / 2)]
  have h4 := hu (R.eval z) (by simpa using h3) (G z) (by simpa using by linarith)
    (by rw [dist_eq_norm_sub]; linarith [min_le_right (1 : ℝ) (δ / 2)])
  rw [dist_eq_norm_sub] at h4
  have h5 := hP _ (hm hz)
  simp only [Polynomial.eval_comp, Function.comp_apply]
  calc ‖P.eval (R.eval z) - g (G z)‖ = ‖(P.eval (R.eval z) - P.eval (G z)) + (P.eval (G z) - g (G z))‖ := by ring_nf
    _ ≤ _ := norm_add_le _ _
    _ ≤ η := by linarith

lemma Approx.mul {X : Set ℂ} (hX : IsCompact X) (hg : Approx X g) (hG : Approx X G) :
    Approx X (fun z => g z * G z) := by
  intro η hη
  obtain ⟨A, hA⟩ := hX.exists_bound_of_continuousOn hg.continuousOn
  obtain ⟨B, hB⟩ := hX.exists_bound_of_continuousOn hG.continuousOn
  set e := min 1 (η / (|A| + |B| + 1))
  have he : 0 < e := lt_min one_pos (by positivity)
  obtain ⟨P, hP⟩ := hg e he
  obtain ⟨R, hR⟩ := hG e he
  refine ⟨P * R, fun z hz => ?_⟩
  have h1 := hP z hz
  have h2 := hR z hz
  have h3 := (hA z hz).trans (le_abs_self A)
  have h4 := (hB z hz).trans (le_abs_self B)
  have h5 : ‖P.eval z‖ ≤ |A| + 1 := by
    have := norm_add_le (P.eval z - g z) (g z)
    rw [sub_add_cancel] at this
    linarith [min_le_left (1 : ℝ) (η / (|A| + |B| + 1))]
  have h6 : e * (|A| + |B| + 1) ≤ η := by
    have := min_le_right (1 : ℝ) (η / (|A| + |B| + 1))
    rwa [le_div_iff₀ (by positivity)] at this
  rw [Polynomial.eval_mul]
  calc ‖P.eval z * R.eval z - g z * G z‖ = ‖P.eval z * (R.eval z - G z) + (P.eval z - g z) * G z‖ := by ring_nf
    _ ≤ ‖P.eval z‖ * ‖R.eval z - G z‖ + ‖P.eval z - g z‖ * ‖G z‖ :=
      (norm_add_le _ _).trans (by rw [norm_mul, norm_mul])
    _ ≤ (|A| + 1) * e + e * |B| := by gcongr
    _ ≤ η := by linarith

lemma Approx.iterate (hK : IsCompact K) (hG : Approx (hull K) G) (hm : MapsTo G (hull K) (hull K)) (m : ℕ) :
    Approx (hull K) G^[m] := by
  induction m with
  | zero => exact fun η hη => ⟨Polynomial.X, fun z _ => by simpa using hη.le⟩
  | succ m ih => rw [Function.iterate_succ]; exact ih.comp (isCompact_hull hK) hG hm

lemma Approx.mapsTo (hK : IsCompact K) (hG : Approx (hull K) G) (hm : MapsTo G K K) :
    MapsTo G (hull K) (hull K) := by
  intro z hz P C hC
  suffices h : Approx (hull K) (fun z => P.eval (G z)) from h.le (fun x hx => hC _ (hm hx)) hz
  intro η hη
  obtain ⟨B, hB⟩ := (isCompact_hull hK).exists_bound_of_continuousOn hG.continuousOn
  have hu := (isCompact_closedBall (0 : ℂ) (B + 1)).uniformContinuousOn_of_continuous P.continuous.continuousOn
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.1 hu η hη
  obtain ⟨R, hR⟩ := hG (min 1 (δ / 2)) (lt_min one_pos (by linarith))
  refine ⟨P.comp R, fun z hz => ?_⟩
  have h1 := hR z hz
  have h2 := hB _ hz
  have h3 : ‖R.eval z‖ ≤ B + 1 := by
    have := norm_add_le (R.eval z - G z) (G z)
    rw [sub_add_cancel] at this
    linarith [min_le_left (1 : ℝ) (δ / 2)]
  have h4 := hu (R.eval z) (by simpa using h3) (G z) (by simpa using by linarith)
    (by rw [dist_eq_norm_sub]; linarith [min_le_right (1 : ℝ) (δ / 2)])
  rw [dist_eq_norm_sub] at h4
  simpa only [Polynomial.eval_comp] using h4.le

lemma closedBall_subset_hull {q : ℂ} {ρ : ℝ} (hρ : 0 < ρ) (h : sphere q ρ ⊆ hull K) :
    closedBall q ρ ⊆ hull K := by
  intro z hz P C hC
  refine norm_le_of_forall_mem_frontier_norm_le (U := ball q ρ) isBounded_ball
    (P.differentiable.diffContOnCl) (fun x hx => ?_) (by rwa [closure_ball q hρ.ne'])
  rw [frontier_ball q hρ.ne'] at hx
  exact h hx P C hC

/-- Limits of polynomials that converge on `K` exist on the hull. -/
lemma approx_lim (κ : ℕ → ℂ[X]) (h : ∀ η > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ z ∈ K, ‖(κ n).eval z - g z‖ ≤ η) :
    ∃ G : ℂ → ℂ, EqOn G g K ∧ Approx (hull K) G ∧
      ∀ η > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ z ∈ hull K, ‖(κ n).eval z - G z‖ ≤ η := by
  have h1 : ∀ η > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ᶠ m in (𝒰 : Filter ℕ), ∀ z ∈ hull K,
      ‖(κ n).eval z - (κ m).eval z‖ ≤ η := fun η hη => by
    filter_upwards [h (η / 2) (by linarith)] with n hn
    filter_upwards [h (η / 2) (by linarith)] with m hm z hz
    have := hz (κ n - κ m) η fun x hx => by
      rw [Polynomial.eval_sub]
      calc ‖(κ n).eval x - (κ m).eval x‖ = ‖((κ n).eval x - g x) - ((κ m).eval x - g x)‖ := by ring_nf
        _ ≤ _ := norm_sub_le _ _
        _ ≤ η := by linarith [hn x hx, hm x hx]
    rwa [Polynomial.eval_sub] at this
  have h2 : ∀ z ∈ hull K, ∃ y, Tendsto (fun n => (κ n).eval z) 𝒰 (𝓝 y) := fun z hz => by
    obtain ⟨n, hn⟩ := (h1 1 one_pos).exists
    obtain ⟨y, -, hy⟩ := exists_ulim (𝒰 := 𝒰) (x := fun n => (κ n).eval z) (C := ‖(κ n).eval z‖ + 1)
      (hn.mono fun m hm => by
        have := norm_sub_le ((κ n).eval z) ((κ n).eval z - (κ m).eval z)
        rw [sub_sub_cancel] at this
        linarith [hm z hz])
    exact ⟨y, hy⟩
  choose! G hG using h2
  have h3 : ∀ η > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ z ∈ hull K, ‖(κ n).eval z - G z‖ ≤ η := fun η hη =>
    (h1 η hη).mono fun n hn z hz => le_of_tendsto ((hG z hz).const_sub _).norm (hn.mono fun m hm => hm z hz)
  refine ⟨G, fun z hz => ?_, fun η hη => ?_, h3⟩
  · refine tendsto_nhds_unique (hG z (subset_hull K hz)) ?_
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [h (ε / 2) (by linarith)] with n hn
    rw [dist_eq_norm_sub]; linarith [hn z hz]
  · obtain ⟨n, hn⟩ := (h3 η hη).exists
    exact ⟨κ n, hn⟩

/-- A function near `1` has a logarithm. -/
lemma log_near {X : Set ℂ} {u : ℂ → ℂ} (hu : ContinuousOn u X) (h : ∀ z ∈ X, ‖u z - 1‖ < 1) :
    ContinuousOn (fun z => log (u z)) X ∧ ∀ z ∈ X, exp (log (u z)) = u z := by
  have h1 : ∀ z ∈ X, 0 < (u z).re := fun z hz => by
    have h2 := (abs_re_le_norm (u z - 1)).trans_lt (h z hz)
    rw [sub_re, one_re, abs_lt] at h2; linarith
  refine ⟨hu.clog fun z hz => Or.inl (h1 z hz), fun z hz => exp_log fun h0 => ?_⟩
  have := h1 z hz
  rw [h0, zero_re] at this; exact lt_irrefl _ this

lemma log_transfer {X : Set ℂ} {x y : ℂ} {e : ℝ} (he : 0 < e) (hxy : ‖x - y‖ < e) (hx : ∀ z ∈ X, e ≤ ‖z - x‖)
    (h : ∃ l : ℂ → ℂ, ContinuousOn l X ∧ ∀ z ∈ X, exp (l z) = z - x) :
    ∃ l : ℂ → ℂ, ContinuousOn l X ∧ ∀ z ∈ X, exp (l z) = z - y := by
  obtain ⟨l, hl, hl'⟩ := h
  have hne : ∀ z ∈ X, z - x ≠ 0 := fun z hz h0 => by
    have := hx z hz
    rw [h0, norm_zero] at this
    linarith
  have hu : ContinuousOn (fun z : ℂ => (z - y) / (z - x)) X := by
    have h1 : ContinuousOn (fun z : ℂ => z - y) X := by fun_prop
    have h2 : ContinuousOn (fun z : ℂ => z - x) X := by fun_prop
    exact h1.div h2 hne
  obtain ⟨h1, h2⟩ := log_near hu fun z hz => by
    have h3 : (z - y) / (z - x) - 1 = (x - y) / (z - x) := by
      rw [div_sub_one (hne z hz)]
      congr 1
      ring
    rw [h3, norm_div, div_lt_one (norm_pos_iff.2 (hne z hz))]
    exact hxy.trans_le (hx z hz)
  refine ⟨fun z => l z + log ((z - y) / (z - x)), hl.add h1, fun z hz => ?_⟩
  rw [exp_add, hl' z hz, h2 z hz, mul_div_cancel₀ _ (hne z hz)]

/-- `z - a` has a logarithm on the hull of `K`, for `a` outside. -/
lemma log_factor (hK : IsCompact K) {a : ℂ} (ha : a ∉ hull K) :
    ∃ l : ℂ → ℂ, ContinuousOn l (hull K) ∧ ∀ z ∈ hull K, exp (l z) = z - a := by
  set X := hull K
  have hX : IsCompact X := isCompact_hull hK
  by_contra hcon
  let U : Set ℂ := {a | a ∉ X ∧ ¬ ∃ l : ℂ → ℂ, ContinuousOn l X ∧ ∀ z ∈ X, exp (l z) = z - a}
  -- nearby points have logarithms together
  have key : ∀ a ∉ X, ∃ δ > 0, ∀ a' ∈ ball a δ, a' ∉ X ∧
      ((∃ l : ℂ → ℂ, ContinuousOn l X ∧ ∀ z ∈ X, exp (l z) = z - a) ↔
        ∃ l : ℂ → ℂ, ContinuousOn l X ∧ ∀ z ∈ X, exp (l z) = z - a') := by
    intro a ha
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hX.isClosed.isOpen_compl a ha
    have hd : ∀ z ∈ X, ε ≤ ‖z - a‖ := fun z hz => by
      by_contra hlt
      push Not at hlt
      exact hb (mem_ball_iff_norm.2 hlt) hz
    have hd' : ∀ a' ∈ ball a (ε / 2), ∀ z ∈ X, ε / 2 < ‖z - a'‖ := fun a' ha' z hz => by
      have h1 := hd z hz
      rw [mem_ball_iff_norm] at ha'
      have h2 := norm_add_le (z - a') (a' - a)
      rw [sub_add_sub_cancel] at h2
      linarith
    have tr := fun x y : ℂ => log_transfer (X := X) (x := x) (y := y) (e := ε / 2) (by linarith)
    refine ⟨ε / 2, by linarith, fun a' ha' => ⟨hb (ball_subset_ball (by linarith) ha'), ?_, ?_⟩⟩
    · exact tr a a' (by rw [← mem_ball_iff_norm']; exact ha') fun z hz => by linarith [hd z hz]
    · exact tr a' a (mem_ball_iff_norm.1 ha') fun z hz => (hd' a' ha' z hz).le
  have hUo : IsOpen U := Metric.isOpen_iff.2 fun x hx => by
    obtain ⟨δ, hδ, h⟩ := key x hx.1
    exact ⟨δ, hδ, fun y hy => ⟨(h y hy).1, fun h' => hx.2 ((h y hy).2.2 h')⟩⟩
  have hUb : Bornology.IsBounded U := by
    obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.1 hX.isBounded
    refine isBounded_iff_forall_norm_le.2 ⟨|C|, fun x hx => ?_⟩
    by_contra hlt
    push Not at hlt
    have hx0 : x ≠ 0 := by rintro rfl; rw [norm_zero] at hlt; exact absurd (abs_nonneg C) (not_le.2 hlt)
    obtain ⟨h1, h2⟩ := log_near (X := X) (u := fun z => 1 - z / x)
      (continuousOn_const.sub (continuousOn_id.div_const x)) fun z hz => by
        rw [sub_sub_cancel_left, norm_neg, norm_div, div_lt_one (norm_pos_iff.2 hx0)]
        exact ((hC z hz).trans (le_abs_self C)).trans_lt hlt
    refine hx.2 ⟨fun z => log (-x) + log (1 - z / x), continuousOn_const.add h1, fun z hz => ?_⟩
    rw [exp_add, h2 z hz, exp_log (neg_ne_zero.2 hx0)]; field_simp; ring
  have hfr : frontier U ⊆ X := fun x hx => by
    by_contra hxX
    obtain ⟨δ, hδ, h⟩ := key x hxX
    rw [hUo.frontier_eq] at hx
    obtain ⟨y, hyU, hy⟩ := Metric.mem_closure_iff.1 hx.1 δ hδ
    have h1 := h y (by rwa [mem_ball, dist_comm])
    exact hx.2 ⟨hxX, fun h' => hyU.2 (h1.2.1 h')⟩
  refine ha fun P C hC => ?_
  exact norm_le_of_forall_mem_frontier_norm_le hUb P.differentiable.diffContOnCl
    (fun x hx => hfr hx P C hC) (subset_closure ⟨ha, hcon⟩)

lemma approx_log (hK : IsCompact K) {k : ℂ → ℂ} (hk : Approx (hull K) k) (h0 : ∀ z ∈ hull K, k z ≠ 0) :
    ∃ L : ℂ → ℂ, ContinuousOn L (hull K) ∧ ∀ z ∈ hull K, exp (L z) = k z := by
  rcases (hull K).eq_empty_or_nonempty with he | hne
  · rw [he]; exact ⟨0, continuousOn_empty _, by simp⟩
  have hX := isCompact_hull hK
  obtain ⟨w, hw, hmin⟩ := hX.exists_isMinOn hne hk.continuousOn.norm
  have hm : 0 < ‖k w‖ := norm_pos_iff.2 (h0 w hw)
  obtain ⟨P, hP⟩ := hk (‖k w‖ / 2) (by linarith)
  have hPk : ∀ z ∈ hull K, ‖P.eval z / k z - 1‖ < 1 := fun z hz => by
    rw [div_sub_one (h0 z hz), norm_div, div_lt_one (norm_pos_iff.2 (h0 z hz))]
    have h1 : ‖k w‖ ≤ ‖k z‖ := hmin hz
    linarith [hP z hz]
  have hP0 : ∀ z ∈ hull K, P.eval z ≠ 0 := fun z hz h => by
    have := hPk z hz; rw [h, zero_div, zero_sub, norm_neg, norm_one] at this; exact lt_irrefl _ this
  have hPne : P ≠ 0 := by rintro rfl; exact hP0 w hw (by simp)
  have hs : ∀ s : Multiset ℂ, (∀ a ∈ s, a ∉ hull K) → ∃ l : ℂ → ℂ, ContinuousOn l (hull K) ∧
      ∀ z ∈ hull K, exp (l z) = (s.map fun a => z - a).prod := fun s => by
    induction s using Multiset.induction_on with
    | empty => exact fun _ => ⟨0, continuousOn_const, by simp⟩
    | cons a s ih =>
      intro h
      obtain ⟨l, hl, hl'⟩ := ih fun x hx => h x (Multiset.mem_cons_of_mem hx)
      obtain ⟨l₁, h1, h1'⟩ := log_factor hK (h a (Multiset.mem_cons_self a s))
      refine ⟨fun z => l₁ z + l z, h1.add hl, fun z hz => ?_⟩
      rw [exp_add, h1' z hz, hl' z hz, Multiset.map_cons, Multiset.prod_cons]
  obtain ⟨l, hl, hl'⟩ := hs P.roots fun a ha haX => hP0 a haX (Polynomial.isRoot_of_mem_roots ha)
  obtain ⟨h1, h2⟩ := log_near (u := fun z => P.eval z / k z) (P.continuous.continuousOn.div hk.continuousOn h0) hPk
  have hlc : P.leadingCoeff ≠ 0 := Polynomial.leadingCoeff_ne_zero.2 hPne
  refine ⟨fun z => log P.leadingCoeff + l z - log (P.eval z / k z), (continuousOn_const.add hl).sub h1, fun z hz => ?_⟩
  have h3 : P.eval z = P.leadingCoeff * (P.roots.map fun a => z - a).prod := by
    conv_lhs => rw [(IsAlgClosed.splits P).eq_prod_roots]
    simp [Polynomial.eval_multiset_prod, Multiset.map_map]
  rw [exp_sub, exp_add, exp_log hlc, hl' z hz, h2 z hz, ← h3, div_div_cancel₀ (hP0 z hz)]

lemma CC.uniform {F : ℕ → ℂ → ℂ} (hK : IsCompact K) (h : ∀ z ∈ K, CC 𝒰 F z (g z)) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ n in (𝒰 : Filter ℕ), ∀ z ∈ K, ‖F n z - g z‖ ≤ η := by
  have := compact_eventually (𝒰 := 𝒰) hK (P := fun n x => x ∈ K → ‖F n x - g x‖ ≤ η) fun z hz => by
    obtain ⟨δ, hδ, h1⟩ := (h z hz).eventually (closedBall_mem_nhds (g z) (by linarith : (0 : ℝ) < η / 2))
    refine ⟨δ, hδ, h1.mono fun n hn x hx hxK => ?_⟩
    have h2 : g x ∈ closedBall (g z) (η / 2) :=
      isClosed_closedBall.mem_of_tendsto ((h x hxK).pt tendsto_const_nhds) (h1.mono fun m hm => hm x hx)
    have h3 := hn x hx
    rw [mem_closedBall_iff_norm] at h2 h3
    calc ‖F n x - g x‖ = ‖(F n x - g z) - (g x - g z)‖ := by ring_nf
      _ ≤ _ := norm_sub_le _ _
      _ ≤ η := by linarith
  exact this.mono fun n hn z hz => hn z hz hz

/-- **The limit of the return fixes only `0`**, [Jas26d, proof of Prop 4.1, Step 3]. If the polynomials `F n` fix `0`
and `x n → q ≠ 0`, have derivative tending to `ξ ≠ 1`, `|ξ| = 1`, at `0`, and are conjugate by `ψ` in the limit to the
rotation by `ξ`, then no circle about `q` lies in the image of `ψ`. The proof replaces the Riemann map of the filled
domain by a logarithm of `G z / z` on a polynomial hull: `∏ (G^j z)`-telescoping gives `M (L 0 - L q) → 0`. -/
theorem no_second_fixed {F : ℕ → ℂ → ℂ} {ψ : ℂ → ℂ} {ξ q : ℂ} (hF : ∀ n, ∃ P : ℂ[X], ∀ z, F n z = P.eval z)
    (hF0 : ∀ n, F n 0 = 0) (hd : Tendsto (fun n => deriv (F n) 0) 𝒰 (𝓝 ξ)) (hξ : ‖ξ‖ = 1) (hξ1 : ξ ≠ 1)
    (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (h0 : ψ 0 = 0) (hne : ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → ψ t ≠ 0)
    (hlim : ∀ t ∈ ball (0 : ℂ) 1, CC 𝒰 F (ψ t) (ψ (ξ * t))) (hq : q ≠ 0) {ρ : ℝ} (hρ : 0 < ρ)
    (hs : sphere q ρ ⊆ ψ '' ball 0 1) {x : ℕ → ℂ} (hx : Tendsto x 𝒰 (𝓝 q)) (hfix : ∀ n, F n (x n) = x n) : False := by
  choose P hP using hF
  -- the radius h
  obtain ⟨h, hh0, hh1, hsh⟩ : ∃ h : ℝ, 0 < h ∧ h < 1 ∧ sphere q ρ ⊆ ψ '' ball 0 h := by
    have hopen : ∀ n : ℕ, IsOpen (ψ '' ball 0 (1 - 1 / ((n : ℝ) + 2))) := fun n => by
      have hlt : 1 - 1 / ((n : ℝ) + 2) < 1 := by have : 0 < 1 / ((n : ℝ) + 2) := by positivity
                                                 linarith
      have h1 : 0 < 1 - 1 / ((n : ℝ) + 2) := by
        rw [sub_pos, div_lt_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) n]
      have hs : ball (0 : ℂ) (1 - 1 / ((n : ℝ) + 2)) ⊆ ball 0 1 := ball_subset_ball hlt.le
      rcases (((hψ.mono hs).analyticOnNhd isOpen_ball).is_constant_or_isOpen (convex_ball _ _).isPreconnected) with h | h
      · obtain ⟨w, hw⟩ := h
        have hz : (((1 - 1 / ((n : ℝ) + 2)) / 2 : ℝ) : ℂ) ∈ ball (0 : ℂ) (1 - 1 / ((n : ℝ) + 2)) := by
          rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg (by linarith)]; linarith
        refine absurd ((hw _ hz).trans ((hw 0 (mem_ball_self h1)).symm.trans h0)) (hne _ (hs hz) ?_)
        exact_mod_cast (by linarith : (1 - 1 / ((n : ℝ) + 2)) / 2 ≠ 0)
      · exact h _ subset_rfl isOpen_ball
    obtain ⟨n, hn⟩ := (isCompact_sphere q ρ).elim_directed_cover _ hopen (fun z hz => by
      obtain ⟨t, ht, rfl⟩ := hs hz
      rw [mem_ball_zero_iff] at ht
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 ht)
      refine mem_iUnion.2 ⟨n, t, ?_, rfl⟩
      rw [mem_ball_zero_iff]
      have : 1 / ((n : ℝ) + 2) ≤ 1 / ((n : ℝ) + 1) := by gcongr; linarith
      linarith) (directed_of_isDirected_le fun a b hab => image_mono (ball_subset_ball (by
        have : (a : ℝ) ≤ b := by exact_mod_cast hab
        gcongr)))
    refine ⟨1 - 1 / ((n : ℝ) + 2), ?_, ?_, hn⟩
    · rw [sub_pos, div_lt_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) n]
    · have : 0 < 1 / ((n : ℝ) + 2) := by positivity
      linarith
  have hcb : closedBall (0 : ℂ) h ⊆ ball 0 1 := closedBall_subset_ball hh1
  have hψc : ContinuousOn ψ (closedBall 0 h) := hψ.continuousOn.mono hcb
  -- the annulus and its image
  set A : Set ℂ := closedBall 0 h \ ball 0 (h / 2)
  have hA : IsCompact A := (isCompact_closedBall 0 h).diff isOpen_ball
  have hAs : A ⊆ closedBall 0 h := sdiff_subset
  set K := ψ '' A
  have hK : IsCompact K := hA.image_of_continuousOn (hψc.mono hAs)
  have hAne : ∀ t ∈ A, t ≠ 0 := by
    rintro t ht rfl; exact ht.2 (mem_ball_self (by linarith))
  have hK0 : ∀ z ∈ K, z ≠ 0 := by
    rintro _ ⟨t, ht, rfl⟩; exact hne t (hcb (hAs ht)) (hAne t ht)
  have hrot : ∀ m : ℕ, ∀ t : ℂ, ‖ξ ^ m * t‖ = ‖t‖ := fun m t => by rw [norm_mul, norm_pow, hξ, one_pow, one_mul]
  have hrotA : ∀ m : ℕ, ∀ t ∈ A, ξ ^ m * t ∈ A := fun m t ht =>
    ⟨by have := ht.1; rw [mem_closedBall_zero_iff] at this ⊢; rwa [hrot],
      by have := ht.2; rw [mem_ball_zero_iff] at this ⊢; rwa [hrot]⟩
  have hKne : K.Nonempty := ⟨_, (h : ℂ), ⟨by simp [abs_of_pos hh0], by simp [abs_of_pos hh0]; linarith⟩, rfl⟩
  -- the whole closed disk goes into the hull
  have hDX : ψ '' closedBall 0 h ⊆ hull K := by
    rintro _ ⟨t, ht, rfl⟩
    by_cases htA : t ∈ ball (0 : ℂ) (h / 2)
    · intro R C hC
      have hsub : closedBall (0 : ℂ) (h / 2) ⊆ ball 0 1 := closedBall_subset_ball (by linarith)
      refine norm_le_of_forall_mem_frontier_norm_le (f := fun t => R.eval (ψ t)) (U := ball 0 (h / 2)) isBounded_ball
        ((R.differentiable.comp_differentiableOn (hψ.mono hsub)).diffContOnCl_ball subset_rfl) (fun x hx => ?_)
        (subset_closure htA)
      rw [frontier_ball _ (by linarith : h / 2 ≠ 0), mem_sphere_zero_iff_norm] at hx
      exact hC _ ⟨x, ⟨by rw [mem_closedBall_zero_iff]; linarith, by rw [mem_ball_zero_iff]; linarith⟩, rfl⟩
    · exact subset_hull K ⟨t, ⟨ht, htA⟩, rfl⟩
  have hbX : closedBall q ρ ⊆ hull K := closedBall_subset_hull hρ
    (hsh.trans ((image_mono ball_subset_closedBall).trans hDX))
  have h0X : (0 : ℂ) ∈ hull K := hDX ⟨0, mem_closedBall_self hh0.le, h0⟩
  have hqX : q ∈ hull K := hbX (mem_closedBall_self hρ.le)
  -- limits on K
  choose! τ hτ hτ' using (fun z (hz : z ∈ K) => hz : ∀ z ∈ K, ∃ t, t ∈ A ∧ ψ t = z)
  have hCC : ∀ z ∈ K, CC 𝒰 F z (ψ (ξ * τ z)) := fun z hz => by
    have := hlim (τ z) (hcb (hAs (hτ z hz))); rwa [hτ' z hz] at this
  have hval : ∀ t ∈ closedBall (0 : ℂ) h, ∀ w, Tendsto (fun n => F n (ψ t)) 𝒰 (𝓝 w) → w = ψ (ξ * t) := fun t ht w hw =>
    tendsto_nhds_unique hw ((hlim t (hcb ht)).pt tendsto_const_nhds)
  obtain ⟨G, hGK, hGa, hGu⟩ := approx_lim (𝒰 := 𝒰) (K := K) (g := fun z => ψ (ξ * τ z)) P fun η hη => by
    simpa only [hP] using CC.uniform hK hCC hη
  have hGt : ∀ z ∈ hull K, Tendsto (fun n => F n z) 𝒰 (𝓝 (G z)) := fun z hz => by
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [hGu (ε / 2) (by linarith)] with n hn
    rw [dist_eq_norm_sub, hP]; linarith [hn z hz]
  have hGψ : ∀ t ∈ closedBall (0 : ℂ) h, G (ψ t) = ψ (ξ * t) := fun t ht => hval t ht _ (hGt _ (hDX ⟨t, ht, rfl⟩))
  have hGmK : MapsTo G K K := by
    rintro _ ⟨t, ht, rfl⟩
    rw [hGψ t (hAs ht)]; exact ⟨_, by simpa using hrotA 1 t ht, rfl⟩
  have hGm := hGa.mapsTo hK hGmK
  have hG0 : G 0 = 0 := tendsto_nhds_unique (hGt 0 h0X) (by simp only [hF0]; exact tendsto_const_nhds)
  have hX := isCompact_hull hK
  have hGq : G q = q := by
    have h1 : ∀ᶠ n in (𝒰 : Filter ℕ), x n ∈ closedBall q ρ := hx.eventually_mem (closedBall_mem_nhds q hρ)
    have h2 : Tendsto (fun n => G (x n)) 𝒰 (𝓝 (G q)) :=
      (hGa.continuousOn.continuousAt (mem_of_superset (closedBall_mem_nhds q hρ) hbX)).tendsto.comp hx
    refine tendsto_nhds_unique (tendsto_of_tendsto_of_dist h2 ?_) hx
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [h1, hGu (ε / 2) (by linarith)] with n hn hn'
    have := hn' _ (hbX hn)
    rw [← hP, hfix, norm_sub_rev] at this
    rw [dist_zero_right, Real.norm_of_nonneg dist_nonneg, dist_eq_norm_sub]; linarith
  have hGiter : ∀ m : ℕ, ∀ t ∈ closedBall (0 : ℂ) h, G^[m] (ψ t) = ψ (ξ ^ m * t) := fun m t ht => by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, hGψ _ (by rw [mem_closedBall_zero_iff] at ht ⊢; rwa [hrot]), pow_succ']
      ring_nf
  -- the quotient
  let κ : ℕ → ℂ[X] := fun n => (P n).divX
  have hκ : ∀ n z, (κ n).eval z * z = F n z := fun n z => by
    have h1 := congrArg (Polynomial.eval z) (Polynomial.divX_mul_X_add (P n))
    have h2 : (P n).coeff 0 = 0 := by rw [Polynomial.coeff_zero_eq_eval_zero, ← hP, hF0]
    rw [hP]; simpa [h2] using h1
  have hκ0 : ∀ n, (κ n).eval 0 = deriv (F n) 0 := fun n => by
    have h1 : F n = fun z => (κ n).eval z * z := funext fun z => (hκ n z).symm
    have h2 : HasDerivAt (fun z => (κ n).eval z * z) ((κ n).derivative.eval 0 * 0 + (κ n).eval 0 * 1) 0 :=
      ((κ n).hasDerivAt 0).mul (hasDerivAt_id' 0)
    rw [h1, h2.deriv]; ring
  have hκCC : ∀ z ∈ K, CC 𝒰 (fun n z => (κ n).eval z) z (ψ (ξ * τ z) / z) := fun z hz => by
    have h1 : Tendsto (fun x : ℕ × ℂ => F x.1 x.2 / x.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 z) (𝓝 (ψ (ξ * τ z) / z)) :=
      Tendsto.div (hCC z hz) tendsto_snd (hK0 z hz)
    refine h1.congr' ?_
    have h2 : ∀ᶠ x : ℕ × ℂ in (𝒰 : Filter ℕ) ×ˢ 𝓝 z, x.2 ≠ 0 :=
      tendsto_snd.eventually (isOpen_ne.mem_nhds (hK0 z hz))
    filter_upwards [h2] with x hx
    rw [← hκ, mul_div_cancel_right₀ _ hx]
  obtain ⟨k, -, hka, hku⟩ := approx_lim (𝒰 := 𝒰) (K := K) (g := fun z => ψ (ξ * τ z) / z) κ
    fun η hη => CC.uniform hK hκCC hη
  have hkt : ∀ z ∈ hull K, Tendsto (fun n => (κ n).eval z) 𝒰 (𝓝 (k z)) := fun z hz => by
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [hku (ε / 2) (by linarith)] with n hn
    rw [dist_eq_norm_sub]; linarith [hn z hz]
  have hkG : ∀ z ∈ hull K, k z * z = G z := fun z hz =>
    tendsto_nhds_unique (((hkt z hz).mul_const z).congr fun n => hκ n z) (hGt z hz)
  have hk0 : k 0 = ξ := tendsto_nhds_unique (hkt 0 h0X) (by simpa only [hκ0] using hd)
  have hkq : k q = 1 := mul_right_cancel₀ hq (by rw [hkG q hqX, hGq, one_mul])
  -- iterates close to the identity
  have hω : ∀ η > 0, ∃ m : ℕ, 0 < m ∧ ∀ z ∈ K, ‖G^[m] z - z‖ ≤ η := fun η hη => by
    obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.1
      ((isCompact_closedBall 0 h).uniformContinuousOn_of_continuous hψc) η hη
    obtain ⟨m, hm, hm'⟩ := Near.exists_pow_near hξ hδ
    refine ⟨m, hm, ?_⟩
    rintro _ ⟨t, ht, rfl⟩
    have ht' := hAs ht
    rw [hGiter m t ht', ← dist_eq_norm_sub]
    refine (hu _ (hAs (hrotA m t ht)) _ ht' ?_).le
    rw [mem_closedBall_zero_iff] at ht'
    rw [dist_eq_norm_sub, show ξ ^ m * t - t = -((1 - ξ ^ m) * t) by ring, norm_neg, norm_mul]
    nlinarith [norm_nonneg (1 - ξ ^ m), norm_nonneg t]
  have hωX : ∀ m : ℕ, ∀ η, (∀ z ∈ K, ‖G^[m] z - z‖ ≤ η) → ∀ z ∈ hull K, ‖G^[m] z - z‖ ≤ η := fun m η hm z hz => by
    refine Approx.le (g := fun z => G^[m] z - z) (fun e he => ?_) hm hz
    obtain ⟨R, hR⟩ := hGa.iterate hK hGm m e he
    exact ⟨R - Polynomial.X, fun w hw => by
      have := hR w hw
      rw [Polynomial.eval_sub, Polynomial.eval_X, sub_sub_sub_cancel_right]; exact this⟩
  have hGne : ∀ z ∈ hull K, z ≠ 0 → G z ≠ 0 := fun z hz hz0 h1 => by
    obtain ⟨m, hm, hm'⟩ := hω (‖z‖ / 2) (by have := norm_pos_iff.2 hz0; linarith)
    have h2 := hωX m _ hm' z hz
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
    rw [Function.iterate_succ_apply, h1, Function.iterate_fixed hG0, zero_sub, norm_neg] at h2
    have := norm_pos_iff.2 hz0; linarith
  have hkne : ∀ z ∈ hull K, k z ≠ 0 := fun z hz h1 => by
    rcases eq_or_ne z 0 with rfl | hz0
    · rw [hk0] at h1; rw [h1, norm_zero] at hξ; exact zero_ne_one hξ
    · exact hGne z hz hz0 (by rw [← hkG z hz, h1, zero_mul])
  obtain ⟨L, hLc, hL⟩ := approx_log hK hka hkne
  have hGj : ∀ j : ℕ, MapsTo G^[j] (hull K) (hull K) := fun j => hGm.iterate j
  -- the telescoping product
  let kk : ℕ → ℂ → ℂ := fun m z => ∏ j ∈ Finset.range m, k (G^[j] z)
  have hkka : ∀ m, Approx (hull K) (kk m) := fun m => by
    induction m with
    | zero => simpa [kk] using approx_poly (hull K) (1 : ℂ[X])
    | succ m ih =>
      simp only [kk, Finset.prod_range_succ]
      exact ih.mul hX (hka.comp hX (hGa.iterate hK hGm m) (hGj m))
  have hkkG : ∀ m, ∀ z ∈ hull K, kk m z * z = G^[m] z := fun m z hz => by
    induction m with
    | zero => simp [kk]
    | succ m ih =>
      simp only [kk, Finset.prod_range_succ] at ih ⊢
      rw [mul_right_comm, ih, mul_comm, hkG _ (hGj m hz), Function.iterate_succ_apply']
  obtain ⟨w, hw, hmin⟩ := hK.exists_isMinOn hKne continuous_norm.continuousOn
  have hw0 : 0 < ‖w‖ := norm_pos_iff.2 (hK0 w hw)
  -- the connected set
  set S := ψ '' closedBall 0 h ∪ closedBall q ρ
  have hSX : S ⊆ hull K := union_subset hDX hbX
  have hSc : IsPreconnected S := by
    obtain ⟨y, hy⟩ : (sphere q ρ).Nonempty := NormedSpace.sphere_nonempty.2 hρ.le
    exact IsPreconnected.union y (image_mono ball_subset_closedBall (hsh hy)) (sphere_subset_closedBall hy)
      ((convex_closedBall 0 h).isPreconnected.image _ hψc) (convex_closedBall q ρ).isPreconnected
  have h0S : (0 : ℂ) ∈ S := Or.inl ⟨0, mem_closedBall_self hh0.le, h0⟩
  have hqS : q ∈ S := Or.inr (mem_closedBall_self hρ.le)
  have hfinal : ∀ η > 0, ‖L 0 - L q‖ ≤ 3 * η := fun η hη => by
    set e := min η (1 / 2)
    have he : 0 < e := lt_min hη (by norm_num)
    obtain ⟨m, hm, hm'⟩ := hω (e * ‖w‖) (by positivity)
    have h1 : ∀ z ∈ hull K, ‖kk m z - 1‖ ≤ e := fun z hz => by
      refine Approx.le (g := fun z => kk m z - 1) (fun e' he' => ?_) (fun z hz => ?_) hz
      · obtain ⟨R, hR⟩ := hkka m e' he'
        exact ⟨R - 1, fun w hw => by simpa using hR w hw⟩
      · have hz0 : 0 < ‖z‖ := norm_pos_iff.2 (hK0 z hz)
        have h2 : (kk m z - 1) * z = G^[m] z - z := by rw [sub_mul, hkkG m z (subset_hull K hz), one_mul]
        have h3 := hm' z hz
        rw [← h2, norm_mul] at h3
        have h4 : ‖w‖ ≤ ‖z‖ := hmin hz
        by_contra hlt
        push Not at hlt
        nlinarith
    have he2 : e ≤ 1 / 2 := min_le_right _ _
    obtain ⟨hc1, hc2⟩ := log_near (hkka m).continuousOn fun z hz => (h1 z hz).trans_lt (by linarith)
    let Λ : ℂ → ℂ := fun z => ∑ j ∈ Finset.range m, L (G^[j] z)
    have hΛc : ContinuousOn Λ (hull K) := continuousOn_finsetSum _ fun j _ =>
      hLc.comp (hGa.iterate hK hGm j).continuousOn (hGj j)
    have hΛ : ∀ z ∈ hull K, exp (Λ z) = kk m z := fun z hz => by
      simp only [Λ, kk, exp_sum]
      exact Finset.prod_congr rfl fun j _ => hL _ (hGj j hz)
    have hT : MapsTo (fun z => Λ z - log (kk m z)) S (AddSubgroup.zmultiples (2 * π * I : ℂ)) := fun z hz => by
      have h2 : exp (Λ z - log (kk m z)) = 1 := by
        rw [exp_sub, hΛ z (hSX hz), hc2 z (hSX hz), div_self]
        rw [← hΛ z (hSX hz)]; exact exp_ne_zero _
      obtain ⟨j, hj⟩ := exp_eq_one_iff.1 h2
      exact ⟨j, by simp only [hj, zsmul_eq_mul]⟩
    have h3 : Λ 0 - log (kk m 0) = Λ q - log (kk m q) := hSc.constant_of_mapsTo ⟨NormedSpace.discreteTopology_zmultiples _⟩ ((hΛc.sub hc1).mono hSX) hT h0S hqS
    have hΛ0 : Λ 0 = m * L 0 := by simp [Λ, Function.iterate_fixed hG0]
    have hΛq : Λ q = m * L q := by simp [Λ, Function.iterate_fixed hGq]
    have h4 : ∀ z ∈ hull K, ‖log (kk m z)‖ ≤ 3 / 2 * e := fun z hz => by
      have h5 := norm_log_one_add_half_le_self (z := kk m z - 1) ((h1 z hz).trans he2)
      rw [add_sub_cancel] at h5
      linarith [h1 z hz]
    have h6 : (m : ℂ) * (L 0 - L q) = log (kk m 0) - log (kk m q) := by
      rw [hΛ0, hΛq] at h3; linear_combination h3
    have h7 := congrArg norm h6
    rw [norm_mul, Complex.norm_natCast] at h7
    have h8 := norm_sub_le (log (kk m 0)) (log (kk m q))
    have h9 : (1 : ℝ) ≤ m := by exact_mod_cast hm
    have := h4 0 h0X
    have := h4 q hqX
    have h10 : e ≤ η := min_le_left _ _
    nlinarith [norm_nonneg (L 0 - L q)]
  have hLe : L 0 = L q := by
    by_contra hne
    have h1 := norm_pos_iff.2 (sub_ne_zero.2 hne)
    have := hfinal (‖L 0 - L q‖ / 6) (by linarith)
    linarith
  exact hξ1 (by rw [← hk0, ← hkq, ← hL 0 h0X, ← hL q hqX, hLe])

end MLC.Crit

end
