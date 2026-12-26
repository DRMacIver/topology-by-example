/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TwistedTube
import Mathlib.Tactic

/-!
# Continuous functions on the twisted long plane

Every continuous real function on the twisted long plane is constant outside a compact set. Along
an increasing sequence of circles the twisting moves all directions with positive first coordinate
to one point of the limit circle, so the function is constant on each open half of all but countably
many circles.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample.LongRay

namespace TopologyByExample.OpenProblems.Resolved.TwistedTube

open Directions Twist

/-- An unbounded set in the long ray contains a sequence along which the weights are unbounded in
the charts beyond the limit. -/
theorem exists_seq {S : Set LongRay} (hS : ¬BddAbove S) : ∃ (x : ℕ → LongRay) (δ : LongRay)
    (α : OmegaOne), (∀ n, x n ∈ S) ∧ δ < ofOmegaOne α ∧ Tendsto x atTop (𝓝 δ) ∧
      Tendsto (fun n ↦ weight α (x n)) atTop atTop := by
  have hn (η : OmegaOne) : ∃ x ∈ S, η < (ofLex x).1 := by
    by_contra! h
    refine hS ⟨ofOmegaOne (Order.succ η), fun x hx ↦ ?_⟩
    exact le_of_lt (lt_ofOmegaOne.2 ((h x hx).trans_lt (Order.lt_succ η)))
  choose F hFS hF using hn
  let x : ℕ → LongRay := Nat.rec (F ⊥) fun _ y ↦ F (ofLex y).1
  have hx (n) : x n ∈ S := by
    cases n with
    | zero => exact hFS _
    | succ n => exact hFS _
  have hmono : StrictMono fun n ↦ (ofLex (x n)).1 := strictMono_nat_of_lt_succ fun n ↦ hF _
  obtain ⟨a, ha⟩ := LongRay.bddAbove_of_countable (countable_range x)
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne a
  have hxa (n) : x n ≤ a := ha (mem_range_self n)
  obtain ⟨δ, -, φ, hφ, hδ⟩ := SeqCompactSpace.isSeqCompact_univ fun n ↦ mem_univ (x n)
  have hw : Tendsto (fun n ↦ weight α (x n)) atTop atTop := by
    refine tendsto_atTop.2 fun M ↦ ?_
    have hfin := (finite_weight_le α M).preimage (hmono.injective.injOn)
    rw [← Nat.cofinite_eq_atTop]
    filter_upwards [hfin.compl_mem_cofinite] with n hn
    by_contra hlt
    exact hn ⟨_, rfl, lt_ofOmegaOne.1 ((hxa n).trans_lt hα), (not_le.1 hlt).le⟩
  exact ⟨x ∘ φ, δ, α, fun n ↦ hx _,
    (isClosed_Iic.mem_of_tendsto hδ (.of_forall fun n ↦ hxa _)).trans_lt hα, hδ,
    hw.comp hφ.tendsto_atTop⟩

theorem act_real {c : ℝ} (hc : 0 < c) {v : Disc} {σ : ℝ} (hv : v.val = σ) :
    ScaledSpace.act c v = v := by
  refine Subtype.ext ?_
  rw [coe_act hc, hv, turn_real hc]

theorem norm_real {σ : ℝ} (hσ : |σ| = 1) : ‖(σ : ℂ)‖ = 1 := by
  rw [Complex.norm_real, Real.norm_eq_abs, hσ]

