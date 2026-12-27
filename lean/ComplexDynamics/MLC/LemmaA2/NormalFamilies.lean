/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Loop
public import MLC.DiskGeom
public import MLC.NoTwins
public import MLC.NearTools
public import MLC.QuadDiff
public import Mathlib.Analysis.InnerProductSpace.Calculus

@[expose] public section

/-! # LemmaA2, Normal Families

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 1. Normal families along an ultrafilter -/

lemma equiLip {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {x : ℂ} {r B : ℝ}
    (h : ∀ᶠ j in l, DifferentiableOn ℂ (F j) (ball x r) ∧ ∀ w ∈ ball x r, ‖F j w‖ ≤ B) :
    ∀ᶠ j in l, ∀ w ∈ ball x r, dist (F j w) (F j x) ≤ 2 * B / r * dist w x := by
  filter_upwards [h] with j ⟨h1, h2⟩ w hw
  rw [dist_eq_norm, dist_eq_norm]
  exact Near.osc h1 h2 hw

/-- A bounded family of numbers converges along an ultrafilter. -/
lemma exists_lim {ι : Type*} {𝒰 : Ultrafilter ι} {u : ι → ℂ} {B : ℝ} (h : ∀ᶠ j in 𝒰, ‖u j‖ ≤ B) :
    ∃ l : ℂ, Tendsto u 𝒰 (𝓝 l) ∧ ‖l‖ ≤ B := by
  obtain ⟨l, hl, hl'⟩ := (isCompact_closedBall (0 : ℂ) B).ultrafilter_le_nhds (𝒰.map u)
    (le_principal_iff.2 (Ultrafilter.mem_map.2 (h.mono fun j hj => by simpa using hj)))
  exact ⟨l, hl', by simpa using hl⟩

/-- **Montel's theorem** along an ultrafilter: a locally bounded family of holomorphic functions converges locally
uniformly. -/
theorem montel {ι : Type*} {𝒰 : Ultrafilter ι} {U : Set ℂ} (hU : IsOpen U) {F : ι → ℂ → ℂ}
    (hb : ∀ x ∈ U, ∃ r > 0, ∃ B : ℝ, ∀ᶠ j in 𝒰, DifferentiableOn ℂ (F j) (ball x r) ∧ ∀ w ∈ ball x r, ‖F j w‖ ≤ B) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ TendstoLocallyUniformlyOn F g 𝒰 U := by
  choose! r hr B hB using hb
  have hB0 : ∀ x ∈ U, 0 ≤ B x := fun x hx => by
    obtain ⟨j, hj⟩ := (hB x hx).exists
    exact (norm_nonneg _).trans (hj.2 x (mem_ball_self (hr x hx)))
  let C : ℂ → ℝ := fun x => 2 * B x / r x + 1
  have hC : ∀ x ∈ U, 0 < C x := fun x hx => by
    have := hB0 x hx; have := hr x hx; positivity
  have hL : ∀ x ∈ U, ∀ᶠ j in 𝒰, ∀ w ∈ ball x (r x), dist (F j w) (F j x) ≤ C x * dist w x := fun x hx => by
    filter_upwards [equiLip (hB x hx)] with j hj w hw
    refine (hj w hw).trans ?_
    gcongr; simp only [C]; linarith
  have hlim : ∀ u ∈ U, ∃ l, Tendsto (fun j => F j u) 𝒰 (𝓝 l) := fun u hu => by
    obtain ⟨l, hl, -⟩ := exists_lim (𝒰 := 𝒰) (u := fun j => F j u) (B := B u)
      ((hB u hu).mono fun j hj => hj.2 u (mem_ball_self (hr u hu)))
    exact ⟨l, hl⟩
  choose! g hg using hlim
  have hgL : ∀ u ∈ U, ∀ w ∈ U, w ∈ ball u (r u) → dist (g w) (g u) ≤ C u * dist w u :=
    fun u hu w hw hwu => le_of_tendsto ((hg w hw).dist (hg u hu)) ((hL u hu).mono fun j hj => hj w hwu)
  have hloc : TendstoLocallyUniformlyOn F g 𝒰 U := by
    rw [Metric.tendstoLocallyUniformlyOn_iff]
    intro ε hε v hvU
    have hCv := hC v hvU
    have hδ : 0 < min (r v) (ε / (3 * C v)) := lt_min (hr v hvU) (by positivity)
    refine ⟨ball v (min (r v) (ε / (3 * C v))) ∩ U,
      inter_mem (mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ hδ)) self_mem_nhdsWithin, ?_⟩
    filter_upwards [hL v hvU, (hg v hvU).eventually (ball_mem_nhds _ (by positivity : (0 : ℝ) < ε / 3))]
      with j h1 h2 w hw
    have hw1 : w ∈ ball v (r v) := ball_subset_ball (min_le_left _ _) hw.1
    have hw2 : C v * dist w v < ε / 3 := by
      have := (mem_ball.1 hw.1).trans_le (min_le_right _ _)
      calc C v * dist w v < C v * (ε / (3 * C v)) := by gcongr
        _ = ε / 3 := by field_simp
    have h3 := h1 w hw1
    have h4 := hgL v hvU w hw.2 hw1
    have h5 : dist (F j v) (g v) < ε / 3 := h2
    have h6 := dist_triangle4 (g w) (g v) (F j v) (F j w)
    rw [dist_comm (g v) (F j v), dist_comm (F j v) (F j w)] at h6
    linarith
  refine ⟨g, fun u hu => ?_, hloc⟩
  obtain ⟨ρ, hρ, hρU⟩ := Metric.isOpen_iff.1 hU u hu
  have hmin : 0 < min ρ (r u) := lt_min hρ (hr u hu)
  have := (hloc.mono ((ball_subset_ball (min_le_left _ (r u))).trans hρU)).differentiableOn ((hB u hu).mono
    fun j hj => hj.1.mono (ball_subset_ball (min_le_right _ _))) isOpen_ball
  exact (this.differentiableAt (ball_mem_nhds _ hmin)).differentiableWithinAt

