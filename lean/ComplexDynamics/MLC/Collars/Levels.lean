/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Edges
public import MLC.Collars.Transport

@[expose] public section

/-! # Collars, Levels

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
open MLC.Moving (Based Motion Slodkowski dD)

/-! ## Lemma 17.4: from one ray to all portrait rays -/

/-- a holomorphic solution `y` of `f^j(y) = x` on the disk through a given point, when `x` avoids the critical orbit -/
lemma root_disk (c : ℂ) : ∀ (j : ℕ) {x : ℂ → ℂ}, DifferentiableOn ℂ x (ball 0 1) →
    (∀ s ∈ ball (0 : ℂ) 1, ∀ l : ℕ, x s ≠ (f c)^[l] 0) → ∀ {y₀ : ℂ}, (f c)^[j] y₀ = x 0 →
      ∃ y : ℂ → ℂ, DifferentiableOn ℂ y (ball 0 1) ∧ y 0 = y₀ ∧ ∀ s ∈ ball (0 : ℂ) 1, (f c)^[j] (y s) = x s
  | 0, x, hx, _, y₀, hy => ⟨x, hx, hy.symm, fun s _ => rfl⟩
  | j + 1, x, hx, hcv, y₀, hy => by
    have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
    have hne : ∀ s ∈ ball (0 : ℂ) 1, x s - c ≠ 0 := fun s hs h => hcv s hs 1 (by simpa [f] using sub_eq_zero.1 h)
    obtain ⟨l, hl0, hld, hle⟩ := MLC.Koebe.exists_log (q := fun z => x z - c) (hx.sub_const c) hne
    set v₀ := (f c)^[j] y₀
    have hv₀ : v₀ ^ 2 = x 0 - c := by rw [Function.iterate_succ_apply'] at hy; rw [← hy]; simp [f, v₀]
    have h4 : ∀ s ∈ ball (0 : ℂ) 1, f c (v₀ * exp (l s / 2)) = x s := fun s hs => by
      have h1 := hle s hs
      rw [f, mul_pow, ← exp_natCast_mul, hv₀, show ((2 : ℕ) : ℂ) * (l s / 2) = l s by push_cast; ring, h1, mul_div_cancel₀ _ (hne 0 h0)]
      ring
    have hd : DifferentiableOn ℂ (fun s => v₀ * exp (l s / 2)) (ball 0 1) := fun s hs =>
      ((((hld s hs).differentiableAt.div_const 2).cexp).const_mul v₀).differentiableWithinAt
    obtain ⟨y, a1, a2, a3⟩ := root_disk c j hd (fun s hs l' h => hcv s hs (l' + 1) (by
      rw [Function.iterate_succ_apply', ← h, h4 s hs])) (y₀ := y₀) (by simp only [hl0, zero_div, exp_zero, mul_one]; rfl)
    exact ⟨y, a1, a2, fun s hs => by rw [Function.iterate_succ_apply', a3 s hs, h4 s hs]⟩

/-- the iterates of `f` are injective near a point whose orbit does not meet the critical point -/
lemma iter_locInj (c : ℂ) : ∀ (j : ℕ) {y : ℂ}, (∀ l < j, (f c)^[l] y ≠ 0) → ∃ U ∈ 𝓝 y, InjOn (f c)^[j] U
  | 0, y, _ => ⟨univ, univ_mem, fun _ _ _ _ h => h⟩
  | j + 1, y, h => by
    obtain ⟨U, hU, hUi⟩ := iter_locInj c j fun l hl => h l (by omega)
    have hd : HasStrictDerivAt (f c) (2 * (f c)^[j] y) ((f c)^[j] y) := by
      have := (hasStrictDerivAt_pow 2 ((f c)^[j] y)).add_const c
      have e : f c = fun z => z ^ 2 + c := by funext z; simp [f]
      rw [e] at this ⊢; simpa using this
    have h3 := hd.hasStrictFDerivAt_equiv (mul_ne_zero two_ne_zero (h j (by omega)))
    set e := h3.toOpenPartialHomeomorph (f c)
    have hV : e.source ∈ 𝓝 ((f c)^[j] y) := e.open_source.mem_nhds h3.mem_toOpenPartialHomeomorph_source
    have hc : Continuous ((f c)^[j]) := Continuous.iterate (by unfold f; fun_prop) j
    refine ⟨U ∩ (f c)^[j] ⁻¹' e.source, inter_mem hU (hc.continuousAt.preimage_mem_nhds hV), fun p hp q hq hpq => ?_⟩
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply'] at hpq
    exact hUi hp.1 hq.1 (e.injOn hp.2 hq.2 hpq)

namespace Cyc
variable {C Λ : ℝ}

/-- **The center**. ACCEPTED: at the center `c₀` of the component the cycle `W` contains the critical point `0`; `f` acts on the
points of the two cycles and on the points of the portrait rays as in `Cyc`, `Vert`, `Rays`, and the rays land. -/
structure Mid (X : Sat C Λ) (D : Disks X) where
  c₀ : ℂ
  crit : ∃ i, D.W i 0 = 0
  W_dyn : ∀ i, f c₀ (D.W i 0) = D.W (i + 1) 0
  B_dyn : ∀ i, f c₀ (D.B i 0) = D.B (i + 1) 0
  pt_dyn : ∀ j d, f c₀ (X.R.pt j d 0) = X.R.pt (j + 1) (d - 1) 0
  land : ∀ j, Tendsto (fun d => X.R.pt j d 0) atTop (𝓝 (D.B j 0))

/-- **Proposition 11.3(b)**, NEW, as a hypothesis on a class of components, for one of the two rays `R_±` at the vertex of `D_1` that are
adjacent to the arm of `D_1`: `L d` is the lift of the point of depth `d`, that is, the end point of the lift of the part of the ray
from its landing point, starting at `0`. -/
def OneRay (𝓒 : Set (Sat C Λ)) (D : ∀ X ∈ 𝓒, Disks X) : Prop := ∀ a : ℝ, 1 ≤ a → ∃ (K : ℝ) (N : ℕ), ∀ X, ∀ hX : X ∈ 𝓒, N ≤ X.Z.k →
  ∃ (j₁ : ℤ) (L : ℝ → ℂ), ContinuousOn L (Ici (X.Z.n * K * X.U)) ∧ Tendsto L atTop (𝓝 0) ∧
    ∀ d ∈ Ici (X.Z.n * K * X.U), L d ∈ ball (0 : ℂ) (1 - a / X.Z.k) ∧ (D X hX).cov j₁ (L d) = X.R.pt j₁ d 0

/-- **Lemma 17.4 (all portrait rays)** -/
theorem lemma_17_4 {𝓒 : Set (Sat C Λ)} {D : ∀ X ∈ 𝓒, Disks X} (P : ∀ X, ∀ hX : X ∈ 𝓒, Mid X (D X hX)) (h11 : OneRay 𝓒 D) : RayDisks 𝓒 D := by
  intro a ha
  obtain ⟨K, N, H⟩ := h11 a ha
  refine ⟨K + 1, N, fun X hX hk j d hd => ?_⟩
  obtain ⟨j₁, L, hLc, hL0, hL⟩ := H X hX hk
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hn : (0 : ℝ) < X.Z.n := by exact_mod_cast X.Z.n_pos
  have hk0 : (0 : ℝ) < X.Z.k := by have := X.Z.two_le; exact_mod_cast (by omega : 0 < X.Z.k)
  set c := (P X hX).c₀
  set d₀ := X.Z.n * K * X.U
  -- the time `r` that takes the ray `j` to the ray `j₁`
  obtain ⟨r, hr, hrd⟩ := exists_phase X.Z j₁ j
  have hWit : ∀ i (l : ℕ), (f c)^[l] ((D X hX).W i 0) = (D X hX).W (i + l) 0 := fun i l => by
    induction l with
    | zero => simp
    | succ l ih => rw [Function.iterate_succ_apply', ih, (P X hX).W_dyn]; push_cast; ring_nf
  have hBit : ∀ i (l : ℕ), (f c)^[l] ((D X hX).B i 0) = (D X hX).B (i + l) 0 := fun i l => by
    induction l with
    | zero => simp
    | succ l ih => rw [Function.iterate_succ_apply', ih, (P X hX).B_dyn]; push_cast; ring_nf
  have hpit : ∀ i t (l : ℕ), (f c)^[l] (X.R.pt i t 0) = X.R.pt (i + l) (t - l) 0 := fun i t l => by
    induction l with
    | zero => simp
    | succ l ih => rw [Function.iterate_succ_apply', ih, (P X hX).pt_dyn]; push_cast; congr 1; ring_nf; ring
  obtain ⟨i₀, hi₀⟩ := (P X hX).crit
  have hco : ∀ l : ℕ, (f c)^[l] 0 = (D X hX).W (i₀ + l) 0 := fun l => by rw [← hWit, hi₀]
  have B₁ := (D X hX).based j₁
  have B := (D X hX).based j
  have hB : (D X hX).B j₁ = (D X hX).B (j + r) := (D X hX).B_same _ _ ⟨0, by simpa using hrd⟩
  have hpt : X.R.pt j₁ = X.R.pt (j + r) := pt_congr X.R hrd
  -- the inverse branch on the based disk at `α_{j₁}`
  obtain ⟨x, hx1, hx2, hx3⟩ := root_disk c r B₁.diff (fun s hs l h => B₁.maps s hs ⟨i₀ + l, by rw [h]; exact (hco l).symm⟩)
    (y₀ := (D X hX).B j 0) (by rw [B₁.zero, hBit, hB])
  have hxY : ∀ s ∈ ball (0 : ℂ) 1, x s ∈ (range fun i => (D X hX).W i 0)ᶜ := fun s hs ⟨i, hi⟩ => by
    refine B₁.maps s hs ⟨i + r, ?_⟩
    simp only at hi ⊢
    rw [← hx3 s hs, ← hi, hWit]
  -- its lift
  obtain ⟨Φ, h1, h2, h3, h4⟩ := B.lift isOpen_ball (convex_ball (0 : ℂ) 1) hx1.continuousOn hxY h0 h0 (by rw [B.zero, hx2])
  have hΦd : DifferentiableOn ℂ Φ (ball 0 1) := Moving.hol_of_comp isOpen_ball h1 hx1
    (fun t ht => ⟨_, B.deriv_ne (h2 t ht), B.hasDerivAt (h2 t ht)⟩) h3
  have hΦ : ∀ u ∈ ball (0 : ℂ) 1, ‖Φ u‖ ≤ ‖u‖ := fun u hu =>
    norm_le_norm_of_mapsTo_ball hΦd (fun z hz => ball_subset_closedBall (h2 z hz)) h4 (by simpa using hu)
  -- the point of the ray `j` at depth `d` is the image of the lift
  have hd' : d₀ ≤ d - r := by
    have h5 : (r : ℝ) ≤ X.Z.n := by exact_mod_cast hr.le
    have h6 : X.Z.n * (K + 1) * X.U = d₀ + X.Z.n * X.U := by simp only [d₀]; ring
    have := X.one_le
    nlinarith
  have hLb : ∀ t ∈ Ici d₀, L t ∈ ball (0 : ℂ) 1 := fun t ht => by
    have h5 := (hL t ht).1
    rw [mem_ball_zero_iff] at h5 ⊢
    have : 0 < a / X.Z.k := by positivity
    linarith
  -- both sides as functions of `1/t` on a compact interval, with the landing point at `0`
  set T := max d₀ 1
  have key : ∀ t ∈ Ici d₀, x (L t) = X.R.pt j (t + r) 0 := by
    intro t₁ ht₁
    set q : ℝ → ℝ := fun v => (d₀ - 1) + 1 / v
    set F₁ : ℝ → ℂ := fun v => if v = 0 then (D X hX).B j 0 else x (L (q v))
    set F₂ : ℝ → ℂ := fun v => if v = 0 then (D X hX).B j 0 else X.R.pt j (q v + r) 0
    have hq : ∀ v ∈ Ioc (0 : ℝ) 1, q v ∈ Ici d₀ := fun v hv => by
      have : 1 ≤ 1 / v := by rw [le_div_iff₀ hv.1]; linarith [hv.2]
      simp only [q, mem_Ici]; linarith
    have hqlim : Tendsto q (𝓝[>] 0) atTop :=
      tendsto_atTop_add_const_left _ _ ((tendsto_inv_nhdsGT_zero (𝕜 := ℝ)).congr fun v => (one_div v).symm)
    have hqc : ∀ v : ℝ, v ≠ 0 → ContinuousAt q v := fun v hv => by
      simp only [q]; exact continuousAt_const.add (continuousAt_const.div continuousAt_id hv)
    have hcont : ∀ (G : ℝ → ℂ), ContinuousOn G (Ici d₀) → Tendsto G atTop (𝓝 ((D X hX).B j 0)) →
        ContinuousOn (fun v => if v = 0 then (D X hX).B j 0 else G (q v)) (Icc 0 1) := by
      intro G hG hGl v hv
      rcases hv.1.eq_or_lt with h | h
      · rw [← h]
        have h5 : Tendsto (fun v => G (q v)) (𝓝[>] 0) (𝓝 ((D X hX).B j 0)) := hGl.comp hqlim
        rw [ContinuousWithinAt]
        simp only [ite_true]
        have h6 : 𝓝[Icc 0 1] (0 : ℝ) ≤ 𝓝[insert 0 (Ioi 0)] 0 := nhdsWithin_mono _ fun v hv => by
          rcases hv.1.eq_or_lt with h | h
          · exact Or.inl h.symm
          · exact Or.inr h
        refine Tendsto.mono_left ?_ h6
        rw [nhdsWithin_insert, tendsto_sup]
        refine ⟨?_, h5.congr' ?_⟩
        · rw [tendsto_pure_left]; intro s hs; simpa using mem_of_mem_nhds hs
        · filter_upwards [self_mem_nhdsWithin] with v hv
          rw [ite_eq_right (ne_of_gt hv)]
      · have h5 : ContinuousWithinAt (fun v => G (q v)) (Ioc 0 1) v :=
          (hG _ (hq v ⟨h, hv.2⟩)).comp (hqc v h.ne').continuousWithinAt hq
        have h6 : 𝓝[Icc 0 1] v ≤ 𝓝[Ioc 0 1] v := by
          refine nhdsWithin_le_iff.2 ?_
          filter_upwards [nhdsWithin_le_nhds (Ioi_mem_nhds h), self_mem_nhdsWithin] with w hw hw' using ⟨hw, hw'.2⟩
        have h7 : ContinuousWithinAt (fun v => G (q v)) (Icc 0 1) v := h5.mono_left h6
        refine h7.congr_of_eventuallyEq ?_ (by rw [ite_eq_right h.ne'])
        filter_upwards [nhdsWithin_le_nhds (Ioi_mem_nhds h)] with w hw
        rw [ite_eq_right (ne_of_gt hw)]
    have hF₁ : ContinuousOn F₁ (Icc 0 1) := by
      refine hcont (fun t => x (L t)) (hx1.continuousOn.comp hLc hLb) ?_
      have := ((hx1.differentiableAt (isOpen_ball.mem_nhds h0)).continuousAt).tendsto.comp hL0
      rwa [hx2] at this
    have hptc : Continuous fun t => X.R.pt j t 0 :=
      (X.R.cont j).comp_continuous (f := fun t : ℝ => ((t, (0 : ℂ)) : ℝ × ℂ)) (by fun_prop) (fun t => by simp)
    have hF₂ : ContinuousOn F₂ (Icc 0 1) :=
      hcont (fun t => X.R.pt j (t + r) 0) (hptc.comp (by fun_prop)).continuousOn
        (((P X hX).land j).comp (tendsto_atTop_add_const_right _ _ tendsto_id))
    have hinj : ∀ v ∈ Icc (0 : ℝ) 1, F₁ v = F₂ v → ∃ U ∈ 𝓝 (F₁ v), InjOn (f c)^[r] U := fun v hv h => by
      rw [h]
      refine iter_locInj c r fun l _ => ?_
      by_cases h5 : v = 0
      · simp only [F₂]; rw [ite_eq_left h5, hBit]; exact fun h6 => (D X hX).B_ne_W _ _ 0 h0 (h6.trans hi₀.symm)
      · simp only [F₂]; rw [ite_eq_right h5, hpit]; exact fun h6 => ((D X hX).esc _ _ _ 0 h0).1 (h6.trans hi₀.symm)
    have heq : ∀ v ∈ Icc (0 : ℝ) 1, (f c)^[r] (F₁ v) = (f c)^[r] (F₂ v) := fun v hv => by
      by_cases h5 : v = 0
      · simp only [F₁, F₂]; rw [ite_eq_left h5, ite_eq_left h5]
      · have h6 := hq v ⟨lt_of_le_of_ne hv.1 (Ne.symm h5), hv.2⟩
        simp only [F₁, F₂]
        rw [ite_eq_right h5, ite_eq_right h5, hx3 _ (hLb _ h6), (hL _ h6).2, hpit, hpt, add_sub_cancel_right]
    have h8 := Moving.uniq isPreconnected_Icc hF₁ hF₂ hinj heq (x₀ := 0) ⟨le_rfl, zero_le_one⟩ (by simp [F₁, F₂])
    have hv₁ : 1 / (t₁ - (d₀ - 1)) ∈ Icc (0 : ℝ) 1 := by
      have : 1 ≤ t₁ - (d₀ - 1) := by have : d₀ ≤ t₁ := ht₁; linarith
      exact ⟨by positivity, by rw [div_le_one (by linarith)]; exact this⟩
    have h9 := h8 hv₁
    have h10 : t₁ - (d₀ - 1) ≠ 0 := by have : d₀ ≤ t₁ := ht₁; linarith
    have h11 : q (1 / (t₁ - (d₀ - 1))) = t₁ := by simp only [q]; rw [one_div_one_div]; ring
    simp only [F₁, F₂] at h9
    rwa [ite_eq_right (one_div_ne_zero h10), ite_eq_right (one_div_ne_zero h10), h11] at h9
  have hu := (hL _ (mem_Ici.2 hd')).1
  refine ⟨Φ (L (d - r)), ?_, ?_⟩
  · rw [mem_ball_zero_iff] at hu ⊢
    exact (hΦ _ (hLb _ hd')).trans_lt hu
  · rw [h3 _ (hLb _ hd'), key _ hd', sub_add_cancel]

/-- **Proposition 17.9 (levels)**, (a), (b), (d), from the inputs of the paper: Lemma 6.5 (`hI`) and Proposition 11.3(b) (`h11`), NEW, and
the theorems of Schottky and Słodkowski, ACCEPTED. -/
theorem levels (hC : 0 < C) (hS : Schottky) (hSl : Slodkowski) {𝓒 : Set (Sat C Λ)} {D : ∀ X ∈ 𝓒, Disks X}
    (P : ∀ X, ∀ hX : X ∈ 𝓒, Mid X (D X hX)) (hI : InjDisks 𝓒 D) (h11 : OneRay 𝓒 D) {a b ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∃ (N : ℕ) (K : ℝ), ∀ X ∈ 𝓒, N ≤ X.Z.k → ∀ J, K * X.U ≤ J → ∀ t ∈ Icc a b, ∀ j : ℤ,
      X.Z.Same j (X.edge + j) ∧
      (∃ ω : ℂ, ‖ω - (π + t * I)‖ ≤ ε ∧ X.p J t j = X.Z.par (X.edge + j) (sJ J) ω) ∧
      ‖X.Z.chart (X.edge + j) (sJ J) (X.p J t j) - X.Z.chart (X.edge + j) (sJ J) (X.Z.par (X.edge + j) (sJ J) (π + t * I))‖ ≤ ε :=
  prop_17_9 hC hS (prop_17_7 hC hS hSl hI (lemma_17_4 P h11)) ha hε

end Cyc
end MLC.Near
