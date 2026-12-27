/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.ReturnDomain

@[expose] public section

/-! # LemmaA2, Symmetric Domains

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 15. The second case, Step 5: symmetries of the domain of convergence -/

lemma inj_near {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} (hF : ∀ i, Differentiable ℂ (F i)) {x : ℂ} (h : IdAt l F x) :
    ∃ r > 0, ∀ᶠ i in l, InjOn (F i) (ball x r) := by
  obtain ⟨r, hr, h⟩ := h
  refine ⟨r / 2, by positivity, ?_⟩
  filter_upwards [h (r / 8) (by positivity)] with i hi
  have h1 : ∀ y ∈ ball x (r / 2), ‖deriv (fun x => F i x - x) y‖ ≤ 1 / 2 := fun y hy => by
    have := norm_deriv_le_of_forall_mem_sphere_norm_le (f := fun x => F i x - x) (c := y) (R := r / 4) (by positivity)
      (((hF i).sub differentiable_id).diffContOnCl) (C := r / 8) fun w hw => hi w (by
        rw [mem_ball] at hy ⊢
        rw [mem_sphere] at hw
        linarith [dist_triangle w y x])
    refine this.trans ?_
    rw [div_le_iff₀ (by positivity)]; linarith
  intro y hy w hw hyw
  have h2 := (convex_ball x (r / 2)).norm_image_sub_le_of_norm_deriv_le (f := fun x => F i x - x)
    (fun s _ => ((hF i).sub differentiable_id) s) h1 hw hy
  rw [hyw, show F i w - y - (F i w - w) = -(y - w) by ring, norm_neg] at h2
  have := norm_nonneg (y - w)
  exact sub_eq_zero.1 (norm_eq_zero.1 (by linarith))