/-- The twisting moves the directions to the first axis. -/
theorem tendsto_pt {x : ℕ → LongRay} {δ : LongRay} {α : OmegaOne} (hδ : δ < ofOmegaOne α)
    (hx : Tendsto x atTop (𝓝 δ)) (hw : Tendsto (fun n ↦ weight α (x n)) atTop atTop)
    (hxe : ∀ n, edge ≤ x n) (hδe : edge ≤ δ) {v : ℕ → ℂ} (hv : ∀ n, ‖v n‖ = 1) {σ ε : ℝ}
    (hσ : |σ| = 1) (hε : 0 < ε) (hvε : ∀ n, ε ≤ σ * (v n).re) :
    Tendsto (fun n ↦ pt (x n) (hxe n) (v n) (hv n)) atTop
      (𝓝 (pt δ hδe σ (norm_real hσ))) := by
  refine isEmbedding_val.tendsto_nhds_iff.2 ?_
  let d : Disc := ⟨σ, by simp [hσ]⟩
  let w : ℕ → Disc := fun n ↦ ⟨v n, by simp [hv]⟩
  have h1 : (pt δ hδe σ (norm_real hσ)).val = chart α (⟨δ, hδ⟩, d) := by
    rw [← act_real (weight_pos α δ) (v := d) rfl, chart_apply hδ]
    rfl
  rw [h1]
  have h2 : ∀ᶠ n in atTop, x n < ofOmegaOne α := hx.eventually (gt_mem_nhds hδ)
  have h3 : Tendsto (fun n ↦ (ScaledSpace.act (weight α (x n)) (w n) : Disc)) atTop (𝓝 d) := by
    rw [tendsto_subtype_rng]
    refine (tendsto_turn hw hv hσ hε hvε).congr fun n ↦ ?_
    exact (coe_act (weight_pos _ _) (w n)).symm
  obtain ⟨N, hN⟩ := eventually_atTop.1 h2
  rw [← tendsto_add_atTop_iff_nat N]
  have h4 : Tendsto (fun n ↦ ((⟨x (n + N), hN _ (Nat.le_add_left _ _)⟩ : Dom α),
      (ScaledSpace.act (weight α (x (n + N))) (w (n + N)) : Disc))) atTop (𝓝 (⟨δ, hδ⟩, d)) := by
    refine Tendsto.prodMk_nhds ?_ (h3.comp (tendsto_add_atTop_nat N))
    rw [tendsto_subtype_rng]
    exact hx.comp (tendsto_add_atTop_nat N)
  refine (((isOpenEmbedding_chart α).continuous.tendsto _).comp h4).congr fun n ↦ ?_
  exact chart_apply (hN _ (Nat.le_add_left _ _)) _

