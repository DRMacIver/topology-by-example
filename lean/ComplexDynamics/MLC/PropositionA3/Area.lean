/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Analytic

@[expose] public section

/-! # PropositionA3, Area

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section area
open MeasureTheory

variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ} {v Q : ℂ → ℂ}

/-- passing to the limit in an integral over a compact set, with uniform bounds -/
lemma integral_le_of_lim {ι : Type*} {l : Filter ι} [l.NeBot] {K V : Set ℂ} (hK : IsCompact K) (hV : MeasurableSet V) (hKV : K ⊆ V)
    {E : ℂ → ℝ} {F G : ι → ℂ → ℝ} (hE : ContinuousOn E K)
    (hF : ∀ x ∈ K, Tendsto (fun z : ι × ℂ => F z.1 z.2) (l ×ˢ 𝓝 x) (𝓝 (E x))) (hF0 : ∀ n x, 0 ≤ F n x) {t : ℝ}
    (hG : ∀ᶠ n in l, IntegrableOn (G n) V ∧ ∫ x in V, G n x ≤ t ∧ ∀ x ∈ V, F n x ≤ G n x) : ∫ x in K, E x ≤ t := by
  have hEi : IntegrableOn E K := hE.integrableOn_compact hK
  refine le_of_forall_pos_le_add fun ε hε => ?_
  set m := volume.real K
  have hm : 0 ≤ m := measureReal_nonneg
  set e := ε / (m + 1)
  have he : 0 < e := by positivity
  -- uniform convergence
  have hu : ∀ᶠ n in l, ∀ x ∈ K, E x ≤ F n x + e := by
    have h1 : {z : ι × ℂ | z.2 ∈ K → E z.2 ≤ F z.1 z.2 + e} ∈ l ×ˢ 𝓝ˢ K := by
      refine hK.mem_prod_nhdsSet_of_forall fun x hx => ?_
      have a1 := (hF x hx).eventually (lt_mem_nhds (show E x - e / 2 < E x by linarith))
      have a2 : ∀ᶠ y in 𝓝 x, y ∈ K → E y < E x + e / 2 :=
        eventually_nhdsWithin_iff.1 ((hE x hx).eventually (gt_mem_nhds (show E x < E x + e / 2 by linarith)))
      filter_upwards [a1, tendsto_snd.eventually a2] with z b1 b2 b3
      linarith [b2 b3]
    obtain ⟨pa, a1, pb, a2, a12⟩ := eventually_prod_iff.1 h1
    filter_upwards [a1] with n hn x hx
    exact a12 hn (a2.self_of_nhdsSet x hx) hx
  obtain ⟨n, h1, g1, g2, g3⟩ := (hu.and hG).exists
  have hc : IntegrableOn (fun _ : ℂ => e) K := integrableOn_const hK.measure_lt_top.ne
  calc ∫ x in K, E x ≤ ∫ x in K, (G n x + e) :=
        setIntegral_mono_on hEi ((g1.mono_set hKV).add hc) hK.measurableSet fun x hx => (h1 x hx).trans (by gcongr; exact g3 x (hKV hx))
    _ = (∫ x in K, G n x) + m * e := by
        rw [integral_add (g1.mono_set hKV) hc, setIntegral_const, smul_eq_mul]
    _ ≤ t + ε := by
        refine _root_.add_le_add ?_ ?_
        · refine le_trans (setIntegral_mono_set g1 ?_ (Eventually.of_forall hKV)) g2
          exact (ae_restrict_iff' hV).2 (Eventually.of_forall fun x hx => (hF0 n x).trans (g3 x hx))
        · simp only [e]; rw [mul_div_assoc', div_le_iff₀ (by positivity)]; nlinarith

/-- (A.22) on a compact set without poles and zeros -/
lemma Disp.area_compact (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {θ : ℂ}
    (hθ : Tendsto (fun n => ((B n).mult - 1) / ‖(B n).mult - 1‖) 𝒰 (𝓝 θ)) {K : Set ℂ} {r d : ℝ} (hr : 0 ≤ r) (hd : 0 < d) (hK : IsCompact K)
    (hKr : K ⊆ ball 0 r) (hKS : ∀ x ∈ K, d < infDist x S ∧ Q x ≠ 0) (hc : ContinuousOn (fun x => Ed θ (SS v Q x) (Q x)) K) :
    ∫ x in K, Ed θ (SS v Q x) (Q x) ≤ cnt S r * (2 * π) := by
  have hδ0 : ∀ n, (B n).mult - 1 ≠ 0 := fun n => sub_ne_zero.2 (H.m1 n)
  set V : Set ℂ := ball 0 r ∩ {x | d < infDist x S}
  have hV : IsOpen V := isOpen_ball.inter (isOpen_lt continuous_const (continuous_infDist_pt S))
  have hm := H.mass_dfc hV hr hd (inter_subset_left.trans ball_subset_closedBall) fun x hx s hs => by
    rw [← dist_eq_norm]; exact hx.2.le.trans (infDist_le_dist_of_mem hs)
  choose! G hG using fun n (h : ∃ G : ℂ → ℝ, IntegrableOn G V ∧
    ∫ x in V, G x ≤ cnt S r * (2 * π * ‖(B n).mult - 1‖) ∧ ∀ x ∈ V, dfc (B n) (j n) x ≤ G x) => h
  refine integral_le_of_lim (l := (𝒰 : Filter ℕ)) hK hV.measurableSet (fun x hx => ⟨hKr hx, (hKS x hx).1⟩)
    (F := fun n x => dfc (B n) (j n) x / (‖(B n).mult - 1‖ * 1)) (G := fun n x => G n x / (‖(B n).mult - 1‖ * 1)) hc (fun x hx => ?_)
    (fun n x => div_nonneg (dfc_nonneg _ _ _) (by positivity)) ?_
  · refine defect_tendsto H D.nrm H.delta hδ0 D.dv D.conv hθ (fun h => ?_) (hKS x hx).2
    have := (hKS x hx).1
    rw [infDist_zero_of_mem h] at this; linarith
  · filter_upwards [hm] with n hn
    obtain ⟨g1, g2, g3⟩ := hG n hn
    have hpos : 0 < ‖(B n).mult - 1‖ := norm_pos_iff.2 (hδ0 n)
    refine ⟨g1.div_const _, ?_, fun x hx => by gcongr; exact g3 x hx⟩
    rw [integral_div, mul_one, div_le_iff₀ hpos]
    refine g2.trans (le_of_eq (by ring))

/-- **(A.22)** -/
theorem Disp.area (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) : ∃ θ : ℂ, ‖θ‖ = 1 ∧ ∀ s : ℂ → ℂ, Differentiable ℂ s →
    (∀ x ∉ S, s x = SS v Q x) → ∀ r : ℝ, 0 ≤ r → IntegrableOn (fun x => Ed θ (s x) (Q x)) (ball 0 r) ∧
      ∫ x in ball 0 r, Ed θ (s x) (Q x) ≤ cnt S r * (2 * π) := by
  have hδ0 : ∀ n, (B n).mult - 1 ≠ 0 := fun n => sub_ne_zero.2 (H.m1 n)
  obtain ⟨θ, hθ1, hθ⟩ : ∃ θ : ℂ, ‖θ‖ = 1 ∧ Tendsto (fun n => ((B n).mult - 1) / ‖(B n).mult - 1‖) 𝒰 (𝓝 θ) := by
    obtain ⟨θ, h1, h2⟩ := (isCompact_sphere (0 : ℂ) 1).ultrafilter_le_nhds (𝒰.map fun n => ((B n).mult - 1) / ‖(B n).mult - 1‖) (by
      rw [Filter.le_principal_iff]
      refine Eventually.of_forall (f := (𝒰 : Filter ℕ)) fun n => ?_
      rw [mem_sphere_zero_iff_norm, norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 (hδ0 n))])
    exact ⟨θ, by simpa using h1, h2⟩
  refine ⟨θ, hθ1, fun s hs hsS r hr => ?_⟩
  have ho := H.partC.closed.isOpen_compl
  set Z : Set ℂ := S ∪ {x | x ∉ S ∧ Q x = 0}
  have hZc : Z.Countable := D.nrm.countable H
  have hZo : IsOpen Zᶜ := by
    have : Zᶜ = Sᶜ ∩ Q ⁻¹' {0}ᶜ := by
      ext x; simp only [Z, mem_compl_iff, mem_union, mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_singleton_iff]; tauto
    rw [this]; exact D.nrm.diff.continuousOn.isOpen_inter_preimage ho isOpen_compl_singleton
  have hZcl : IsClosed Z := isOpen_compl_iff.1 hZo
  have hZne : Z.Nonempty := ⟨0, Or.inl H.partC.zero⟩
  set E : ℂ → ℝ := fun x => Ed θ (s x) (Q x)
  have hEc : ContinuousOn E Zᶜ := by
    have hQc : ContinuousOn Q Zᶜ := D.nrm.diff.continuousOn.mono fun x hx h => hx (Or.inl h)
    have hsc := hs.continuous.continuousOn (s := Zᶜ)
    refine hsc.norm.sub (ContinuousOn.div ?_ hQc.norm fun x hx h => hx (Or.inr ⟨fun h => hx (Or.inl h), norm_eq_zero.1 h⟩))
    exact Complex.continuous_re.comp_continuousOn ((continuousOn_const.mul hsc).mul (Complex.continuous_conj.comp_continuousOn hQc))
  have hZ0 : volume Z = 0 := hZc.measure_zero _
  have hae : (ball 0 r ∩ Zᶜ : Set ℂ) =ᵐ[volume] ball 0 r := by
    rw [← sdiff_eq]; exact sdiff_null_ae_eq_self hZ0
  have hint : IntegrableOn E (ball 0 r ∩ Zᶜ) := by
    obtain ⟨M, hM⟩ := (isCompact_closedBall (0 : ℂ) r).exists_bound_of_continuousOn hs.continuous.continuousOn
    refine Integrable.mono' (g := fun _ => 2 * M) (integrableOn_const ((measure_mono inter_subset_left).trans_lt measure_ball_lt_top).ne)
      ((hEc.mono inter_subset_right).aestronglyMeasurable (isOpen_ball.inter hZo).measurableSet)
      ((ae_restrict_iff' (isOpen_ball.inter hZo).measurableSet).2 (Eventually.of_forall fun x hx => ?_))
    have h1 := hM x (ball_subset_closedBall hx.1)
    have h2 := Ed_nonneg hθ1 (s x) (Q x)
    have h3 : |(θ * s x * conj (Q x)).re / ‖Q x‖| ≤ ‖s x‖ := by
      rw [abs_div, abs_norm]
      refine div_le_of_le_mul₀ (norm_nonneg _) (norm_nonneg _) ((abs_re_le_norm _).trans ?_)
      rw [norm_mul, norm_mul, hθ1, one_mul, RCLike.norm_conj]
    rw [Real.norm_of_nonneg h2, Ed]
    have := neg_abs_le ((θ * s x * conj (Q x)).re / ‖Q x‖); linarith
  refine ⟨hint.congr_set_ae hae.symm, ?_⟩
  rw [← setIntegral_congr_set hae]
  -- exhaustion
  set e : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1)
  have he : ∀ n, 0 < e n := fun n => by positivity
  have hemono : Antitone e := fun a b h => by simp only [e]; gcongr
  have hel : Tendsto e atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  set K : ℕ → Set ℂ := fun n => closedBall 0 (r - e n) ∩ {x | e n ≤ infDist x Z}
  have hKc : ∀ n, IsCompact (K n) := fun n =>
    (isCompact_closedBall _ _).inter_right (isClosed_le continuous_const (continuous_infDist_pt Z))
  have hKm : Monotone K := fun a b h x hx =>
    ⟨closedBall_subset_closedBall (by linarith [hemono h]) hx.1, (hemono h).trans hx.2⟩
  have hKZ : ∀ n, ∀ x ∈ K n, x ∈ ball 0 r ∩ Zᶜ := fun n x hx => by
    refine ⟨closedBall_subset_ball (by linarith [he n]) hx.1, fun h => ?_⟩
    have := hx.2
    simp only [mem_ofPred_eq] at this
    rw [infDist_zero_of_mem h] at this; linarith [he n]
  have hKu : ⋃ n, K n = ball 0 r ∩ Zᶜ := by
    refine Subset.antisymm (iUnion_subset fun n x hx => hKZ n x hx) fun x hx => mem_iUnion.2 ?_
    have h1 : 0 < infDist x Z := (hZcl.notMem_iff_infDist_pos hZne).1 hx.2
    have h2 : ‖x‖ < r := by simpa using hx.1
    obtain ⟨n, h3, h4⟩ := ((hel.eventually (gt_mem_nhds h1)).and (hel.eventually (gt_mem_nhds (sub_pos.2 h2)))).exists
    exact ⟨n, mem_closedBall_zero_iff.2 (by linarith), h3.le⟩
  have hlim := tendsto_setIntegral_of_monotone (f := E) (μ := volume) (fun n => (hKc n).measurableSet) hKm (by rw [hKu]; exact hint)
  rw [hKu] at hlim
  refine le_of_tendsto' hlim fun n => ?_
  have heq : ∀ x ∈ K n, E x = Ed θ (SS v Q x) (Q x) := fun x hx => by
    simp only [E]; rw [hsS x fun h => (hKZ n x hx).2 (Or.inl h)]
  rw [setIntegral_congr_fun (hKc n).measurableSet heq]
  refine D.area_compact H hθ hr (half_pos (he n)) (hKc n) (fun x hx => (hKZ n x hx).1) (fun x hx => ⟨?_, fun h => ?_⟩)
    (ContinuousOn.congr (hEc.mono fun x hx => (hKZ n x hx).2) fun x hx => (heq x hx).symm)
  · have h1 : infDist x Z ≤ infDist x S := infDist_le_infDist_of_subset subset_union_left ⟨0, H.partC.zero⟩
    have h2 : e n ≤ infDist x Z := hx.2
    linarith [he n]
  · exact (hKZ n x hx).2 (Or.inr ⟨fun h => (hKZ n x hx).2 (Or.inl h), h⟩)

end area

end MLC.Ident