lemma idAt_tendsto {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {x : ℂ} (h : IdAt l F x) {u : ι → ℂ}
    (hu : Tendsto u l (𝓝 x)) : Tendsto (fun i => F i (u i)) l (𝓝 x) := by
  obtain ⟨r, hr, h⟩ := h
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [h (ε / 2) (by positivity), hu.eventually (ball_mem_nhds x hr),
    hu.eventually (ball_mem_nhds x (half_pos hε))] with i h1 h2 h3
  have h3 : dist (u i) x < ε / 2 := h3
  have := h1 _ h2
  rw [← dist_eq_norm] at this
  linarith [dist_triangle (F i (u i)) (u i) x]

section one
variable {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j : ℕ}

/-- The partial return `Ψ⁻¹ ∘ f^m ∘ Ψ`. -/
noncomputable def FF (B : Cycle c p) (j m : ℕ) (x : ℂ) : ℂ := PsiI B j 0 ((f c)^[m] (Psi B j 0 x))

lemma FF_diff (m : ℕ) : Differentiable ℂ (FF B j m) :=
  (differentiable_PsiI B 0).comp ((diff_iter m).comp (differentiable_Psi B 0))

lemma FF_comp (hμ : B.mult ≠ 0) (hj : ell B j ≠ 0) (m k : ℕ) (x : ℂ) : FF B j m (FF B j k x) = FF B j (m + k) x := by
  rw [FF, FF, Psi_PsiI B hμ hj, ← Function.iterate_add_apply, FF]

lemma FF_p (x : ℂ) : FF B j p x = GG B j x := rfl

lemma FF_inj (hμ : B.mult ≠ 0) (hj : ell B j ≠ 0) {m : ℕ} (hm : m ≤ p) {A : Set ℂ} (h : InjOn (GG B j) A) :
    InjOn (FF B j m) A := fun x hx y hy hxy => h hx hy (by
  have h1 : ∀ z, FF B j (p - m) (FF B j m z) = GG B j z := fun z => by
    rw [FF_comp hμ hj, ← FF_p, Nat.sub_add_cancel hm]
  rw [← h1, ← h1, hxy])

lemma FF_zero (m : ℕ) : FF B j m 0 = PsiI B j 0 (pt B m) := by rw [FF, Psi_zero, iter_pt, zero_add]

lemma FF_mark (hμ : B.mult ≠ 0) (hj : ell B j ≠ 0) (m k : ℕ) :
    FF B j m (PsiI B j 0 (pt B k)) = PsiI B j 0 (pt B (k + m)) := by rw [FF, Psi_PsiI B hμ hj, iter_pt]

lemma FF_eq (hμ : B.mult ≠ 0) (hj : ell B j ≠ 0) (m : ℕ) (x : ℂ) :
    FF B j m x = PsiI B j 0 (pt B m) + Dm B m * TT B j m x := partial_eq hμ hj m x

/-- The derivatives of the partial returns, from transport along `B`. -/
lemma Dm_bounds (hp : 2 ≤ p) {ρ₀ C : ℝ} (hρ : 0 < ρ₀) (hC : 1 ≤ C) (tr : Transport B ρ₀ C) {m : ℕ} (hm : m ≤ p) :
    C⁻¹ * (sp B m / sp B 0) ≤ ‖Dm B m‖ ∧ ‖Dm B m‖ ≤ C * (sp B m / sp B 0) := by
  have h0 := sp_pos (B := B) hp 0
  have hs := sp_pos (B := B) hp m
  have hC0 : 0 < C := by linarith
  rcases Nat.eq_zero_or_pos m with rfl | hm0
  · rw [Dm_zero, norm_one, div_self h0.ne', mul_one, mul_one]
    exact ⟨inv_le_one_of_one_le₀ hC, hC⟩
  have hd : HasDerivAt (f c)^[m] (Dm B m) (pt B 0) := ((diff_iter m) _).hasDerivAt
  have hl := hd.tendsto_slope.norm
  have hev : ∀ᶠ z in 𝓝[≠] pt B 0, C⁻¹ * (sp B m / sp B 0) ≤ ‖slope (f c)^[m] (pt B 0) z‖ ∧
      ‖slope (f c)^[m] (pt B 0) z‖ ≤ C * (sp B m / sp B 0) := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (ball_mem_nhds (pt B 0) (mul_pos hρ h0))] with z hz hzb
    obtain ⟨-, h1, h2⟩ := tr.bound 0 m hm0 hm z hzb
    have h3 : 0 < ‖z - pt B 0‖ := norm_pos_iff.2 (sub_ne_zero.2 hz)
    rw [zero_add] at h1 h2
    have h4 : ‖slope (f c)^[m] (pt B 0) z‖ = ‖(f c)^[m] z - pt B m‖ / ‖z - pt B 0‖ := by
      rw [slope_def_field, norm_div, iter_pt, zero_add]
    rw [h4]
    constructor
    · rw [le_div_iff₀ h3]
      calc C⁻¹ * (sp B m / sp B 0) * ‖z - pt B 0‖ = C⁻¹ * (‖z - pt B 0‖ / sp B 0) * sp B m := by ring
        _ ≤ ‖(f c)^[m] z - pt B m‖ / sp B m * sp B m := by gcongr
        _ = _ := div_mul_cancel₀ _ hs.ne'
    · rw [div_le_iff₀ h3]
      calc ‖(f c)^[m] z - pt B m‖ = ‖(f c)^[m] z - pt B m‖ / sp B m * sp B m := (div_mul_cancel₀ _ hs.ne').symm
        _ ≤ C * (‖z - pt B 0‖ / sp B 0) * sp B m := by gcongr
        _ = _ := by ring
  exact ⟨ge_of_tendsto hl (hev.mono fun _ h => h.1), le_of_tendsto hl (hev.mono fun _ h => h.2)⟩

end one

section seq
variable {T : CuspTheory} {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ℕ → ℕ} {Y : ℕ → Finset ℂ} {c₃ : ℝ}

/-- `W`: the component of `0` of the set where `G → id`. It contains `Ω`, and it takes the place of the paper's `Ω̂`. -/
noncomputable def W0 (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) : Set ℂ :=
  connectedComponentIn {x | IdAt 𝒰 (fun n => GG (B n) (j n)) x} 0

lemma isOpen_W0 : IsOpen (W0 𝒰 B j) := (IdAt.isOpen _ _).connectedComponentIn
lemma W0_pre : IsPreconnected (W0 𝒰 B j) := isPreconnected_connectedComponentIn
lemma W0_sub {x : ℂ} (hx : x ∈ W0 𝒰 B j) : IdAt 𝒰 (fun n => GG (B n) (j n)) x := connectedComponentIn_subset _ _ hx

/-- Filled hulls of compact subsets of `W` lie in `W` (the maximum principle). -/
lemma W0_hull {K : Set ℂ} (hK : IsCompact K) (hKW : K ⊆ W0 𝒰 B j) {x : ℂ} (hx : x ∉ K)
    (hb : Bornology.IsBounded (connectedComponentIn Kᶜ x)) : x ∈ W0 𝒰 B j := by
  set V := connectedComponentIn Kᶜ x
  have hVo : IsOpen V := hK.isClosed.isOpen_compl.connectedComponentIn
  have hxV : x ∈ V := mem_connectedComponentIn hx
  have hVc : IsPreconnected V := isPreconnected_connectedComponentIn
  have hfr : frontier V ⊆ K := fun y hy => by
    by_contra hyK
    have h1 : IsOpen (connectedComponentIn Kᶜ y) := hK.isClosed.isOpen_compl.connectedComponentIn
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 (frontier_subset_closure hy) _ h1 (mem_connectedComponentIn hyK)
    have h2 : V = connectedComponentIn Kᶜ y := (connectedComponentIn_eq hz2).trans (connectedComponentIn_eq hz1).symm
    have h3 : y ∈ V := by rw [h2]; exact mem_connectedComponentIn hyK
    rw [hVo.frontier_eq] at hy
    exact hy.2 h3
  have hVI : V ⊆ {x | IdAt 𝒰 (fun n => GG (B n) (j n)) x} := fun y hy => by
    obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.1 hVo y hy
    refine ⟨r, hr, fun ε hε => ?_⟩
    filter_upwards [IdAt.compact hK (fun x hx => W0_sub (hKW hx)) hε] with n hn w hw
    refine norm_le_of_forall_mem_frontier_norm_le (f := fun w => GG (B n) (j n) w - w) hb (C := ε) ?_
      (fun z hz => hn z (hfr hz)) (subset_closure (hrV hw))
    exact ((differentiable_GG (B n)).sub differentiable_id).diffContOnCl
  have hne : (frontier V).Nonempty := by
    rw [← Set.ne_empty_iff_nonempty]
    intro h
    rcases isClopen_iff.1 (isClopen_iff_frontier_eq_empty.2 h) with h1 | h1
    · rw [h1] at hxV; exact hxV
    · rw [h1] at hb; exact NormedSpace.unbounded_univ ℝ ℂ hb
  obtain ⟨y, hy⟩ := hne
  obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 (frontier_subset_closure hy) _ isOpen_W0 (hKW (hfr hy))
  have h0 : W0 𝒰 B j = connectedComponentIn {x | IdAt 𝒰 (fun n => GG (B n) (j n)) x} z := connectedComponentIn_eq hz1
  rw [h0]
  exact hVc.subset_connectedComponentIn hz2 hVI hxV

namespace Setting
variable (S : Setting T 𝒰 B j Y c₃)
include S

lemma zero_mem_W0 : (0 : ℂ) ∈ W0 𝒰 B j := mem_connectedComponentIn S.hG

lemma Om_sub_W0 : Om 𝒰 B j Y c₃ ⊆ W0 𝒰 B j := by
  have hc₃ := S.sec.pos
  have h1 : IsPreconnected (ball (0 : ℂ) c₃ ∪ Om 𝒰 B j Y c₃) := by
    refine IsPreconnected.union ((c₃ / 2 : ℝ) : ℂ) ?_ ?_ (convex_ball _ _).isPreconnected isPreconnected_connectedComponentIn
    · rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg (by positivity)]; linarith
    · refine S.punct_sub ⟨?_, by simp [hc₃.ne']⟩
      rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg (by positivity)]; linarith
  refine subset_union_right.trans (h1.subset_connectedComponentIn (Or.inl (mem_ball_self hc₃)) ?_)
  rintro x (hx | hx)
  · by_cases h0 : x = 0
    · rw [h0]; exact S.hG
    · exact S.Om_idAt x (S.punct_sub ⟨hx, h0⟩)
  · exact S.Om_idAt x hx

/-- The maps `T_m` are locally bounded on `W`, uniformly in `m`. -/
theorem TT_bdd : ∀ x ∈ W0 𝒰 B j, ∃ r > 0, ∃ C : ℝ, ∀ᶠ n in 𝒰, ∀ m ≤ p n, ∀ y ∈ ball x r, ‖TT (B n) (j n) m y‖ ≤ C := by
  have hinj : ∀ x, IdAt 𝒰 (fun n => GG (B n) (j n)) x → ∃ r > 0, ∀ᶠ n in 𝒰, ∀ m ≤ p n, InjOn (TT (B n) (j n) m) (ball x r) :=
    fun x hx => by
      obtain ⟨r, hr, h⟩ := inj_near (fun n => differentiable_GG (B n)) hx
      refine ⟨r, hr, ?_⟩
      filter_upwards [h, S.ev] with n h1 h2 m hm using TT_inj (B n) h2.2.2 (S.hj n) hm h1
  refine W0_pre.subset_of_closure_inter_subset (u := {x | ∃ r > 0, ∃ C : ℝ, ∀ᶠ n in 𝒰, ∀ m ≤ p n, ∀ y ∈ ball x r,
    ‖TT (B n) (j n) m y‖ ≤ C}) ?_ ⟨0, S.zero_mem_W0, ?_⟩ ?_
  · rw [Metric.isOpen_iff]
    rintro x ⟨r, hr, C, h⟩
    exact ⟨r / 2, by positivity, fun y hy => ⟨r / 2, by positivity, C, h.mono fun n hn m hm w hw => hn m hm w (by
      rw [mem_ball] at *; linarith [dist_triangle w y x])⟩⟩
  · obtain ⟨r, hr, h⟩ := inj_near (fun n => differentiable_GG (B n)) S.hG
    refine ⟨r / 2, by positivity, 3 * r, ?_⟩
    filter_upwards [h, S.ev] with n h1 h2 m hm y hy
    rw [mem_ball_zero_iff] at hy
    have h3 := TT_near (B n) h2.2.2 (S.hj n) hm hr h1 hy
    have h4 : 10 * ‖y‖ ^ 2 / r ≤ 5 / 2 * r := by
      rw [div_le_iff₀ hr]
      have : ‖y‖ ^ 2 ≤ (r / 2) ^ 2 := by gcongr
      nlinarith
    have h5 := norm_add_le (TT (B n) (j n) m y - y) y
    rw [sub_add_cancel] at h5
    linarith
  · rintro x ⟨hxc, hxW⟩
    obtain ⟨r, hr, h1⟩ := hinj x (W0_sub hxW)
    obtain ⟨x', ⟨s, hs, C, h2⟩, hxx'⟩ := Metric.mem_closure_iff.1 hxc (r / 8) (by positivity)
    set s' := s / 2
    have hs' : 0 < s' := by positivity
    refine ⟨r / 8, by positivity, C + C / s' * r + 10 * (C / s') * r, ?_⟩
    filter_upwards [h1, h2] with n h3 h4 m hm y hy
    have hb : ∀ w ∈ closedBall x' s', ‖TT (B n) (j n) m w‖ ≤ C := fun w hw =>
      h4 m hm w (closedBall_subset_ball (by simp only [s']; linarith) hw)
    have hC : 0 ≤ C := (norm_nonneg _).trans (hb x' (mem_closedBall_self hs'.le))
    have hD : ‖deriv (TT (B n) (j n) m) x'‖ ≤ C / s' := norm_deriv_le_of_forall_mem_sphere_norm_le hs'
      (differentiable_TT (B n) m).diffContOnCl fun w hw => hb w (sphere_subset_closedBall hw)
    have hsub : ∀ u ∈ ball (0 : ℂ) (r / 2), x' + u ∈ ball x r := fun u hu => by
      rw [mem_ball_zero_iff] at hu
      rw [mem_ball_iff_norm]
      rw [dist_comm, dist_eq_norm] at hxx'
      have := norm_add_le (x' - x) u
      rw [show x' - x + u = x' + u - x by ring] at this; linarith
    have hy' : ‖y - x'‖ < r / 2 / 2 := by
      rw [mem_ball_iff_norm] at hy
      rw [dist_eq_norm] at hxx'
      have := norm_sub_le_norm_sub_add_norm_sub y x x'
      linarith
    have hder : HasDerivAt (fun u => TT (B n) (j n) m (x' + u) - TT (B n) (j n) m x') (deriv (TT (B n) (j n) m) x') 0 := by
      have h5 : HasDerivAt (TT (B n) (j n) m) (deriv (TT (B n) (j n) m) x') (x' + 0) := by
        rw [add_zero]; exact ((differentiable_TT (B n) m) x').hasDerivAt
      simpa using (h5.comp_const_add x' 0).sub_const (TT (B n) (j n) m x')
    have h5 := Near.near_affine (F := fun u => TT (B n) (j n) m (x' + u) - TT (B n) (j n) m x') (L := r / 2) (by positivity)
      (((differentiable_TT (B n) m).comp (by fun_prop)).sub_const _).differentiableOn
      (fun a ha b hb hab => add_left_cancel (h3 m hm (hsub a ha) (hsub b hb) (by simpa using hab))) (by simp) hy'
    rw [hder.deriv, add_sub_cancel] at h5
    set D := deriv (TT (B n) (j n) m) x'
    have h6 : 10 * ‖D‖ * ‖y - x'‖ ^ 2 / (r / 2) ≤ 10 * (C / s') * r := by
      have h7 : ‖y - x'‖ ^ 2 ≤ r * (r / 2) := by nlinarith [norm_nonneg (y - x')]
      calc 10 * ‖D‖ * ‖y - x'‖ ^ 2 / (r / 2) ≤ 10 * ‖D‖ * (r * (r / 2)) / (r / 2) := by gcongr
        _ = 10 * ‖D‖ * r := by field_simp
        _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith) hr.le
    have h8 : ‖D * (y - x')‖ ≤ C / s' * r := by rw [norm_mul]; gcongr; linarith
    have h9 := hb x' (mem_closedBall_self hs'.le)
    calc ‖TT (B n) (j n) m y‖ = ‖(TT (B n) (j n) m y - TT (B n) (j n) m x' - D * (y - x')) + D * (y - x') +
          TT (B n) (j n) m x'‖ := by ring_nf
      _ ≤ _ := norm_add₃_le
      _ ≤ _ := by linarith

/-- The derivatives `(f^m)'(b_0)` are bounded below, and above if the mark of `b_m` is bounded. -/
lemma Dm_bdd : ∃ C : ℝ, 1 ≤ C ∧ ∀ᶠ n in 𝒰, ∀ m ≤ p n, C⁻¹ ≤ ‖Dm (B n) m‖ ∧
    ‖Dm (B n) m‖ ≤ C * (1 + ‖PsiI (B n) (j n) 0 (pt (B n) m)‖) := by
  obtain ⟨ρ₀, C, hρ, hC, h⟩ := S.tr
  refine ⟨C, hC, h.mono fun n tr m hm => ?_⟩
  obtain ⟨h1, h2⟩ := Dm_bounds (S.hp n) hρ hC tr hm
  have hl := S.ell_pos n
  have hs0 : sp (B n) 0 = ‖ell (B n) (j n)‖ := le_antisymm (sp_le (pt_mem _ _) (S.ptj_ne n)) (S.ell_le_sp n 0)
  have hC0 : 0 < C := by linarith
  rw [hs0] at h1 h2
  constructor
  · refine le_trans ?_ h1
    exact le_mul_of_one_le_right (by positivity) ((one_le_div hl).2 (S.ell_le_sp n m))
  · refine h2.trans (mul_le_mul_of_nonneg_left ?_ hC0.le)
    rw [norm_PsiI0]
    by_cases h3 : pt (B n) m = pt (B n) 0
    · have : sp (B n) m = sp (B n) 0 := by rw [sp, sp, h3]
      rw [this, hs0, div_self hl.ne', h3]; simp
    · refine le_add_of_nonneg_of_le zero_le_one ?_
      gcongr
      rw [norm_sub_rev]; exact sp_le (pt_mem _ _) (Ne.symm h3)

end Setting

/-- A family of partial returns, given by indices `m`, that converges to a map `g` of `W` into itself. -/
structure IsSym (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j m : ℕ → ℕ) (a : ℂ) (g : ℂ → ℂ) : Prop where
  le : ∀ᶠ n in 𝒰, m n ≤ p n
  lim : Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) 𝒰 (𝓝 a)
  conv : TendstoLocallyUniformlyOn (fun n => FF (B n) (j n) (m n)) g 𝒰 (W0 𝒰 B j)
  diff : DifferentiableOn ℂ g (W0 𝒰 B j)
  maps : MapsTo g (W0 𝒰 B j) (W0 𝒰 B j)
  zero : g 0 = a

namespace Setting
variable (S : Setting T 𝒰 B j Y c₃)
include S

/-- The limits of the partial returns whose marks converge. If one limit value lies in `W`, all do. -/
theorem exists_sym {m : ℕ → ℕ} (hm : ∀ᶠ n in 𝒰, m n ≤ p n) {a : ℂ}
    (ha : Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) 𝒰 (𝓝 a)) {y : ℕ → ℂ} {y₀ x₀ : ℂ} (hy₀ : y₀ ∈ W0 𝒰 B j)
    (hy : Tendsto y 𝒰 (𝓝 y₀)) (hx₀ : x₀ ∈ W0 𝒰 B j) (hx : Tendsto (fun n => FF (B n) (j n) (m n) (y n)) 𝒰 (𝓝 x₀)) :
    ∃ g, IsSym 𝒰 B j m a g := by
  obtain ⟨C, hC, hD⟩ := S.Dm_bdd
  have hC0 : 0 < C := by linarith
  have hW := isOpen_W0 (𝒰 := 𝒰) (B := B) (j := j)
  -- the limit of the derivatives
  have hDb : ∀ᶠ n in 𝒰, ‖Dm (B n) (m n)‖ ≤ C * (2 + ‖a‖) := by
    filter_upwards [hD, hm, ha.norm.eventually_le_const (show ‖a‖ < ‖a‖ + 1 by linarith)] with n h1 h2 h3
    exact (h1 _ h2).2.trans (mul_le_mul_of_nonneg_left (by linarith) hC0.le)
  obtain ⟨η, hη, -⟩ := exists_lim hDb
  have hη0 : η ≠ 0 := by
    have h1 : C⁻¹ ≤ ‖η‖ := ge_of_tendsto hη.norm (by filter_upwards [hD, hm] with n h1 h2 using (h1 _ h2).1)
    exact norm_pos_iff.1 (lt_of_lt_of_le (by positivity) h1)
  -- the limit of the maps `T_m`
  obtain ⟨τ, hτ, hTτ⟩ := montel (𝒰 := 𝒰) hW (F := fun n => TT (B n) (j n) (m n)) fun x hx => by
    obtain ⟨r, hr, M, h⟩ := S.TT_bdd x hx
    refine ⟨r, hr, M, ?_⟩
    filter_upwards [h, hm] with n h1 h2 using ⟨(differentiable_TT (B n) _).differentiableOn, h1 _ h2⟩
  have hτ' : ∀ x ∈ W0 𝒰 B j, deriv τ x ≠ 0 := by
    have h1 := hTτ.deriv (Eventually.of_forall fun n => (differentiable_TT (B n) (m n)).differentiableOn) hW
    refine (hurwitz hW W0_pre h1 (hτ.deriv hW) fun x hx => ?_).resolve_right fun h => ?_
    · obtain ⟨r, hr, h⟩ := inj_near (fun n => differentiable_GG (B n)) (W0_sub hx)
      refine ⟨r, hr, ?_⟩
      filter_upwards [h, S.ev, hm] with n h1 h2 h3
      refine ⟨((differentiable_TT (B n) (m n)).differentiableOn.deriv isOpen_univ).mono (subset_univ _), fun w hw => ?_⟩
      exact Koebe.deriv_ne_zero_of_injOn isOpen_ball (differentiable_TT (B n) (m n)).differentiableOn
        (TT_inj (B n) h2.2.2 (S.hj n) h3 h1) hw
    · have h2 := h1.tendsto_at S.zero_mem_W0
      rw [h 0 S.zero_mem_W0] at h2
      have h3 : Tendsto (fun n => deriv (TT (B n) (j n) (m n)) 0) 𝒰 (𝓝 1) :=
        tendsto_const_nhds.congr' (S.ev.mono fun n h => (deriv_TT (B n) h.2.2 (S.hj n) _).symm)
      exact zero_ne_one (tendsto_nhds_unique h2 h3)
  set g : ℂ → ℂ := fun x => a + η * τ x
  have hg : DifferentiableOn ℂ g (W0 𝒰 B j) := (hτ.const_mul η).const_add a
  have hτ0 : τ 0 = 0 := tendsto_nhds_unique (hTτ.tendsto_at S.zero_mem_W0) (by simp only [TT_zero]; exact tendsto_const_nhds)
  have hconv : TendstoLocallyUniformlyOn (fun n => FF (B n) (j n) (m n)) g 𝒰 (W0 𝒰 B j) := by
    rw [Metric.tendstoLocallyUniformlyOn_iff] at hTτ ⊢
    intro ε hε x hx
    obtain ⟨r, hr, M, hM⟩ := S.TT_bdd x hx
    set M' := max M 1
    have hM' : 0 < M' := lt_of_lt_of_le one_pos (le_max_right _ _)
    obtain ⟨t, ht, h⟩ := hTτ (ε / (3 * ‖η‖)) (by have := norm_pos_iff.2 hη0; positivity) x hx
    refine ⟨t ∩ ball x r, inter_mem ht (nhdsWithin_le_nhds (ball_mem_nhds _ hr)), ?_⟩
    filter_upwards [h, hM, hm, S.ev, ha.eventually (ball_mem_nhds a (show 0 < ε / 3 by positivity)),
      hη.eventually (ball_mem_nhds η (show 0 < ε / (3 * M') by positivity))] with n h1 h2 h3 h4 h5 h6 y hy
    have h5 : dist (PsiI (B n) (j n) 0 (pt (B n) (m n))) a < ε / 3 := h5
    have h6 : dist (Dm (B n) (m n)) η < ε / (3 * M') := h6
    have h7 := h1 y hy.1
    have h8 := (h2 _ h3 y hy.2).trans (le_max_left _ (1 : ℝ))
    rw [dist_comm, dist_eq_norm] at h7 ⊢
    rw [dist_eq_norm] at h5 h6
    rw [FF_eq h4.2.2 (S.hj n)]
    set u := PsiI (B n) (j n) 0 (pt (B n) (m n))
    set D := Dm (B n) (m n)
    set t := TT (B n) (j n) (m n) y
    have e1 : ‖(D - η) * t‖ ≤ ε / 3 := by
      rw [norm_mul]
      calc ‖D - η‖ * ‖t‖ ≤ ε / (3 * M') * M' := by gcongr
        _ = ε / 3 := by field_simp
    have e2 : ‖η * (t - τ y)‖ < ε / 3 := by
      rw [norm_mul]
      have := norm_pos_iff.2 hη0
      calc ‖η‖ * ‖t - τ y‖ < ‖η‖ * (ε / (3 * ‖η‖)) := by gcongr
        _ = ε / 3 := by field_simp
    calc ‖u + D * t - (a + η * τ y)‖ = ‖(u - a) + (D - η) * t + η * (t - τ y)‖ := by ring_nf
      _ ≤ _ := norm_add₃_le
      _ < ε := by linarith
  have hg' : ∀ x ∈ W0 𝒰 B j, deriv g x ≠ 0 := fun x hx => by
    have h1 := (hτ.differentiableAt (hW.mem_nhds hx)).hasDerivAt
    rw [((h1.const_mul η).const_add a).deriv]
    exact mul_ne_zero hη0 (hτ' x hx)
  -- the limit values are points where `G → id`
  have hgI : ∀ x ∈ W0 𝒰 B j, IdAt 𝒰 (fun n => GG (B n) (j n)) (g x) := fun x hx => by
    obtain ⟨r, hr, hrW⟩ := Metric.isOpen_iff.1 hW x hx
    have hgx : HasDerivAt g (deriv g x) x := (hg.differentiableAt (hW.mem_nhds hx)).hasDerivAt
    obtain ⟨s, hs, hsne⟩ : ∃ s > 0, ∀ y ∈ ball x s, y ≠ x → g y ≠ g x := by
      have h1 := hgx.eventually_ne (hg' x hx) (c := g x)
      rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff_ball] at h1
      exact h1
    set q := min r s / 3
    have hq : 0 < q := by positivity
    have hqr : 2 * q < r := by have := min_le_left r s; simp only [q]; linarith
    have hqs : q < s := by have := min_le_right r s; simp only [q]; linarith
    have hqW : closedBall x (2 * q) ⊆ W0 𝒰 B j := (closedBall_subset_ball hqr).trans hrW
    have hq1 : closedBall x q ⊆ closedBall x (2 * q) := closedBall_subset_closedBall (by linarith)
    have hgc : ContinuousOn g (closedBall x (2 * q)) := hg.continuousOn.mono hqW
    -- the maps are far from the center value on the circle
    obtain ⟨e, he, hemin⟩ : ∃ e > 0, ∀ y ∈ sphere x q, e ≤ ‖g y - g x‖ := by
      obtain ⟨y, hy, hmin⟩ := (isCompact_sphere x q).exists_isMinOn (NormedSpace.sphere_nonempty.2 hq.le)
        (f := fun y => ‖g y - g x‖) ((hgc.mono (sphere_subset_closedBall.trans hq1)).sub continuousOn_const).norm
      refine ⟨_, norm_pos_iff.2 (sub_ne_zero.2 (hsne y ?_ ?_)), fun z hz => hmin hz⟩
      · rw [mem_ball, mem_sphere.1 hy]; exact hqs
      · rintro rfl
        rw [mem_sphere, dist_self] at hy; exact hq.ne hy
    have hu := (tendstoLocallyUniformlyOn_iff_forall_isCompact hW).1 hconv _ hqW (isCompact_closedBall _ _)
    rw [Metric.tendstoUniformlyOn_iff] at hu
    have huc := (isCompact_closedBall x (2 * q)).uniformContinuousOn_of_continuous hgc
    rw [Metric.uniformContinuousOn_iff] at huc
    refine ⟨e / 8, by positivity, fun ε hε => ?_⟩
    obtain ⟨δ, hδ, hδ'⟩ := huc (ε / 3) (by positivity)
    obtain ⟨r₁, hr₁, hinj⟩ := inj_near (fun n => differentiable_GG (B n)) (W0_sub hx)
    filter_upwards [hu (e / 8) (by positivity), hu (ε / 3) (by positivity), hinj, hm, S.ev,
      IdAt.compact (isCompact_closedBall x q) (fun z hz => W0_sub (hqW (hq1 hz))) (show 0 < min (δ / 2) q by positivity)]
      with n h1 h2 h3 h4 h5 h6 w hw
    set P := FF (B n) (j n) (m n)
    have hx0 : x ∈ closedBall x (2 * q) := mem_closedBall_self (by positivity)
    have e1 := h1 x hx0
    rw [dist_eq_norm] at e1
    have h7 : ball (P x) (e / 2 / 2) ⊆ P '' closedBall x q := by
      refine (FF_diff (m n)).diffContOnCl.ball_subset_image_closedBall hq (fun z hz => ?_) ?_
      · have e2 := h1 z (hq1 (sphere_subset_closedBall hz))
        rw [dist_eq_norm] at e2
        have e3 := hemin z hz
        have e4 : g z - g x = (g z - P z) + (P z - P x) - (g x - P x) := by ring
        rw [e4] at e3
        have e5 := e3.trans (norm_sub_le _ _)
        have e6 := norm_add_le (g z - P z) (P z - P x)
        change _ ≤ ‖P z - P x‖
        linarith
      · have h8 : ∀ᶠ z in 𝓝[≠] x, P z ≠ P x := by
          filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (ball_mem_nhds _ hr₁)] with z hz hzu h9
          exact hz (FF_inj h5.2.2 (S.hj n) h4 h3 hzu (mem_ball_self hr₁) h9)
        exact h8.frequently.filter_mono nhdsWithin_le_nhds
    rw [mem_ball_iff_norm] at hw
    have hw' : w ∈ ball (P x) (e / 2 / 2) := by
      rw [mem_ball_iff_norm]
      have := norm_sub_le_norm_sub_add_norm_sub w (g x) (P x)
      linarith
    obtain ⟨z, hz, rfl⟩ := h7 hw'
    have h8 := h6 z hz
    have hcomm : GG (B n) (j n) (P z) = P (GG (B n) (j n) z) := by
      change FF (B n) (j n) (p n) (FF (B n) (j n) (m n) z) = FF (B n) (j n) (m n) (FF (B n) (j n) (p n) z)
      rw [FF_comp h5.2.2 (S.hj n), FF_comp h5.2.2 (S.hj n), add_comm]
    rw [hcomm]
    set z' := GG (B n) (j n) z
    have hz2 : z' ∈ closedBall x (2 * q) := by
      rw [mem_closedBall, dist_eq_norm] at hz ⊢
      have := norm_sub_le_norm_sub_add_norm_sub z' z x
      have := h8.trans (min_le_right _ _)
      linarith
    have a1 := h2 z' hz2
    have a2 := h2 z (hq1 hz)
    have a3 := hδ' z' hz2 z (hq1 hz) (by rw [dist_eq_norm]; exact lt_of_le_of_lt (h8.trans (min_le_left _ _)) (by linarith))
    rw [dist_eq_norm] at a1 a2 a3
    have a4 : P z' - P z = (g z' - g z) - (g z' - P z') + (g z - P z) := by ring
    rw [a4]
    have a5 := norm_add_le (g z' - g z - (g z' - P z')) (g z - P z)
    have a6 := norm_sub_le (g z' - g z) (g z' - P z')
    linarith
  have hgW : MapsTo g (W0 𝒰 B j) (W0 𝒰 B j) := by
    have h1 : IsPreconnected (g '' W0 𝒰 B j) := W0_pre.image _ hg.continuousOn
    have h2 : g y₀ = x₀ := by
      refine tendsto_nhds_unique (hconv.tendsto_comp (hg.continuousOn y₀ hy₀) hy₀ ?_) hx
      rw [hW.nhdsWithin_eq hy₀]; exact hy
    have h3 : W0 𝒰 B j = connectedComponentIn {x | IdAt 𝒰 (fun n => GG (B n) (j n)) x} x₀ := connectedComponentIn_eq hx₀
    intro x hx
    rw [h3]
    refine h1.subset_connectedComponentIn ⟨y₀, hy₀, h2⟩ ?_ (mem_image_of_mem _ hx)
    rintro _ ⟨z, hz, rfl⟩
    exact hgI z hz
  exact ⟨g, hm, ha, hconv, hg, hgW, by simp only [g, hτ0]; ring⟩

omit S in
lemma _root_.MLC.Ident.IsSym.tendsto {m : ℕ → ℕ} {a : ℂ} {g : ℂ → ℂ} (h : IsSym 𝒰 B j m a g) {u : ℕ → ℂ} {x : ℂ}
    (hx : x ∈ W0 𝒰 B j) (hu : Tendsto u 𝒰 (𝓝 x)) : Tendsto (fun n => FF (B n) (j n) (m n) (u n)) 𝒰 (𝓝 (g x)) :=
  h.conv.tendsto_comp (h.diff.continuousOn x hx) hx (by rw [isOpen_W0.nhdsWithin_eq hx]; exact hu)

omit S in
lemma _root_.MLC.Ident.IsSym.mem {m : ℕ → ℕ} {a : ℂ} {g : ℂ → ℂ} (h : IsSym 𝒰 B j m a g) (h0 : (0 : ℂ) ∈ W0 𝒰 B j) :
    a ∈ W0 𝒰 B j := by rw [← h.zero]; exact h.maps h0

/-- Symmetries commute. -/
lemma sym_comm {m k : ℕ → ℕ} {a b : ℂ} {g h : ℂ → ℂ} (hg : IsSym 𝒰 B j m a g) (hh : IsSym 𝒰 B j k b h) :
    ∀ x ∈ W0 𝒰 B j, g (h x) = h (g x) := fun x hx => by
  have h1 := hg.tendsto (hh.maps hx) (hh.tendsto hx tendsto_const_nhds)
  have h2 := hh.tendsto (hg.maps hx) (hg.tendsto hx tendsto_const_nhds)
  refine tendsto_nhds_unique h1 (h2.congr' ?_)
  filter_upwards [S.ev] with n h3
  rw [FF_comp h3.2.2 (S.hj n), FF_comp h3.2.2 (S.hj n), add_comm]

/-- The inverse of a symmetry is a symmetry. -/
theorem sym_inv {m : ℕ → ℕ} {a : ℂ} {g : ℂ → ℂ} (hg : IsSym 𝒰 B j m a g) : ∃ (k : ℕ → ℕ) (b : ℂ) (h : ℂ → ℂ),
    IsSym 𝒰 B j k b h ∧ (∀ x ∈ W0 𝒰 B j, h (g x) = x) ∧ ∀ x ∈ W0 𝒰 B j, g (h x) = x := by
  obtain ⟨C, hC, hD⟩ := S.Dm_bdd
  have hC0 : 0 < C := by linarith
  have hW := isOpen_W0 (𝒰 := 𝒰) (B := B) (j := j)
  have haW := hg.mem S.zero_mem_W0
  set k : ℕ → ℕ := fun n => p n - m n with hk
  have hkp : ∀ᶠ n in 𝒰, k n ≤ p n := Eventually.of_forall fun n => Nat.sub_le _ _
  set u : ℕ → ℂ := fun n => PsiI (B n) (j n) 0 (pt (B n) (m n)) with hu
  have hu0 : ∀ᶠ n in 𝒰, FF (B n) (j n) (k n) (u n) = 0 := by
    filter_upwards [S.ev, hg.le] with n h1 h2
    rw [hu, FF_mark h1.2.2 (S.hj n), hk, Nat.add_sub_cancel' h2, pt_p, PsiI_pt]
  -- `D_k` is bounded, because `(T_k)'` does not degenerate at the mark
  obtain ⟨τ, hτ, hTτ⟩ := montel (𝒰 := 𝒰) hW (F := fun n => TT (B n) (j n) (k n)) fun x hx => by
    obtain ⟨r, hr, M, h⟩ := S.TT_bdd x hx
    refine ⟨r, hr, M, ?_⟩
    filter_upwards [h] with n h1 using ⟨(differentiable_TT (B n) _).differentiableOn, h1 _ (Nat.sub_le _ _)⟩
  have h1 := hTτ.deriv (Eventually.of_forall fun n => (differentiable_TT (B n) (k n)).differentiableOn) hW
  have hτ' : ∀ x ∈ W0 𝒰 B j, deriv τ x ≠ 0 := by
    refine (hurwitz hW W0_pre h1 (hτ.deriv hW) fun x hx => ?_).resolve_right fun h => ?_
    · obtain ⟨r, hr, h⟩ := inj_near (fun n => differentiable_GG (B n)) (W0_sub hx)
      refine ⟨r, hr, ?_⟩
      filter_upwards [h, S.ev] with n h1 h2
      refine ⟨((differentiable_TT (B n) (k n)).differentiableOn.deriv isOpen_univ).mono (subset_univ _), fun w hw => ?_⟩
      exact Koebe.deriv_ne_zero_of_injOn isOpen_ball (differentiable_TT (B n) (k n)).differentiableOn
        (TT_inj (B n) h2.2.2 (S.hj n) (Nat.sub_le _ _) h1) hw
    · have h2 := h1.tendsto_at S.zero_mem_W0
      rw [h 0 S.zero_mem_W0] at h2
      have h3 : Tendsto (fun n => deriv (TT (B n) (j n) (k n)) 0) 𝒰 (𝓝 1) :=
        tendsto_const_nhds.congr' (S.ev.mono fun n h => (deriv_TT (B n) h.2.2 (S.hj n) _).symm)
      exact zero_ne_one (tendsto_nhds_unique h2 h3)
  have h2 : Tendsto (fun n => deriv (TT (B n) (j n) (k n)) (u n)) 𝒰 (𝓝 (deriv τ a)) :=
    h1.tendsto_comp ((hτ.deriv hW).continuousOn a haW) haW (by rw [hW.nhdsWithin_eq haW]; exact hg.lim)
  -- the product of the two derivatives is the multiplier
  have h3 : ∀ᶠ n in 𝒰, Dm (B n) (k n) * deriv (TT (B n) (j n) (k n)) (u n) * Dm (B n) (m n) = (B n).mult := by
    filter_upwards [S.ev, hg.le] with n g1 g2
    have e1 : HasDerivAt (FF (B n) (j n) (k n)) (Dm (B n) (k n) * deriv (TT (B n) (j n) (k n)) (u n)) (u n) := by
      rw [show FF (B n) (j n) (k n) = fun x => PsiI (B n) (j n) 0 (pt (B n) (k n)) + Dm (B n) (k n) * TT (B n) (j n) (k n) x
        from funext (FF_eq g1.2.2 (S.hj n) _)]
      exact (((differentiable_TT (B n) (k n)) (u n)).hasDerivAt.const_mul _).const_add _
    have e2 : HasDerivAt (FF (B n) (j n) (m n)) (Dm (B n) (m n) * 1) 0 := by
      rw [show FF (B n) (j n) (m n) = fun x => PsiI (B n) (j n) 0 (pt (B n) (m n)) + Dm (B n) (m n) * TT (B n) (j n) (m n) x
        from funext (FF_eq g1.2.2 (S.hj n) _), ← deriv_TT (B n) g1.2.2 (S.hj n) (m n)]
      exact (((differentiable_TT (B n) (m n)) 0).hasDerivAt.const_mul _).const_add _
    have e3 : HasDerivAt (GG (B n) (j n)) (Dm (B n) (p n) * 1) 0 := by
      rw [show GG (B n) (j n) = fun x => PsiI (B n) (j n) 0 (pt (B n) (p n)) + Dm (B n) (p n) * TT (B n) (j n) (p n) x
        from funext (FF_eq g1.2.2 (S.hj n) _), ← deriv_TT (B n) g1.2.2 (S.hj n) (p n)]
      exact (((differentiable_TT (B n) (p n)) 0).hasDerivAt.const_mul _).const_add _
    have e4 : HasDerivAt (fun x => FF (B n) (j n) (k n) (FF (B n) (j n) (m n) x))
        (Dm (B n) (k n) * deriv (TT (B n) (j n) (k n)) (u n) * (Dm (B n) (m n) * 1)) 0 := by
      refine HasDerivAt.comp (h₂ := FF (B n) (j n) (k n)) 0 ?_ e2
      rw [FF_zero]; exact e1
    have e5 : (fun x => FF (B n) (j n) (k n) (FF (B n) (j n) (m n) x)) = GG (B n) (j n) := funext fun x => by
      rw [FF_comp g1.2.2 (S.hj n), hk, Nat.sub_add_cancel g2]; rfl
    rw [e5] at e4
    have e6 := e4.unique e3
    rw [mul_one, mul_one, Dm_p] at e6
    exact e6
  have hc : 0 < ‖deriv τ a‖ := norm_pos_iff.2 (hτ' a haW)
  have hDk : ∀ᶠ n in 𝒰, ‖Dm (B n) (k n)‖ ≤ 4 * C / ‖deriv τ a‖ := by
    have g3 : ∀ᶠ n in 𝒰, ‖(B n).mult‖ ≤ 2 := by
      have := S.hμ.norm
      rw [norm_one] at this
      exact this.eventually_le_const one_lt_two
    filter_upwards [h3, h2.norm.eventually_const_le (half_lt_self hc), g3, hD, hg.le] with n g1 g2 g3 g4 g5
    have g6 := (g4 _ g5).1
    have g7 := congrArg norm g1
    rw [norm_mul, norm_mul] at g7
    rw [le_div_iff₀ hc]
    have g8 : ‖Dm (B n) (k n)‖ * (‖deriv τ a‖ / 2) * C⁻¹ ≤ 2 := by
      refine le_trans ?_ (g7.le.trans g3)
      gcongr
    have g9 : ‖Dm (B n) (k n)‖ * (‖deriv τ a‖ / 2) * C⁻¹ * C ≤ 2 * C := by gcongr
    rw [inv_mul_cancel_right₀ hC0.ne'] at g9
    linarith
  -- so the marks of `b_k` are bounded
  obtain ⟨r, hr, M, hM⟩ := S.TT_bdd a haW
  have hvb : ∀ᶠ n in 𝒰, ‖PsiI (B n) (j n) 0 (pt (B n) (k n))‖ ≤ 4 * C / ‖deriv τ a‖ * M := by
    filter_upwards [hu0, hDk, hM, hg.lim.eventually (ball_mem_nhds a hr), S.ev] with n g1 g2 g3 g4 g5
    rw [FF_eq g5.2.2 (S.hj n)] at g1
    rw [eq_neg_of_add_eq_zero_left g1, norm_neg, norm_mul]
    have := g3 (k n) (Nat.sub_le _ _) (u n) g4
    gcongr
  obtain ⟨b, hb, -⟩ := exists_lim hvb
  obtain ⟨h, hh⟩ := S.exists_sym hkp hb haW hg.lim S.zero_mem_W0 (tendsto_const_nhds.congr' (hu0.mono fun n h => h.symm))
  refine ⟨k, b, h, hh, fun x hx => ?_, fun x hx => ?_⟩
  · refine tendsto_nhds_unique (hh.tendsto (hg.maps hx) (hg.tendsto hx tendsto_const_nhds))
      ((idAt_tendsto (W0_sub hx) tendsto_const_nhds).congr' ?_)
    filter_upwards [S.ev, hg.le] with n h3 h4
    rw [FF_comp h3.2.2 (S.hj n), hk, Nat.sub_add_cancel h4]; rfl
  · refine tendsto_nhds_unique (hg.tendsto (hh.maps hx) (hh.tendsto hx tendsto_const_nhds))
      ((idAt_tendsto (W0_sub hx) tendsto_const_nhds).congr' ?_)
    filter_upwards [S.ev, hg.le] with n h3 h4
    rw [FF_comp h3.2.2 (S.hj n), hk, Nat.add_sub_cancel' h4]; rfl

/-- Marks of different symmetries have distance at least `1`. -/
lemma sym_sep {m k : ℕ → ℕ} {a b : ℂ} {g h : ℂ → ℂ} (hg : IsSym 𝒰 B j m a g) (hh : IsSym 𝒰 B j k b h) (hab : a ≠ b) :
    1 ≤ ‖a - b‖ := by
  refine ge_of_tendsto (hg.lim.sub hh.lim).norm ?_
  filter_upwards [(hg.lim.sub hh.lim).eventually_ne (sub_ne_zero.2 hab)] with n hn
  exact (S.hcl n).marks (S.hj n) (pt_mem _ _) (pt_mem _ _) fun he => hn (by rw [he, sub_self])

end Setting

end seq

end MLC.Ident
