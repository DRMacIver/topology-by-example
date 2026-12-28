/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Vertex.Speed

@[expose] public section

/-! # Vertex, Continuation

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real

namespace MLC.Vertex

/-! ## 3. Continuation of the periodic points -/

/-- `φ` is a holomorphic branch of fixed points of the `n`-th iterate over `U`. -/
structure Root (ψ : ℂ → ℂ) (n : ℕ) (U : Set ℂ) (φ : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ φ U
  fix : ∀ μ ∈ U, (f (ψ μ))^[n] (φ μ) = φ μ

lemma Branch.root {ψ : ℂ → ℂ} {n : ℕ} {U : Set ℂ} {φ : ℂ → ℂ} (h : Branch ψ n U φ) : Root ψ n U φ :=
  ⟨h.diff, fun μ hμ => fix_of_period (h.per μ hμ)⟩

lemma Root.mono {ψ : ℂ → ℂ} {n : ℕ} {U V : Set ℂ} {φ : ℂ → ℂ} (h : Root ψ n U φ) (hV : V ⊆ U) : Root ψ n V φ :=
  ⟨h.diff.mono hV, fun μ hμ => h.fix μ (hV hμ)⟩

lemma Branch.mono {ψ : ℂ → ℂ} {n : ℕ} {U V : Set ℂ} {φ : ℂ → ℂ} (h : Branch ψ n U φ) (hV : V ⊆ U) :
    Branch ψ n V φ := ⟨h.diff.mono hV, fun μ hμ => h.per μ (hV hμ)⟩

/-- Two branches that agree at a simple root agree. -/
lemma Root.unique {ψ : ℂ → ℂ} {n : ℕ} {U : Set ℂ} {φ₁ φ₂ : ℂ → ℂ} (hU : IsOpen U) (hUc : IsPreconnected U)
    (hψ : DifferentiableOn ℂ ψ U) (h1 : Root ψ n U φ₁) (h2 : Root ψ n U φ₂) {μ₀ : ℂ} (hμ : μ₀ ∈ U)
    (he : φ₁ μ₀ = φ₂ μ₀) (hm : m n (ψ μ₀) (φ₁ μ₀) ≠ 1) : EqOn φ₁ φ₂ U := by
  have hn := hU.mem_nhds hμ
  obtain ⟨φ, -, -, -, hu⟩ := simple_root (hψ.analyticAt hn) (h1.fix _ hμ) hm
  have t1 : Tendsto (fun μ => (μ, φ₁ μ)) (𝓝 μ₀) (𝓝 (μ₀, φ₁ μ₀)) :=
    (continuousAt_id.prodMk (h1.diff.analyticAt hn).continuousAt).tendsto
  have t2 : Tendsto (fun μ => (μ, φ₂ μ)) (𝓝 μ₀) (𝓝 (μ₀, φ₁ μ₀)) := by
    rw [he]; exact (continuousAt_id.prodMk (h2.diff.analyticAt hn).continuousAt).tendsto
  refine (h1.diff.analyticOnNhd hU).eqOn_of_preconnected_of_eventuallyEq (h2.diff.analyticOnNhd hU) hUc hμ ?_
  filter_upwards [t1.eventually hu, t2.eventually hu, hn] with μ e1 e2 h3
  exact (e1 (h1.fix μ h3)).symm.trans (e2 (h2.fix μ h3))

/-- The exact period is constant along a branch of simple roots. -/
lemma Root.period {ψ : ℂ → ℂ} {n : ℕ} (hn : 0 < n) {U : Set ℂ} {φ : ℂ → ℂ} (hU : IsOpen U) (hUc : IsPreconnected U)
    (hψ : DifferentiableOn ℂ ψ U) (h : Root ψ n U φ) (hm : ∀ μ ∈ U, m n (ψ μ) (φ μ) ≠ 1) {μ₀ : ℂ} (hμ₀ : μ₀ ∈ U)
    (hp : minimalPeriod (f (ψ μ₀)) (φ μ₀) = n) : Branch ψ n U φ := by
  refine ⟨h.diff, fun μ hμ => ?_⟩
  by_contra hne
  have hpp : IsPeriodicPt (f (ψ μ)) n (φ μ) := h.fix μ hμ
  set d := minimalPeriod (f (ψ μ)) (φ μ)
  have hd : 0 < d := hpp.minimalPeriod_pos hn
  have hlt : d < n := lt_of_le_of_ne (hpp.minimalPeriod_le hn) hne
  have h2 : Root ψ n U fun μ => (f (ψ μ))^[d] (φ μ) := by
    refine ⟨fun ν hν => ?_, fun ν hν => ?_⟩
    · have h3 := (differentiable_J d (ψ ν, φ ν)).comp_differentiableWithinAt
        (f := fun μ => (ψ μ, φ μ)) (s := U) ν ((hψ ν hν).prodMk (h.diff ν hν))
      exact h3
    · rw [← iterate_add_apply, add_comm, iterate_add_apply, h.fix ν hν]
  have h3 := h.unique hU hUc hψ h2 hμ (by exact (iterate_minimalPeriod (f := f (ψ μ))).symm) (hm μ hμ) hμ₀
  have h4 : IsPeriodicPt (f (ψ μ₀)) d (φ μ₀) := h3.symm
  have := h4.minimalPeriod_le hd
  omega

/-- Gluing of functions on disks of the same radius with centers in a convex set `U`, which agree on `U`: "these
disks glue, since the overlaps contain the midpoints of their centers". -/
lemma glue {U S : Set ℂ} (hU : IsOpen U) (hUc : Convex ℝ U) (hS : S ⊆ U) {η : ℝ} {F : ℂ → ℂ}
    (hF : DifferentiableOn ℂ F U) {h : ℂ → ℂ → ℂ} (hh : ∀ c ∈ S, DifferentiableOn ℂ (h c) (ball c η))
    (he : ∀ c ∈ S, EqOn (h c) F (ball c η ∩ U)) : ∃ G : ℂ → ℂ, DifferentiableOn ℂ G (U ∪ ⋃ c ∈ S, ball c η) ∧
      EqOn G F U ∧ ∀ c ∈ S, EqOn G (h c) (ball c η) := by
  classical
  have hcomp : ∀ c ∈ S, ∀ c' ∈ S, EqOn (h c) (h c') (ball c η ∩ ball c' η) := by
    intro c hc c' hc' x hx
    have hηd : dist c c' < 2 * η := by
      have := dist_triangle_left c c' x
      have h1 := mem_ball.1 hx.1; have h2 := mem_ball.1 hx.2; linarith
    set y := midpoint ℝ c c'
    have hy1 : y ∈ ball c η := by
      rw [mem_ball, dist_midpoint_left, Real.norm_of_nonneg (by norm_num)]; linarith
    have hy2 : y ∈ ball c' η := by
      rw [mem_ball, dist_midpoint_right, Real.norm_of_nonneg (by norm_num)]; linarith
    have hyU : y ∈ U := hUc.midpoint_mem (hS hc) (hS hc')
    have ho : IsOpen (ball c η ∩ ball c' η) := isOpen_ball.inter isOpen_ball
    refine ((hh c hc).mono inter_subset_left |>.analyticOnNhd ho).eqOn_of_preconnected_of_eventuallyEq
      ((hh c' hc').mono inter_subset_right |>.analyticOnNhd ho)
      ((convex_ball c η).inter (convex_ball c' η)).isPreconnected ⟨hy1, hy2⟩ ?_ hx
    filter_upwards [ho.mem_nhds ⟨hy1, hy2⟩, hU.mem_nhds hyU] with w hw hwU
    rw [he c hc ⟨hw.1, hwU⟩, he c' hc' ⟨hw.2, hwU⟩]
  let G : ℂ → ℂ := fun x => if x ∈ U then F x else if hx : ∃ c ∈ S, x ∈ ball c η then h hx.choose x else 0
  have hGU : EqOn G F U := fun x hx => by simp only [G, ite_eq_left hx]
  have hGc : ∀ c ∈ S, EqOn G (h c) (ball c η) := fun c hc x hx => by
    by_cases hxU : x ∈ U
    · rw [hGU hxU, he c hc ⟨hx, hxU⟩]
    · have hex : ∃ c ∈ S, x ∈ ball c η := ⟨c, hc, hx⟩
      simp only [G, ite_eq_right hxU, dite_eq_left hex]
      exact hcomp _ hex.choose_spec.1 c hc ⟨hex.choose_spec.2, hx⟩
  refine ⟨G, ?_, hGU, hGc⟩
  rintro x (hx | hx)
  · refine ((hF.differentiableAt (hU.mem_nhds hx)).congr_of_eventuallyEq ?_).differentiableWithinAt
    filter_upwards [hU.mem_nhds hx] with y hy using hGU hy
  · obtain ⟨c, hc, hx⟩ := mem_iUnion₂.1 hx
    refine (((hh c hc).differentiableAt (isOpen_ball.mem_nhds hx)).congr_of_eventuallyEq ?_).differentiableWithinAt
    filter_upwards [isOpen_ball.mem_nhds hx] with y hy using hGc c hc hy

/-- Branches through roots with `|u - 1| ≥ δ` exist on disks of a uniform radius. -/
lemma uniform_step {n : ℕ} (hn : 0 < n) {ψ : ℂ → ℂ} {b : ℂ} {s₁ s₂ δ : ℝ} (hs : s₁ < s₂) (hδ : 0 < δ)
    (hψ : DifferentiableOn ℂ ψ (ball b s₂)) : ∃ η : ℝ, 0 < η ∧ ∀ μ₀ ∈ closedBall b s₁, ∀ z₀,
      (f (ψ μ₀))^[n] z₀ = z₀ → δ ≤ ‖m n (ψ μ₀) z₀ - 1‖ → ∃ φ, Root ψ n (ball μ₀ η) φ ∧ φ μ₀ = z₀ ∧
        ∀ μ ∈ ball μ₀ η, m n (ψ μ) (φ μ) ≠ 1 := by
  have hsub : closedBall b s₁ ⊆ ball b s₂ := closedBall_subset_ball hs
  have hψa : ∀ μ ∈ closedBall b s₁, AnalyticAt ℂ ψ μ := fun μ hμ => hψ.analyticAt (isOpen_ball.mem_nhds (hsub hμ))
  obtain ⟨B, hB⟩ := (isCompact_closedBall b s₁).exists_bound_of_continuousOn (hψ.continuousOn.mono hsub)
  set A := closedBall b s₁ ×ˢ closedBall (0 : ℂ) (max 3 B)
  have hA : IsCompact A := (isCompact_closedBall _ _).prod (isCompact_closedBall _ _)
  have hcp : ContinuousOn (fun p : ℂ × ℂ => (ψ p.1, p.2)) A := fun p hp =>
    (continuousAt_pair (hψa _ hp.1).continuousAt).continuousWithinAt
  set K := A ∩ {p | J n (ψ p.1, p.2) - p.2 = 0 ∧ δ ≤ ‖m n (ψ p.1) p.2 - 1‖}
  have hK : IsCompact K := by
    have c1 : ContinuousOn (fun p : ℂ × ℂ => J n (ψ p.1, p.2) - p.2) A :=
      ((contDiff_J n).continuous.comp_continuousOn hcp).sub continuousOn_snd
    have c2 : ContinuousOn (fun p : ℂ × ℂ => ‖m n (ψ p.1) p.2 - 1‖) A := fun p hp =>
      (((continuousAt_m (hψa _ hp.1).continuousAt).sub continuousAt_const).norm).continuousWithinAt
    have k1 := c1.preimage_isClosed_of_isClosed hA.isClosed (isClosed_singleton (x := (0 : ℂ)))
    have k2 := c2.preimage_isClosed_of_isClosed hA.isClosed (isClosed_Ici (a := δ))
    refine hA.of_isClosed_subset ?_ inter_subset_left
    have : K = (A ∩ (fun p : ℂ × ℂ => J n (ψ p.1, p.2) - p.2) ⁻¹' {0}) ∩
        (A ∩ (fun p : ℂ × ℂ => ‖m n (ψ p.1) p.2 - 1‖) ⁻¹' Ici δ) := by
      ext p; simp only [K, mem_inter_iff, mem_ofPred_eq, mem_preimage, mem_singleton_iff, mem_Ici]; tauto
    rw [this]; exact k1.inter k2
  have hloc : ∀ p : ℂ × ℂ, ∃ ρ : ℝ, 0 < ρ ∧ (p ∈ K → ∃ φ, Root ψ n (ball p.1 ρ) φ ∧
      (∀ μ ∈ ball p.1 ρ, m n (ψ μ) (φ μ) ≠ 1) ∧
      ∀ q ∈ ball p ρ, (f (ψ q.1))^[n] q.2 = q.2 → φ q.1 = q.2) := by
    intro p
    by_cases hp : p ∈ K
    · have hm1 : m n (ψ p.1) p.2 ≠ 1 := fun h => by
        have := hp.2.2; rw [h, sub_self, norm_zero] at this; linarith
      obtain ⟨φ, h1, h2, h3, h4⟩ := simple_root (hψa _ hp.1.1) (sub_eq_zero.1 hp.2.1) hm1
      have h5 := (analyticAt_m (n := n) (hψa _ hp.1.1) h1).continuousAt.eventually_ne (y := 1) (by rwa [h2])
      obtain ⟨ρ₁, hρ₁, k1⟩ := Metric.eventually_nhds_iff_ball.1 (h1.eventually_analyticAt.and (h3.and h5))
      obtain ⟨ρ₂, hρ₂, k2⟩ := Metric.eventually_nhds_iff_ball.1 h4
      refine ⟨min ρ₁ ρ₂, lt_min hρ₁ hρ₂, fun _ => ⟨φ, ⟨fun μ hμ => ?_, fun μ hμ => ?_⟩, fun μ hμ => ?_, fun q hq => ?_⟩⟩
      · exact (k1 μ (ball_subset_ball (min_le_left _ _) hμ)).1.differentiableAt.differentiableWithinAt
      · exact (k1 μ (ball_subset_ball (min_le_left _ _) hμ)).2.1
      · exact (k1 μ (ball_subset_ball (min_le_left _ _) hμ)).2.2
      · exact k2 q (ball_subset_ball (min_le_right _ _) hq)
    · exact ⟨1, one_pos, fun h => absurd h hp⟩
  choose ρ hρ hφ using hloc
  obtain ⟨η, hη, hL⟩ := lebesgue_number_lemma_of_metric (c := fun p : K => ball (p : ℂ × ℂ) (ρ p)) hK
    (fun p => isOpen_ball) (fun p hp => mem_iUnion.2 ⟨⟨p, hp⟩, mem_ball_self (hρ p)⟩)
  refine ⟨η, hη, fun μ₀ hμ₀ z₀ h0 h1 => ?_⟩
  have hmem : (μ₀, z₀) ∈ K := ⟨⟨hμ₀, by
    simpa using periodic_le hn h0 (le_max_left _ _) ((hB _ hμ₀).trans (le_max_right _ _))⟩, sub_eq_zero.2 h0, h1⟩
  obtain ⟨⟨p, hpK⟩, hp⟩ := hL _ hmem
  simp only at hp
  obtain ⟨φ, k1, k2, k3⟩ := hφ p hpK
  have hsub' : ball μ₀ η ⊆ ball p.1 (ρ p) := fun μ hμ => by
    have h2 : (μ, z₀) ∈ ball (μ₀, z₀) η := by
      rw [mem_ball, Prod.dist_eq, dist_self]
      exact max_lt (mem_ball.1 hμ) hη
    have h3 := hp h2
    rw [mem_ball, Prod.dist_eq] at h3
    exact (le_max_left _ _).trans_lt h3
  exact ⟨φ, k1.mono hsub', k3 _ (hp (mem_ball_self hη)) h0, fun μ hμ => k2 μ (hsub' hμ)⟩

/-- **Continuation of a point of exact period `n` over a disk**, provided its multiplier stays at a definite distance
from `1` on every concentric disk over which it is continued. -/
theorem continuation {n : ℕ} (hn : 0 < n) {ψ : ℂ → ℂ} {b z₀ : ℂ} {s₁ s₂ δ : ℝ} (hs0 : 0 < s₁) (hs : s₁ < s₂)
    (hδ : 0 < δ) (hψ : DifferentiableOn ℂ ψ (ball b s₂)) (hz : minimalPeriod (f (ψ b)) z₀ = n)
    (h0 : δ ≤ ‖m n (ψ b) z₀ - 1‖)
    (hap : ∀ r', 0 < r' → r' ≤ s₁ → ∀ φ, Branch ψ n (ball b r') φ → φ b = z₀ →
      ∀ μ ∈ ball b r', δ ≤ ‖m n (ψ μ) (φ μ) - 1‖) :
    ∃ φ, Branch ψ n (ball b s₁) φ ∧ φ b = z₀ := by
  obtain ⟨η, hη, hstep⟩ := uniform_step hn hs hδ hψ
  have hne : ∀ {x : ℂ}, δ ≤ ‖x - 1‖ → x ≠ 1 := fun h h' => by
    rw [h', sub_self, norm_zero] at h; linarith
  have key : ∀ k : ℕ, ∃ φ, Branch ψ n (ball b (min s₁ ((k + 1) * η))) φ ∧ φ b = z₀ := by
    intro k
    induction k with
    | zero =>
      obtain ⟨φ, h1, h2, h3⟩ := hstep b (mem_closedBall_self hs0.le) z₀ (fix_of_period hz) h0
      have hsub : ball b (min s₁ (((0 : ℕ) + 1) * η)) ⊆ ball b η := ball_subset_ball (by
        refine (min_le_right _ _).trans ?_; simp)
      have hpos : 0 < min s₁ (((0 : ℕ) + 1) * η) := lt_min hs0 (by positivity)
      refine ⟨φ, (h1.mono hsub).period hn isOpen_ball (convex_ball _ _).isPreconnected
        (hψ.mono (ball_subset_ball ((min_le_left _ _).trans hs.le))) (fun μ hμ => h3 μ (hsub hμ))
        (mem_ball_self hpos) (by rwa [h2]), h2⟩
    | succ k ih =>
      obtain ⟨φ, h1, h2⟩ := ih
      set r' := min s₁ ((k + 1) * η)
      have hr' : 0 < r' := lt_min hs0 (by positivity)
      have hr's : r' ≤ s₁ := min_le_left _ _
      have hd := hap r' hr' hr's φ h1 h2
      have hcs : ∀ c ∈ ball b r', ∃ φc, Root ψ n (ball c η) φc ∧ φc c = φ c ∧
          ∀ μ ∈ ball c η, m n (ψ μ) (φc μ) ≠ 1 := fun c hc =>
        hstep c (ball_subset_closedBall (ball_subset_ball hr's hc)) _ (h1.root.fix c hc) (hd c hc)
      choose! h k1 k2 k3 using hcs
      have hagree : ∀ c ∈ ball b r', EqOn (h c) φ (ball c η ∩ ball b r') := fun c hc => by
        refine ((k1 c hc).mono inter_subset_left).unique (isOpen_ball.inter isOpen_ball)
          ((convex_ball c η).inter (convex_ball b r')).isPreconnected
          (hψ.mono (inter_subset_right.trans (ball_subset_ball (hr's.trans hs.le))))
          (h1.root.mono inter_subset_right) ⟨mem_ball_self hη, hc⟩ (k2 c hc) (k3 c hc c (mem_ball_self hη))
      obtain ⟨G, g1, g2, g3⟩ := glue isOpen_ball (convex_ball b r') Subset.rfl h1.diff (fun c hc => (k1 c hc).diff) hagree
      have hcov : ∀ μ ∈ ball b (r' + η), ∃ c ∈ ball b r', μ ∈ ball c η := by
        intro μ hμ
        rw [mem_ball_iff_norm] at hμ
        have hq : 0 < r' + η := by positivity
        have e2 : 1 - r' / (r' + η) = η / (r' + η) := by field_simp; ring
        refine ⟨b + ((r' / (r' + η) : ℝ) : ℂ) * (μ - b), ?_, ?_⟩
        · rw [mem_ball_iff_norm, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity),
            div_mul_eq_mul_div, div_lt_iff₀ hq]
          gcongr
        · have e : μ - (b + ((r' / (r' + η) : ℝ) : ℂ) * (μ - b)) = ((1 - r' / (r' + η) : ℝ) : ℂ) * (μ - b) := by
            push_cast; ring
          rw [mem_ball_iff_norm, e, norm_mul, e2, Complex.norm_real, Real.norm_of_nonneg (by positivity),
            div_mul_eq_mul_div, div_lt_iff₀ hq]
          gcongr
      have hsub : ball b (min s₁ (((k + 1 : ℕ) + 1) * η)) ⊆ ball b (r' + η) := ball_subset_ball (by
        rw [← min_add_add_right]
        refine min_le_min (by linarith) ?_
        push_cast; linarith)
      have hroot : Root ψ n (ball b (min s₁ (((k + 1 : ℕ) + 1) * η))) G := by
        refine ⟨g1.mono fun μ hμ => ?_, fun μ hμ => ?_⟩
        · obtain ⟨c, hc, hμc⟩ := hcov μ (hsub hμ)
          exact Or.inr (mem_iUnion₂.2 ⟨c, hc, hμc⟩)
        · obtain ⟨c, hc, hμc⟩ := hcov μ (hsub hμ)
          rw [g3 c hc hμc]; exact (k1 c hc).fix μ hμc
      have hGb : G b = z₀ := by rw [g2 (mem_ball_self hr'), h2]
      refine ⟨G, hroot.period hn isOpen_ball (convex_ball _ _).isPreconnected
        (hψ.mono (ball_subset_ball ((min_le_left _ _).trans hs.le))) (fun μ hμ => ?_)
        (mem_ball_self (lt_min hs0 (by positivity))) (by rwa [hGb]), hGb⟩
      obtain ⟨c, hc, hμc⟩ := hcov μ (hsub hμ)
      rw [g3 c hc hμc]; exact k3 c hc μ hμc
  obtain ⟨k, hk⟩ := exists_nat_ge (s₁ / η)
  obtain ⟨φ, h1, h2⟩ := key k
  rw [min_eq_left] at h1
  · exact ⟨φ, h1, h2⟩
  · rw [div_le_iff₀ hη] at hk; nlinarith

/-- **The multiplier stays away from `1` on a short disk** (the paper: "the last two bounds show that `μ₋` cannot
reach `1` along a short segment"). -/
lemma stay_away {n : ℕ} (hn : 0 < n) {ε : ℝ} (hε : 0 < ε) (hε1 : ε < 1) {ψ : ℂ → ℂ} {a : ℂ} {r r₁ : ℝ}
    (hr : 0 < r) (hr1 : r < r₁) (hψ : DifferentiableOn ℂ ψ (ball a r₁))
    (hlow : ∀ μ ∈ ball a r₁, ∀ z, minimalPeriod (f (ψ μ)) z = n → ε ≤ ‖m n (ψ μ) z‖)
    {b : ℂ} {s d : ℝ} (hb : ball b s ⊆ ball a (r / 2)) (hd : 0 < d) (hd1 : d ≤ 1)
    (hs : 32 * s ≤ r * (ε ^ 2 * d / 2) ^ 3) {φ : ℂ → ℂ} (hφ : Branch ψ n (ball b s) φ)
    (h0 : d ≤ ‖m n (ψ b) (φ b) - 1‖) : ∀ μ ∈ ball b s, ε * d / 4 ≤ ‖m n (ψ μ) (φ μ) - 1‖ := by
  intro μ₁ hμ₁
  have hs0 : 0 < s := nonempty_ball.1 ⟨_, hμ₁⟩
  have hbb : b ∈ ball b s := mem_ball_self hs0
  have hin : ∀ μ ∈ ball b s, μ ∈ ball a r₁ := fun μ hμ => ball_subset_ball (by linarith) (hb hμ)
  set u : ℂ → ℂ := fun μ => m n (ψ μ) (φ μ)
  have hua : ∀ μ ∈ ball b s, AnalyticAt ℂ u μ := fun μ hμ =>
    analyticAt_m (hψ.analyticAt (isOpen_ball.mem_nhds (hin μ hμ))) (hφ.diff.analyticAt (isOpen_ball.mem_nhds hμ))
  have hul : ∀ μ ∈ ball b s, ε ≤ ‖u μ‖ := fun μ hμ => hlow μ (hin μ hμ) _ (hφ.per μ hμ)
  have hu0 : ∀ μ ∈ ball b s, u μ ≠ 0 := fun μ hμ => norm_pos_iff.1 (hε.trans_le (hul μ hμ))
  set v : ℂ → ℂ := fun μ => (ε : ℂ) ^ 2 / u μ
  set W : ℂ → ℂ := fun μ => (v μ - ε ^ 2) ^ 3
  have hva : ∀ μ ∈ ball b s, DifferentiableAt ℂ v μ := fun μ hμ =>
    (differentiableAt_const _).div (hua μ hμ).differentiableAt (hu0 μ hμ)
  have hW : ∀ μ ∈ ball b s, HasDerivAt W (3 * (v μ - ε ^ 2) ^ 2 * deriv v μ) μ := fun μ hμ => by
    simpa using (((hva μ hμ).hasDerivAt).sub_const ((ε : ℂ) ^ 2)).fun_pow 3
  have hWb : ∀ μ ∈ ball b s, ‖deriv W μ‖ ≤ 16 / r := fun μ hμ => by
    have hμa := hb hμ
    rw [mem_ball_iff_norm] at hμa
    have h1 := speed hn hε hε1 hr hr1 hψ hlow μ (by rw [mem_ball_iff_norm]; linarith) _ (hφ.per μ hμ)
    rw [T_branch hε (hψ.analyticAt (isOpen_ball.mem_nhds (hin μ hμ))) (hφ.diff.analyticAt (isOpen_ball.mem_nhds hμ))
      (Filter.eventually_of_mem (isOpen_ball.mem_nhds hμ) hφ.per) (hu0 μ hμ)] at h1
    change ‖deriv v μ * (v μ - ε ^ 2) ^ 2‖ * _ ≤ _ at h1
    rw [(hW μ hμ).deriv]
    have e : 3 * (v μ - ε ^ 2) ^ 2 * deriv v μ = 3 * (deriv v μ * (v μ - ε ^ 2) ^ 2) := by ring
    rw [e, norm_mul, le_div_iff₀ hr]
    set X := ‖deriv v μ * (v μ - ε ^ 2) ^ 2‖
    have hX : 0 ≤ X := norm_nonneg _
    have h4 : 3 / 4 * r ^ 2 ≤ r ^ 2 - ‖μ - a‖ ^ 2 := by nlinarith [norm_nonneg (μ - a)]
    have h5 : X * (3 / 4 * r ^ 2) ≤ 4 * r := le_trans (by gcongr) h1
    have h6 : r * (3 * X * r) ≤ r * 16 := by nlinarith
    rw [Complex.norm_ofNat]
    exact le_of_mul_le_mul_left h6 hr
  have h1 := (convex_ball b s).norm_image_sub_le_of_norm_deriv_le (fun μ hμ => (hW μ hμ).differentiableAt) hWb hbb hμ₁
  have h2 : ‖W μ₁ - W b‖ ≤ (ε ^ 2 * d / 2) ^ 3 / 2 := by
    refine h1.trans ?_
    rw [mem_ball_iff_norm] at hμ₁
    calc _ ≤ 16 / r * s := by gcongr
      _ ≤ _ := by rw [div_mul_eq_mul_div, div_le_iff₀ hr]; linarith
  have hεn : ‖(ε : ℂ) ^ 2‖ = ε ^ 2 := by rw [norm_pow, Complex.norm_real, Real.norm_of_nonneg hε.le]
  have hvn : ∀ μ ∈ ball b s, ‖v μ - ε ^ 2‖ * ‖u μ‖ = ε ^ 2 * ‖u μ - 1‖ := fun μ hμ => by
    have h3 := hu0 μ hμ
    rw [← norm_mul, ← hεn, ← norm_mul, ← norm_neg]
    congr 1; simp only [v]; field_simp; ring
  have h3 : ε ^ 2 * d / 2 ≤ ‖v b - ε ^ 2‖ := by
    have h4 := hvn b hbb
    have h5 := hε.trans_le (hul b hbb)
    refine le_of_mul_le_mul_right ?_ h5
    rw [h4]
    have h6 : d / 2 * ‖u b‖ ≤ ‖u b - 1‖ := by
      have h7 := norm_sub_norm_le (u b) 1
      rw [norm_one] at h7
      by_cases h8 : ‖u b‖ ≤ 2
      · have : d / 2 * ‖u b‖ ≤ d / 2 * 2 := by gcongr
        change d ≤ ‖u b - 1‖ at h0
        linarith
      · push Not at h8
        have : d / 2 * ‖u b‖ ≤ 1 / 2 * ‖u b‖ := by gcongr
        linarith
    calc _ = ε ^ 2 * (d / 2 * ‖u b‖) := by ring
      _ ≤ _ := by gcongr
  have h4 : (ε ^ 2 * d / 2) ^ 3 ≤ ‖W b‖ := by simp only [W, norm_pow]; gcongr
  have h5 : (ε ^ 2 * d / 4) ^ 3 ≤ ‖v μ₁ - ε ^ 2‖ ^ 3 := by
    have h6 := norm_sub_norm_le (W b) (W μ₁)
    rw [norm_sub_rev] at h6
    have h7 : ‖W μ₁‖ = ‖v μ₁ - ε ^ 2‖ ^ 3 := norm_pow _ _
    rw [← h7]
    have h8 : (ε ^ 2 * d / 4) ^ 3 ≤ (ε ^ 2 * d / 2) ^ 3 / 2 := by
      have : 0 < (ε ^ 2 * d) ^ 3 := by positivity
      nlinarith
    linarith
  have h6 := le_of_pow_le_pow_left₀ (by norm_num) (norm_nonneg _) h5
  have h7 := hvn μ₁ hμ₁
  have h8 : ε ^ 2 * (ε * d / 4) ≤ ε ^ 2 * ‖u μ₁ - 1‖ := by
    rw [← h7]
    calc _ = ε ^ 2 * d / 4 * ε := by ring
      _ ≤ _ := mul_le_mul h6 (hul μ₁ hμ₁) hε.le (norm_nonneg _)
  exact le_of_mul_le_mul_left h8 (by positivity)

end MLC.Vertex