/-- **Hurwitz's theorem**: a locally uniform limit of zero-free holomorphic functions on a connected open set is
zero-free or vanishes identically. -/
theorem hurwitz {ι : Type*} {l : Filter ι} [l.NeBot] {U : Set ℂ} (hU : IsOpen U) (hUc : IsPreconnected U)
    {F : ι → ℂ → ℂ} {g : ℂ → ℂ} (hF : TendstoLocallyUniformlyOn F g l U) (hg : DifferentiableOn ℂ g U)
    (h0 : ∀ x ∈ U, ∃ r > 0, ∀ᶠ j in l, DifferentiableOn ℂ (F j) (ball x r) ∧ ∀ w ∈ ball x r, F j w ≠ 0) :
    (∀ x ∈ U, g x ≠ 0) ∨ ∀ x ∈ U, g x = 0 := by
  by_contra hcon
  push Not at hcon
  obtain ⟨⟨x, hx, hgx⟩, y, hy, hgy⟩ := hcon
  have hga := hg.analyticOnNhd hU
  rcases (hga x hx).eventually_eq_zero_or_eventually_ne_zero with h | h
  · exact hgy (hga.eqOn_zero_of_preconnected_of_eventuallyEq_zero hUc hx h hy)
  obtain ⟨r, hr, hrF⟩ := h0 x hx
  obtain ⟨ρ, hρ, hρU⟩ := Metric.isOpen_iff.1 hU x hx
  obtain ⟨τ, hτ, hτg⟩ := Metric.eventually_nhds_iff.1 (eventually_nhdsWithin_iff.1 h)
  set δ := min r (min ρ τ) / 2 with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ < r := by have := min_le_left r (min ρ τ); linarith
  have hδ2 : δ < ρ := by have := (min_le_right r (min ρ τ)).trans (min_le_left _ _); linarith
  have hδ3 : δ < τ := by have := (min_le_right r (min ρ τ)).trans (min_le_right _ _); linarith
  have hsU : closedBall x δ ⊆ U := (closedBall_subset_ball hδ2).trans hρU
  have hsc : IsCompact (sphere x δ) := isCompact_sphere x δ
  have hsn : (sphere x δ).Nonempty := NormedSpace.sphere_nonempty.2 hδ0.le
  obtain ⟨z, hz, hzm⟩ := hsc.exists_isMinOn hsn ((hg.continuousOn.mono (sphere_subset_closedBall.trans hsU)).norm)
  have hm : 0 < ‖g z‖ := norm_pos_iff.2 (hτg (by rw [mem_sphere.1 hz]; exact hδ3) (by
    rintro rfl; rw [mem_sphere, dist_self] at hz; exact hδ0.ne hz))
  have hu := (tendstoLocallyUniformlyOn_iff_forall_isCompact hU).1 hF (closedBall x δ) hsU (isCompact_closedBall _ _)
  rw [Metric.tendstoUniformlyOn_iff] at hu
  obtain ⟨j, h1, h2, h3⟩ := ((hu (‖g z‖ / 2) (by positivity)).and (hrF.and (hu (‖g z‖ / 3) (by positivity)))).exists
  have h4 : ∀ w ∈ sphere x δ, ‖(F j w)⁻¹‖ ≤ 2 / ‖g z‖ := fun w hw => by
    have h5 := h1 w (sphere_subset_closedBall hw)
    have h6 : ‖g z‖ ≤ ‖g w‖ := hzm hw
    rw [dist_eq_norm] at h5
    have h7 := norm_sub_norm_le (g w) (F j w)
    rw [norm_inv, inv_eq_one_div, div_le_div_iff₀ (by linarith) hm]; linarith
  have h5 : DiffContOnCl ℂ (fun w => (F j w)⁻¹) (ball x δ) := by
    refine ⟨((h2.1.mono (ball_subset_ball hδ1.le)).fun_inv fun w hw => h2.2 w (ball_subset_ball hδ1.le hw)), ?_⟩
    rw [closure_ball x hδ0.ne']
    exact (h2.1.continuousOn.mono (closedBall_subset_ball hδ1)).inv₀ fun w hw => h2.2 w (closedBall_subset_ball hδ1 hw)
  have h6 := norm_le_of_forall_mem_frontier_norm_le isBounded_ball h5 (C := 2 / ‖g z‖) (by
    rw [frontier_ball x hδ0.ne']; exact h4) (subset_closure (mem_ball_self hδ0))
  have h7 := h3 x (mem_closedBall_self hδ0.le)
  rw [hgx, dist_zero_left] at h7
  rw [norm_inv, inv_eq_one_div, div_le_div_iff₀ (norm_pos_iff.2 (h2.2 x (mem_ball_self hr))) hm] at h6
  linarith

/-- Hurwitz's theorem for moving omitted values. -/
theorem hurwitz_ne {ι : Type*} {l : Filter ι} [l.NeBot] {U : Set ℂ} (hU : IsOpen U) (hUc : IsPreconnected U)
    {F : ι → ℂ → ℂ} {g : ℂ → ℂ} (hF : TendstoLocallyUniformlyOn F g l U) (hg : DifferentiableOn ℂ g U)
    {a : ι → ℂ} {b : ℂ} (ha : Tendsto a l (𝓝 b))
    (h0 : ∀ x ∈ U, ∃ r > 0, ∀ᶠ j in l, DifferentiableOn ℂ (F j) (ball x r) ∧ ∀ w ∈ ball x r, F j w ≠ a j) :
    (∀ x ∈ U, g x ≠ b) ∨ ∀ x ∈ U, g x = b := by
  have h1 : TendstoLocallyUniformlyOn (fun j w => F j w - a j) (fun w => g w - b) l U := by
    rw [Metric.tendstoLocallyUniformlyOn_iff] at hF ⊢
    intro ε hε x hx
    obtain ⟨t, ht, h⟩ := hF (ε / 2) (by positivity) x hx
    refine ⟨t, ht, ?_⟩
    filter_upwards [h, ha.eventually (ball_mem_nhds _ (half_pos hε))] with j hj h2 y hy
    have h3 := hj y hy
    have h4 : dist (a j) b < ε / 2 := h2
    have := dist_sub_sub_le (g y) b (F j y) (a j)
    rw [dist_comm b] at this; linarith
  have := hurwitz hU hUc h1 (hg.sub_const b) fun x hx => by
    obtain ⟨r, hr, h⟩ := h0 x hx
    exact ⟨r, hr, h.mono fun j hj => ⟨hj.1.sub_const _, fun w hw => sub_ne_zero.2 (hj.2 w hw)⟩⟩
  simpa [sub_ne_zero, sub_eq_zero] using this

/-! ## 2. Convergence to the identity -/

/-- `F j → id` uniformly near the point `x`. -/
def IdAt {ι : Type*} (l : Filter ι) (F : ι → ℂ → ℂ) (x : ℂ) : Prop :=
  ∃ r > 0, ∀ ε > 0, ∀ᶠ j in l, ∀ w ∈ ball x r, ‖F j w - w‖ ≤ ε

lemma IdAt.isOpen {ι : Type*} (l : Filter ι) (F : ι → ℂ → ℂ) : IsOpen {x | IdAt l F x} := by
  rw [Metric.isOpen_iff]
  rintro x ⟨r, hr, h⟩
  refine ⟨r / 2, by positivity, fun y hy => ⟨r / 2, by positivity, fun ε hε => ?_⟩⟩
  filter_upwards [h ε hε] with j hj w hw
  refine hj w ?_
  rw [mem_ball] at *
  linarith [dist_triangle w y x]

lemma IdAt.compact {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {K : Set ℂ} (hK : IsCompact K)
    (h : ∀ x ∈ K, IdAt l F x) {ε : ℝ} (hε : 0 < ε) : ∀ᶠ j in l, ∀ w ∈ K, ‖F j w - w‖ ≤ ε := by
  choose! r hr hF using h
  obtain ⟨t, ht, htK⟩ := hK.elim_nhds_subcover (fun x => ball x (r x)) fun x hx => ball_mem_nhds _ (hr x hx)
  have : ∀ᶠ j in l, ∀ x ∈ t, ∀ w ∈ ball x (r x), ‖F j w - w‖ ≤ ε :=
    (Filter.eventually_all_finset t).2 fun x hx => hF x (ht x hx) ε hε
  filter_upwards [this] with j hj w hw
  obtain ⟨x, hx, hwx⟩ := mem_iUnion₂.1 (htK hw)
  exact hj x hx w hwx

/-- The maximum principle: convergence on a circle gives convergence inside. -/
lemma IdAt.of_sphere {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {x : ℂ} {r : ℝ} (hr : 0 < r)
    (hd : ∀ᶠ j in l, DifferentiableOn ℂ (F j) (closedBall x r)) (h : ∀ w ∈ sphere x r, IdAt l F w) :
    IdAt l F x := by
  refine ⟨r, hr, fun ε hε => ?_⟩
  filter_upwards [hd, IdAt.compact (isCompact_sphere x r) h hε] with j h1 h2 w hw
  refine norm_le_of_forall_mem_frontier_norm_le (f := fun w => F j w - w) isBounded_ball (C := ε) ?_ ?_ (subset_closure hw)
  · refine DifferentiableOn.diffContOnCl ?_
    rw [closure_ball x hr.ne']; exact h1.sub differentiableOn_id
  · rw [frontier_ball x hr.ne']; exact h2

lemma IdAt.deriv_tendsto {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {x : ℂ} (h : IdAt l F x)
    (hd : ∃ r > 0, ∀ᶠ j in l, DifferentiableOn ℂ (F j) (ball x r)) :
    Tendsto (fun j => deriv (F j) x) l (𝓝 1) := by
  obtain ⟨r, hr, h⟩ := h
  obtain ⟨ρ, hρ, hd⟩ := hd
  set s := min r ρ / 2
  have hs : 0 < s := by positivity
  have hs1 : s < r := by have := min_le_left r ρ; simp only [s]; linarith
  have hs2 : s < ρ := by have := min_le_right r ρ; simp only [s]; linarith
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [h (ε * s / 2) (by positivity), hd] with j h1 h2
  have h3 : DifferentiableAt ℂ (F j) x := h2.differentiableAt (ball_mem_nhds _ hρ)
  have h4 : DifferentiableOn ℂ (fun w => F j w - w) (closedBall x s) :=
    (h2.mono (closedBall_subset_ball hs2)).sub differentiableOn_id
  have h5 := norm_deriv_le_of_forall_mem_sphere_norm_le (f := fun w => F j w - w) hs
    (by refine h4.diffContOnCl_ball subset_rfl) (fun w hw => h1 w (sphere_subset_closedBall.trans (closedBall_subset_ball hs1) hw))
  rw [(h3.hasDerivAt.fun_sub (hasDerivAt_id' x)).deriv] at h5
  rw [dist_eq_norm]
  refine h5.trans_lt ?_
  rw [div_lt_iff₀ hs]; nlinarith

/-- Injective maps that converge to the identity near the center of a disk of fixed size do so on the concentric disk
of half the radius. (This replaces the continuation of inverse branches in the paper.) -/
theorem IdAt.spread {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {x : ℂ} {r : ℝ} (hr : 0 < r)
    (hd : ∀ᶠ j in l, DifferentiableOn ℂ (F j) (ball x r)) (hi : ∀ᶠ j in l, InjOn (F j) (ball x r))
    (h : IdAt l F x) : ∀ y ∈ ball x (r / 2), IdAt l F y := by
  intro y hy
  have hy' := mem_ball.1 hy
  have hρ : 0 < (r / 2 - dist y x) / 2 := by linarith
  refine ⟨(r / 2 - dist y x) / 2, hρ, fun ε hε => ?_⟩
  have hK : closedBall y ((r / 2 - dist y x) / 2) ⊆ ball x (r / 2) := fun w hw => by
    rw [mem_closedBall] at hw
    rw [mem_ball]; linarith [dist_triangle w y x]
  refine mem_iff_ultrafilter.2 fun 𝒰 h𝒰 => ?_
  have hx0 : Tendsto (fun j => F j x) l (𝓝 x) := by
    obtain ⟨s, hs, h⟩ := h
    rw [Metric.tendsto_nhds]; intro ε hε
    filter_upwards [h (ε / 2) (by positivity)] with j hj
    rw [dist_eq_norm]; exact (hj x (mem_ball_self hs)).trans_lt (by linarith)
  have hx1 := h.deriv_tendsto ⟨r, hr, hd⟩
  have hb : ∀ᶠ j in l, ∀ w ∈ ball x (r / 2), ‖F j w‖ ≤ ‖x‖ + 1 + 6 * r := by
    filter_upwards [hd, hi, hx0.eventually (ball_mem_nhds _ one_pos), hx1.eventually (ball_mem_nhds _ one_pos)]
      with j h1 h2 h3 h4 w hw
    have h3' : dist (F j x) x < 1 := h3
    have h4' : dist (deriv (F j) x) 1 < 1 := h4
    rw [dist_eq_norm] at h3' h4'
    have hm : ∀ u ∈ ball (0 : ℂ) r, x + u ∈ ball x r := fun u hu => by simpa [mem_ball_iff_norm] using hu
    have hD : HasDerivAt (fun u => F j (x + u) - F j x) (deriv (F j) x) 0 := by
      have h5 : HasDerivAt (F j) (deriv (F j) x) (x + 0) := by
        rw [add_zero]; exact (h1.differentiableAt (ball_mem_nhds _ hr)).hasDerivAt
      simpa using (h5.comp_const_add x 0).sub_const (F j x)
    have h5 := Near.near_affine (F := fun u => F j (x + u) - F j x) hr
      ((h1.comp (by fun_prop) hm).sub_const _) (fun a ha b hb hab => add_left_cancel (h2 (hm a ha) (hm b hb) (by
        simpa using hab))) (by simp) (x := w - x) (by rw [← mem_ball_iff_norm]; exact hw)
    rw [hD.deriv, add_sub_cancel] at h5
    have hw' : ‖w - x‖ < r / 2 := by rw [← mem_ball_iff_norm]; exact hw
    have h6 : ‖deriv (F j) x‖ ≤ 2 := by
      have := norm_add_le (deriv (F j) x - 1) 1
      rw [sub_add_cancel, norm_one] at this; linarith
    have h7 : 10 * ‖deriv (F j) x‖ * ‖w - x‖ ^ 2 / r ≤ 5 * r := by
      rw [div_le_iff₀ hr]
      have : ‖w - x‖ ^ 2 ≤ (r / 2) ^ 2 := by gcongr
      nlinarith [norm_nonneg (deriv (F j) x), sq_nonneg ‖w - x‖]
    have h8 : ‖deriv (F j) x * (w - x)‖ ≤ r := by
      rw [norm_mul]; nlinarith [norm_nonneg (deriv (F j) x), norm_nonneg (w - x)]
    calc ‖F j w‖ = ‖(F j w - F j x - deriv (F j) x * (w - x)) + deriv (F j) x * (w - x) + (F j x - x) + x‖ := by ring_nf
      _ ≤ ‖F j w - F j x - deriv (F j) x * (w - x)‖ + ‖deriv (F j) x * (w - x)‖ + ‖F j x - x‖ + ‖x‖ :=
          norm_add₄_le
      _ ≤ _ := by linarith
  have hsub : ball x (r / 2) ⊆ ball x r := ball_subset_ball (by linarith)
  obtain ⟨g, hg, hFg⟩ := montel (𝒰 := 𝒰) (isOpen_ball (x := x) (ε := r / 2)) (F := F) fun z hz => by
    obtain ⟨s, hs, hsz⟩ := Metric.isOpen_iff.1 isOpen_ball z hz
    exact ⟨s, hs, _, h𝒰 (by
      filter_upwards [hb, hd] with j h1 h2 using ⟨h2.mono (hsz.trans hsub), fun w hw => h1 w (hsz hw)⟩)⟩
  have hgid : EqOn g (fun w => w) (ball x (r / 2)) := by
    refine (hg.analyticOnNhd isOpen_ball).eqOn_of_preconnected_of_eventuallyEq
      (differentiableOn_id.analyticOnNhd isOpen_ball) (convex_ball _ _).isPreconnected (mem_ball_self (by positivity)) ?_
    obtain ⟨s, hs, h⟩ := h
    filter_upwards [ball_mem_nhds x hs, ball_mem_nhds x (show 0 < r / 2 by positivity)] with w hw hw2
    refine tendsto_nhds_unique (hFg.tendsto_at hw2) ?_
    rw [Metric.tendsto_nhds]; intro ε hε
    filter_upwards [h𝒰 (h (ε / 2) (by positivity))] with j hj
    rw [dist_eq_norm]; exact (hj w hw).trans_lt (by linarith)
  have hu := (tendstoLocallyUniformlyOn_iff_forall_isCompact isOpen_ball).1 hFg _ hK (isCompact_closedBall _ _)
  rw [Metric.tendstoUniformlyOn_iff] at hu
  filter_upwards [hu ε hε] with j hj w hw
  have h1 := hj w (ball_subset_closedBall hw)
  rw [hgid (hK (ball_subset_closedBall hw)), dist_comm, dist_eq_norm] at h1
  exact h1.le

/-! ## 3. Local convergence of sets -/

/-- `A i` converges locally to `S`: for every `R` and `ε > 0`, eventually every point of `A i` in the disk of radius
`R` is within `ε` of `S`, and conversely. -/
def LocConv {ι : Type*} (l : Filter ι) (A : ι → Set ℂ) (S : Set ℂ) : Prop :=
  ∀ R ε : ℝ, 0 < ε → ∀ᶠ i in l, (∀ x ∈ A i, ‖x‖ ≤ R → ∃ y ∈ S, ‖x - y‖ ≤ ε) ∧
    ∀ y ∈ S, ‖y‖ ≤ R → ∃ x ∈ A i, ‖x - y‖ ≤ ε

/-- Every sequence of sets that contain `0` has a locally convergent subsequence. -/
theorem exists_locConv {A : ℕ → Set ℂ} (h0 : ∀ n, (0 : ℂ) ∈ A n) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ S : Set ℂ, IsClosed S ∧ LocConv atTop (fun n => A (φ n)) S := by
  let q : ℕ → ℂ := TopologicalSpace.denseSeq ℂ
  let d : ℕ → ℂ → ℝ := fun n x => infDist x (A n)
  have hd : ∀ n i, d n (q i) ∈ Icc 0 ‖q i‖ := fun n i =>
    ⟨infDist_nonneg, by simpa using infDist_le_dist_of_mem (x := q i) (h0 n)⟩
  have hK : IsCompact (Set.pi univ fun i => Icc (0 : ℝ) ‖q i‖) := isCompact_univ_pi fun i => isCompact_Icc
  obtain ⟨D, -, φ, hφ, hl⟩ := hK.tendsto_subseq (x := fun n i => d n (q i)) fun n i _ => hd n i
  rw [tendsto_pi_nhds] at hl
  have hlip : ∀ n x y, |d n x - d n y| ≤ dist x y := fun n x y => by
    rw [← Real.dist_eq]; exact (lipschitz_infDist_pt (A n)).dist_le_mul x y |>.trans (by simp)
  have hcv : ∀ x, ∃ a, Tendsto (fun n => d (φ n) x) atTop (𝓝 a) := fun x => by
    refine cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff'.2 fun ε hε => ?_)
    obtain ⟨i, hi⟩ := (TopologicalSpace.denseRange_denseSeq ℂ).exists_dist_lt x (show 0 < ε / 4 by positivity)
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff'.1 (hl i).cauchySeq (ε / 4) (by positivity)
    refine ⟨N, fun n hn => ?_⟩
    have h1 := hN n hn
    have h2 := hlip (φ n) x (q i)
    have h3 := hlip (φ N) x (q i)
    simp only [Function.comp_apply, Real.dist_eq] at h1 ⊢
    have h4 : dist x (q i) < ε / 4 := hi
    rw [abs_le] at h2 h3
    rw [abs_lt] at h1 ⊢
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]
  refine ⟨φ, hφ, {x | Tendsto (fun n => d (φ n) x) atTop (𝓝 0)}, ?_, ?_⟩
  · rw [← isSeqClosed_iff_isClosed]
    intro x y hx hxy
    rw [mem_ofPred_eq, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨i, hi⟩ := (hxy.eventually (ball_mem_nhds _ (half_pos hε))).exists
    have hxi : Tendsto (fun n => d (φ n) (x i)) atTop (𝓝 0) := hx i
    filter_upwards [hxi.eventually (ball_mem_nhds _ (half_pos hε))] with n hn
    have h1 := hlip (φ n) y (x i)
    have h2 : dist (x i) y < ε / 2 := hi
    have h3 : dist (d (φ n) (x i)) 0 < ε / 2 := hn
    rw [Real.dist_eq, sub_zero, abs_of_nonneg infDist_nonneg] at h3 ⊢
    rw [dist_comm] at h2
    rw [abs_le] at h1; linarith [h1.2]
  · intro R ε hε
    refine Filter.Eventually.and ?_ ?_ <;> refine mem_iff_ultrafilter.2 fun 𝒰 h𝒰 => ?_
    · by_contra hcon
      rw [← Ultrafilter.compl_mem_iff_notMem] at hcon
      have hcon : ∀ᶠ n in 𝒰, ∃ x, x ∈ A (φ n) ∧ ‖x‖ ≤ R ∧
          ∀ y, Tendsto (fun n => d (φ n) y) atTop (𝓝 0) → ε < ‖x - y‖ := by
        filter_upwards [hcon] with n hn
        simpa using hn
      obtain ⟨x, hx⟩ := hcon.choice
      obtain ⟨z, hz, -⟩ := exists_lim (𝒰 := 𝒰) (u := x) (B := R) (hx.mono fun n hn => hn.2.1)
      obtain ⟨a, ha⟩ := hcv z
      have h1 : Tendsto (fun n => d (φ n) z) 𝒰 (𝓝 0) := by
        refine squeeze_zero' (Eventually.of_forall fun n => infDist_nonneg) (g := fun n => dist z (x n)) ?_ ?_
        · filter_upwards [hx] with n hn using infDist_le_dist_of_mem hn.1
        · simpa using (tendsto_const_nhds (x := z)).dist hz
      rw [tendsto_nhds_unique (ha.mono_left h𝒰) h1] at ha
      obtain ⟨n, hn, hn'⟩ := (hx.and (hz.eventually (ball_mem_nhds _ hε))).exists
      have h2 := hn.2.2 z ha
      rw [← dist_eq_norm] at h2
      exact absurd hn' (not_lt.2 h2.le)
    · by_contra hcon
      rw [← Ultrafilter.compl_mem_iff_notMem] at hcon
      have hcon : ∀ᶠ n in 𝒰, ∃ y, Tendsto (fun n => d (φ n) y) atTop (𝓝 0) ∧ ‖y‖ ≤ R ∧
          ∀ x ∈ A (φ n), ε < ‖x - y‖ := by
        filter_upwards [hcon] with n hn
        simpa using hn
      obtain ⟨x, hx⟩ := hcon.choice
      obtain ⟨z, hz, -⟩ := exists_lim (𝒰 := 𝒰) (u := x) (B := R) (hx.mono fun n hn => hn.2.1)
      have h1 : Tendsto (fun n => d (φ n) z) 𝒰 (𝓝 0) := by
        obtain ⟨a, ha⟩ := hcv z
        suffices a = 0 by rw [← this]; exact ha.mono_left h𝒰
        refine le_antisymm (le_of_forall_pos_le_add fun ε hε => ?_)
          (ge_of_tendsto' ha fun n => infDist_nonneg)
        obtain ⟨n, hn, hn'⟩ := (hx.and (hz.eventually (ball_mem_nhds _ hε))).exists
        have h5 : Tendsto (fun m => d (φ m) (x n) + dist z (x n)) atTop (𝓝 (0 + dist z (x n))) :=
          hn.1.add_const _
        have h6 := le_of_tendsto_of_tendsto' ha h5 fun m => by
          have := hlip (φ m) z (x n); rw [abs_le] at this; linarith [this.2]
        have h7 : dist (x n) z < ε := hn'
        rw [dist_comm] at h7; linarith
      obtain ⟨n, hn, hn1, hn2⟩ := (hx.and ((h1.eventually (ball_mem_nhds _ (half_pos hε))).and
        (hz.eventually (ball_mem_nhds _ (half_pos hε))))).exists
      have h3 : dist (d (φ n) z) 0 < ε / 2 := hn1
      have h4 : dist (x n) z < ε / 2 := hn2
      rw [Real.dist_eq, sub_zero, abs_of_nonneg infDist_nonneg] at h3
      obtain ⟨w, hw, hw'⟩ := (infDist_lt_iff ⟨_, h0 _⟩).1 h3
      have h5 := hn.2.2 w hw
      rw [← dist_eq_norm] at h5
      have := dist_triangle w z (x n)
      rw [dist_comm w z, dist_comm z (x n)] at this
      linarith

end MLC.Ident