/-- On all but boundedly many circles the function is almost constant on the points far from the
second axis. -/
theorem bddAbove_bad {f : Tube → ℝ} (hf : Continuous f) {σ ε : ℝ} (hσ : |σ| = 1) (hε : 0 < ε) :
    BddAbove {p : LongRay | ∃ (hp : edge ≤ p) (v v' : ℂ) (hv : ‖v‖ = 1) (hv' : ‖v'‖ = 1),
      ε ≤ σ * v.re ∧ ε ≤ σ * v'.re ∧ ε ≤ dist (f (pt p hp v hv)) (f (pt p hp v' hv'))} := by
  by_contra h
  obtain ⟨x, δ, α, hxS, hδ, hx, hw⟩ := exists_seq h
  choose hxe v v' hv hv' h1 h2 h3 using hxS
  have hδe : edge ≤ δ := isClosed_Ici.mem_of_tendsto hx (.of_forall hxe)
  have h4 := (hf.tendsto _).comp (tendsto_pt hδ hx hw hxe hδe hv hσ hε h1)
  have h5 := (hf.tendsto _).comp (tendsto_pt hδ hx hw hxe hδe hv' hσ hε h2)
  have h6 := h4.dist h5
  rw [dist_self] at h6
  obtain ⟨n, hn⟩ := (h6.eventually (gt_mem_nhds hε)).exists
  exact (h3 n).not_gt hn

theorem exists_half {f : Tube → ℝ} (hf : Continuous f) {σ : ℝ} (hσ : |σ| = 1) :
    ∃ a, edge ≤ a ∧ ∀ (p : LongRay) (hp : edge ≤ p) (v : ℂ) (hv : ‖v‖ = 1), a < p → 0 < σ * v.re →
      f (pt p hp v hv) = f (pt p hp σ (norm_real hσ)) := by
  choose a ha using fun n : ℕ ↦ bddAbove_bad hf hσ (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable (countable_range a)
  refine ⟨max b edge, le_max_right _ _, fun p hp v hv hbp hvσ ↦ ?_⟩
  by_contra h
  have hd := dist_pos.2 h
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min one_pos (lt_min hvσ hd))
  have hσσ : σ * (σ : ℂ).re = 1 := by
    rw [Complex.ofReal_re, ← abs_mul_abs_self, hσ, one_mul]
  refine ((le_max_left _ _).trans_lt hbp).not_ge (le_trans ?_ (hb (mem_range_self n)))
  refine ha n ⟨hp, v, σ, hv, norm_real hσ, ?_, ?_, ?_⟩
  · exact (hn.trans_le ((min_le_right _ _).trans (min_le_left _ _))).le
  · rw [hσσ]
    exact (hn.trans_le (min_le_left _ _)).le
  · exact (hn.trans_le ((min_le_right _ _).trans (min_le_right _ _))).le

theorem continuous_pt (p : LongRay) (hp : edge ≤ p) :
    Continuous fun v : {v : ℂ // ‖v‖ = 1} ↦ pt p hp v.val v.property := by
  refine continuous_induced_rng.2 ((continuous_mk p).comp (f := fun v : {v : ℂ // ‖v‖ = 1} ↦
    (⟨v.val, by simp [v.property]⟩ : Disc)) ?_)
  exact .subtype_mk continuous_subtypeVal _

theorem exists_closed_half {f : Tube → ℝ} (hf : Continuous f) {σ : ℝ} (hσ : |σ| = 1) :
    ∃ a, edge ≤ a ∧ ∀ (p : LongRay) (hp : edge ≤ p) (v : ℂ) (hv : ‖v‖ = 1), a < p → 0 ≤ σ * v.re →
      f (pt p hp v hv) = f (pt p hp σ (norm_real hσ)) := by
  obtain ⟨a, hae, ha⟩ := exists_half hf hσ
  refine ⟨a, hae, fun p hp v hv hap hvσ ↦ ?_⟩
  have hσσ : σ * σ = 1 := by rw [← abs_mul_abs_self, hσ, one_mul]
  have hre (s : ℝ) (hs : 0 < s) : 0 < σ * (v + (s * σ : ℝ)).re := by
    have h1 : σ * (v + (s * σ : ℝ)).re = σ * v.re + s := by
      rw [Complex.add_re, Complex.ofReal_re]
      linear_combination s * hσσ
    rw [h1]
    linarith
  have hne (s : Ici (0 : ℝ)) : v + (s.val * σ : ℝ) ≠ 0 := by
    intro h
    rcases eq_or_lt_of_le s.property with h0 | h0
    · rw [← h0] at h
      simp only [zero_mul, Complex.ofReal_zero, add_zero] at h
      simp [h] at hv
    · have h1 := hre _ h0
      rw [h, Complex.zero_re, mul_zero] at h1
      exact h1.false
  let g : Ici (0 : ℝ) → {v : ℂ // ‖v‖ = 1} := fun s ↦ ⟨radial 1 (v + (s.val * σ : ℝ)),
    norm_radial zero_le_one fun h ↦ (hne s h).elim⟩
  have hg : Continuous g := by
    refine .subtype_mk (continuous_radial continuous_const (by fun_prop) (fun _ ↦ zero_le_one)
      fun s h ↦ (hne s h).elim) _
  have h0 : g ⟨0, self_mem_Ici⟩ = ⟨v, hv⟩ := by
    refine Subtype.ext ?_
    change radial 1 (v + ((0 : ℝ) * σ : ℝ)) = v
    rw [zero_mul, Complex.ofReal_zero, add_zero, ← hv, radial_norm]
  have hc : Continuous fun s ↦ f (pt p hp (g s).val (g s).property) :=
    hf.comp ((continuous_pt p hp).comp hg)
  let u : ℕ → Ici (0 : ℝ) := fun n ↦ ⟨1 / ((n : ℝ) + 1), Nat.one_div_pos_of_nat.le⟩
  have hu : Tendsto u atTop (𝓝 ⟨0, self_mem_Ici⟩) :=
    tendsto_subtype_rng.2 tendsto_one_div_add_atTop_nhds_zero_nat
  have h1 := (hc.tendsto _).comp hu
  have h2 (n) : f (pt p hp (g (u n)).val (g (u n)).property) = f (pt p hp σ (norm_real hσ)) := by
    refine ha p hp _ _ hap ?_
    have h3 : 0 < (u n).val := Nat.one_div_pos_of_nat
    change 0 < σ * (radial 1 (v + ((u n).val * σ : ℝ))).re
    rw [radial, Complex.real_smul, Complex.re_ofReal_mul, mul_left_comm]
    exact mul_pos (div_pos one_pos (norm_pos_iff.2 (hne _))) (hre _ h3)
  have h4 := tendsto_nhds_unique h1 (tendsto_const_nhds.congr fun n ↦ (h2 n).symm)
  rwa [h0] at h4

/-- All but boundedly many circles are mapped to points. -/
theorem exists_circle {f : Tube → ℝ} (hf : Continuous f) :
    ∃ a, edge ≤ a ∧ ∀ (p : LongRay) (hp : edge ≤ p) (v : ℂ) (hv : ‖v‖ = 1), a < p →
      f (pt p hp v hv) = f (pt p hp (1 : ℝ) (norm_real abs_one)) := by
  have hm : |(-1 : ℝ)| = 1 := by simp
  obtain ⟨a, hae, ha⟩ := exists_closed_half hf (σ := 1) abs_one
  obtain ⟨b, hbe, hb⟩ := exists_closed_half hf hm
  refine ⟨max a b, hae.trans (le_max_left _ _), fun p hp v hv hp' ↦ ?_⟩
  have h1 := (le_max_left _ _).trans_lt hp'
  have h2 := (le_max_right _ _).trans_lt hp'
  rcases le_total 0 v.re with h | h
  · exact ha p hp v hv h1 (by simpa using h)
  · rw [hb p hp v hv h2 (by linarith), ← hb p hp Complex.I (by simp) h2 (by simp),
      ha p hp Complex.I (by simp) h1 (by simp)]

theorem continuous_section : Continuous fun p : LongRay ↦
    pt (max p edge) (le_max_right _ _) (1 : ℝ) (norm_real abs_one) := by
  refine continuous_induced_rng.2 (continuous_iff_continuousAt.2 fun p ↦ ?_)
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne (max p edge)
  let d : Disc := ⟨(1 : ℝ), by simp⟩
  have hU : IsOpen {q : LongRay | max q edge < ofOmegaOne α} :=
    isOpen_Iio.preimage (continuous_id.max continuous_const)
  refine ContinuousOn.continuousAt (s := {q : LongRay | max q edge < ofOmegaOne α}) ?_
    (hU.mem_nhds hα)
  rw [continuousOn_iff_continuous_domRestrict]
  have h : Continuous fun q : {q : LongRay | max q edge < ofOmegaOne α} ↦
      chart α ((⟨max q.val edge, q.property⟩ : Dom α), d) :=
    (isOpenEmbedding_chart α).continuous.comp (.prodMk (by fun_prop) continuous_const)
  refine h.congr fun q ↦ ?_
  have h1 := chart_apply (Φ := Disc) (α := α) (p := max q.val edge) q.property d
  rw [act_real (weight_pos _ _) rfl] at h1
  exact h1

/-- A continuous real function on the long ray is constant from some point on. -/
theorem exists_eventually_const {f : LongRay → ℝ} (hf : Continuous f) :
    ∃ a, ∀ b, a ≤ b → f b = f a := by
  have key {ε : ℝ} (hε : 0 < ε) : ∃ a, ∀ b ≥ a, ∀ c ≥ a, dist (f b) (f c) < ε := by
    by_contra! h
    choose b hb c hc hbc using h
    let t : ℕ → LongRay := fun n ↦ Nat.rec ⊥ (fun _ x ↦ max (b x) (c x)) n
    have ht (n : ℕ) : t (n + 1) = max (b (t n)) (c (t n)) := rfl
    have hbt (n : ℕ) : b (t n) ≤ t (n + 1) := ht n ▸ le_max_left _ _
    have hct (n : ℕ) : c (t n) ≤ t (n + 1) := ht n ▸ le_max_right _ _
    have hmono : Monotone t := monotone_nat_of_le_succ fun n ↦ (hb (t n)).trans (hbt n)
    have hbdd : BddAbove (range t) := LongRay.bddAbove_of_countable (countable_range t)
    have hlim : Tendsto t atTop (𝓝 (⨆ n, t n)) := tendsto_atTop_isLUB hmono (isLUB_ciSup hbdd)
    have hlim' := hlim.comp (tendsto_add_atTop_nat 1)
    have hb' : Tendsto (fun n ↦ b (t n)) atTop (𝓝 (⨆ n, t n)) :=
      tendsto_of_tendsto_of_tendsto_of_le_of_le hlim hlim' (fun n ↦ hb (t n)) hbt
    have hc' : Tendsto (fun n ↦ c (t n)) atTop (𝓝 (⨆ n, t n)) :=
      tendsto_of_tendsto_of_tendsto_of_le_of_le hlim hlim' (fun n ↦ hc (t n)) hct
    have hd := ((hf.tendsto _).comp hb').dist ((hf.tendsto _).comp hc')
    rw [dist_self] at hd
    obtain ⟨n, hn⟩ := (hd.eventually (gt_mem_nhds hε)).exists
    exact (hbc (t n)).not_gt hn
  choose a ha using fun n : ℕ ↦ key (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  obtain ⟨c, hc⟩ := LongRay.bddAbove_of_countable (countable_range a)
  refine ⟨c, fun b hb ↦ dist_le_zero.1 (le_of_forall_pos_lt_add fun ε hε ↦ ?_)⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have h1 : a n ≤ c := hc (mem_range_self n)
  rw [zero_add]
  exact (ha n b (h1.trans hb) c h1).trans hn

/-- Every continuous real function on the surface is constant outside a compact set. -/
theorem exists_const {f : Tube → ℝ} (hf : Continuous f) :
    ∃ K : Set Tube, IsCompact K ∧ ∃ c, ∀ x ∉ K, f x = c := by
  obtain ⟨a, hae, ha⟩ := exists_circle hf
  obtain ⟨b, hb⟩ := exists_eventually_const (hf.comp continuous_section)
  refine ⟨_, isCompact_height_le (max a b),
    f (pt (max b edge) (le_max_right _ _) (1 : ℝ) (norm_real abs_one)), fun x hx ↦ ?_⟩
  replace hx : max a b < height x := not_le.1 hx
  have h1 := (le_max_left _ _).trans_lt hx
  have h2 := (le_max_right _ _).trans_lt hx
  have h3 : edge ≤ height x := hae.trans h1.le
  have hv : ‖x.val.2.val‖ = 1 := x.property.trans (rad_eq_one h3)
  have h4 : pt (height x) h3 x.val.2.val hv = x := rfl
  have h5 := hb _ h2.le
  simp only [Function.comp_apply, max_eq_left h3] at h5
  rw [← h4, ha _ h3 _ hv h1, h5]

end TopologyByExample.OpenProblems.Resolved.TwistedTube
