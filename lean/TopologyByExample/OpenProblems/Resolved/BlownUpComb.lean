/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.Combs
import TopologyByExample.OpenProblems.Resolved.TwoCombs
import Mathlib.Tactic

/-!
# A monotone preimage of a comb that contains no copy of the comb

Let `Y` be the comb over `[-1,1]` with teeth of height `1/n` at the points `±1/n`, `n ≥ 2`, and let
`X` be the comb over `[-2,2]` with teeth of height `1/n` at the points `±(1 + 1/n)`. Shrinking the
segment `[-1,1]` of the base gives a monotone map of `X` onto `Y`. The ramification points of `Y`
have order three and form a discrete set, and they accumulate at `(0,0)` along two arcs that meet
only in this point. There is no such point in `X`, and so `X` contains no copy of `Y`. This gives a
negative answer to a question on semi-confluent images of dendrites. For monotone maps such an
example is due to E. P. Wright, *Monotone preimages of dendrites*, Topology Appl. 156 (2009).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BlownUpComb

open Combs TwoCombs Opit2Ch18To37

/-- The heights of the teeth of `Y`. -/
private noncomputable def ψ (x : ℝ) : ℝ := φ |x|

/-- The map of the base that shrinks `[-1,1]`. -/
private noncomputable def sh (x : ℝ) : ℝ := max (x - 1) 0 + min (x + 1) 0

private theorem φ_zero : φ 0 = 0 := φ_of_not fun ⟨n, hn⟩ ↦ (c_pos n).ne hn

private theorem ψ_zero : ψ 0 = 0 := by rw [ψ, abs_zero, φ_zero]

private theorem null_ψ : Null ψ := by
  refine ⟨fun x ↦ null_φ.nonneg _, fun x ↦ null_φ.le_one _, fun ε hε ↦ ?_⟩
  refine ((null_φ.finite ε hε).union ((null_φ.finite ε hε).image Neg.neg)).subset fun x hx ↦ ?_
  replace hx : ε ≤ φ |x| := hx
  rcases abs_cases x with ⟨h, -⟩ | ⟨h, -⟩
  · exact Or.inl (h ▸ hx)
  · exact Or.inr ⟨-x, h ▸ hx, neg_neg x⟩

private theorem sh_mid {x : ℝ} (h : x ∈ Icc (-1 : ℝ) 1) : sh x = 0 := by
  rw [sh, max_eq_right (by linarith [h.2]), min_eq_right (by linarith [h.1]), add_zero]

private theorem sh_right {x : ℝ} (h : 1 ≤ x) : sh x = x - 1 := by
  rw [sh, max_eq_left (by linarith), min_eq_right (by linarith), add_zero]

private theorem sh_left {x : ℝ} (h : x ≤ -1) : sh x = x + 1 := by
  rw [sh, max_eq_right (by linarith), min_eq_left (by linarith), zero_add]

private theorem continuous_sh : Continuous sh := by unfold sh; fun_prop

private theorem cases_sh (x : ℝ) : (x < -1 ∧ sh x = x + 1) ∨ (x ∈ Icc (-1 : ℝ) 1 ∧ sh x = 0) ∨
    (1 < x ∧ sh x = x - 1) := by
  rcases lt_or_ge x (-1) with h | h
  · exact Or.inl ⟨h, sh_left h.le⟩
  · rcases le_or_gt x 1 with h' | h'
    · exact Or.inr (Or.inl ⟨⟨h, h'⟩, sh_mid ⟨h, h'⟩⟩)
    · exact Or.inr (Or.inr ⟨h', sh_right h'.le⟩)

private theorem sh_inj {x x' : ℝ} (h : sh x = sh x') (h0 : sh x ≠ 0) : x = x' := by
  rcases cases_sh x with ⟨h1, h2⟩ | ⟨-, h2⟩ | ⟨h1, h2⟩
  · rcases cases_sh x' with ⟨h3, h4⟩ | ⟨-, h4⟩ | ⟨h3, h4⟩ <;> linarith [h ▸ h2]
  · exact absurd h2 h0
  · rcases cases_sh x' with ⟨h3, h4⟩ | ⟨-, h4⟩ | ⟨h3, h4⟩ <;> linarith [h ▸ h2]

/-- The heights of the teeth of `X`. -/
private noncomputable def χ (x : ℝ) : ℝ := ψ (sh x)

private theorem null_χ : Null χ := by
  refine ⟨fun x ↦ null_ψ.nonneg _, fun x ↦ null_ψ.le_one _, fun ε hε ↦ ?_⟩
  refine (null_ψ.finite ε hε).preimage fun x hx x' _ h ↦ sh_inj h fun h0 ↦ ?_
  replace hx : ε ≤ ψ (sh x) := hx
  rw [h0, ψ_zero] at hx
  exact absurd hx (not_le.2 hε)

private noncomputable abbrev Y : Set (ℝ × ℝ) := Comb (-1) 1 ψ
private noncomputable abbrev X : Set (ℝ × ℝ) := Comb (-2) 2 χ

/-- Near a point of the base other than zero there are no other teeth. -/
private theorem ψ_isolated {s : ℝ} (hs : s ≠ 0) :
    ∃ δ > 0, ∀ x, x ≠ s → |x - s| < δ → ψ x = 0 := by
  obtain ⟨δ, hδ, h⟩ := φ_isolated (abs_pos.2 hs)
  refine ⟨min δ |s|, lt_min hδ (abs_pos.2 hs), fun x hne hx ↦ h |x| (fun he ↦ ?_)
    ((abs_abs_sub_abs_le x s).trans_lt (hx.trans_le (min_le_left _ _)))⟩
  rcases abs_eq_abs.1 he with h1 | h1
  · exact hne h1
  · have h2 := hx.trans_le (min_le_right _ _)
    rw [h1, show -s - s = -(2 * s) by ring, abs_neg, abs_mul, abs_two] at h2
    linarith [abs_nonneg s]

private noncomputable def f (p : ↥X) : ↥Y := ⟨(sh p.val.1, p.val.2), by
  refine ⟨?_, p.property.2⟩
  have h := p.property.1
  rcases cases_sh p.val.1 with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
    exact ⟨by linarith [h.1], by linarith [h.2]⟩⟩

private theorem continuous_f : Continuous f :=
  Continuous.subtype_mk ((continuous_sh.comp (by fun_prop)).prodMk (by fun_prop)) _

private theorem f_surjective : Surjective f := by
  rintro ⟨⟨s, y⟩, hs, hy⟩
  obtain ⟨x, hx, hxs⟩ : ∃ x ∈ Icc (-2 : ℝ) 2, sh x = s := by
    have h1 : (-1 : ℝ) ≤ s := hs.1
    have h2 : s ≤ 1 := hs.2
    rcases le_total s 0 with h | h
    · exact ⟨s - 1, ⟨by linarith, by linarith⟩, by rw [sh_left (by linarith)]; ring⟩
    · exact ⟨s + 1, ⟨by linarith, by linarith⟩, by rw [sh_right (by linarith)]; ring⟩
  subst hxs
  exact ⟨⟨(x, y), hx, hy⟩, rfl⟩

private theorem isConnected_fibre (z : ↥Y) : IsConnected (f ⁻¹' {z}) := by
  obtain ⟨p, rfl⟩ := f_surjective z
  refine ⟨⟨p, rfl⟩, ?_⟩
  have hfst {p' : ↥X} (h : f p' = f p) : sh p'.val.1 = sh p.val.1 :=
    congrArg (fun z : ↥Y ↦ z.val.1) h
  have hsnd {p' : ↥X} (h : f p' = f p) : p'.val.2 = p.val.2 :=
    congrArg (fun z : ↥Y ↦ z.val.2) h
  by_cases h0 : sh p.val.1 = 0
  · have hy {p' : ↥X} (h : sh p'.val.1 = 0) : p'.val.2 = 0 := by
      have h1 : p'.val.2 ≤ ψ (sh p'.val.1) := p'.property.2.2
      rw [h, ψ_zero] at h1
      exact h1.antisymm p'.property.2.1
    have himg : Subtype.val '' (f ⁻¹' {f p}) = (fun x ↦ (x, (0 : ℝ))) '' Icc (-1) 1 := by
      ext w
      constructor
      · rintro ⟨p', hp', rfl⟩
        have h1 := (hfst hp').trans h0
        refine ⟨p'.val.1, ?_, Prod.ext rfl (hy h1).symm⟩
        rcases cases_sh p'.val.1 with ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩
        · linarith
        · exact h2
        · linarith
      · rintro ⟨x, hx, rfl⟩
        refine ⟨⟨(x, 0), base_mem null_χ ⟨by linarith [hx.1], by linarith [hx.2]⟩⟩, ?_, rfl⟩
        exact Subtype.ext (Prod.ext ((sh_mid hx).trans h0.symm) (hy h0).symm)
    rw [← IsInducing.subtypeVal.isPreconnected_image, himg]
    exact isPreconnected_Icc.image _ (by fun_prop)
  · refine Set.Subsingleton.isPreconnected ?_
    have h1 {p' : ↥X} (h : f p' = f p) : p' = p :=
      Subtype.ext (Prod.ext (sh_inj (hfst h) ((hfst h).trans_ne h0)) (hsnd h))
    exact fun p' hp' p'' hp'' ↦ (h1 hp').trans (h1 hp'').symm

/-- Ramification points of `Y` form a discrete set. -/
private theorem isDiscrete : IsDiscrete {p : ↥Y | IsRamificationPoint p} := by
  refine ⟨discreteTopology_subtype_iff.2 fun z hz ↦ ?_⟩
  have h1 := foot_of_isRamificationPoint null_ψ hz
  have hs : z.val.1 ≠ 0 := fun h ↦ by
    have := h1.2; rw [h, ψ_zero] at this; exact lt_irrefl _ this
  obtain ⟨δ, hδ, hiso⟩ := ψ_isolated hs
  rw [inf_principal_eq_bot, mem_nhdsWithin]
  refine ⟨{w | |w.val.1 - z.val.1| < δ}, isOpen_lt (by fun_prop) continuous_const,
    show |z.val.1 - z.val.1| < δ by simpa using hδ, ?_⟩
  rintro w ⟨hw, hwz⟩ hwr
  have h2 := foot_of_isRamificationPoint null_ψ hwr
  have h3 : w.val.1 ≠ z.val.1 := fun h ↦
    hwz (Subtype.ext (Prod.ext h (h2.1.trans h1.1.symm)))
  rw [hiso _ h3 hw] at h2
  exact lt_irrefl _ h2.2

/-- The comb `X` contains no copy of `Y`. -/
private theorem no_embedding : ¬ ∃ e : ↥Y → ↥X, IsEmbedding e := by
  rintro ⟨e, he⟩
  have hc (n : ℕ) {τ : ℝ} (hτ : τ = 1 ∨ τ = -1) : τ * c n ∈ Ioo (-1 : ℝ) 1 := by
    have h1 := c_pos n
    have h2 := c_lt_one n
    rcases hτ with rfl | rfl <;> constructor <;> linarith
  let O : ↥Y := ⟨(0, 0), base_mem null_ψ (by norm_num)⟩
  -- the feet of the teeth on the two sides
  let a (τ : ℝ) (hτ : τ = 1 ∨ τ = -1) (n : ℕ) : ↥Y :=
    ⟨(τ * c n, 0), base_mem null_ψ (Ioo_subset_Icc_self (hc n hτ))⟩
  have haO (τ : ℝ) (hτ : τ = 1 ∨ τ = -1) : Tendsto (a τ hτ) atTop (𝓝 O) := by
    refine tendsto_subtype_rng.2 (Tendsto.prodMk_nhds ?_ tendsto_const_nhds)
    simpa using tendsto_c.const_mul τ
  have hane (τ : ℝ) (hτ : τ = 1 ∨ τ = -1) (n : ℕ) : a τ hτ n ≠ O := fun h ↦ by
    have h1 : τ * c n = 0 := congrArg (fun z : ↥Y ↦ z.val.1) h
    have h2 := c_pos n
    rcases hτ with rfl | rfl <;> linarith
  have har (τ : ℝ) (hτ : τ = 1 ∨ τ = -1) (n : ℕ) : IsRamificationPoint (e (a τ hτ n)) := by
    refine image_isRamificationPoint he (isRamificationPoint null_ψ rfl (hc n hτ).1 (hc n hτ).2 ?_)
    change 0 < φ |τ * c n|
    have h2 := c_pos n
    rcases hτ with rfl | rfl
    · rw [one_mul, abs_of_pos h2, φ_c]; exact h2
    · rw [neg_one_mul, abs_neg, abs_of_pos h2, φ_c]; exact h2
  let q := e O
  have hlim (τ : ℝ) (hτ : τ = 1 ∨ τ = -1) : Tendsto (fun n ↦ e (a τ hτ n)) atTop (𝓝 q) :=
    (he.continuous.tendsto O).comp (haO τ hτ)
  have hlim1 (τ : ℝ) (hτ : τ = 1 ∨ τ = -1) :
      Tendsto (fun n ↦ (e (a τ hτ n)).val.1) atTop (𝓝 q.val.1) :=
    ((by fun_prop : Continuous fun z : ↥X ↦ z.val.1).tendsto q).comp (hlim τ hτ)
  have hfoot {z : ↥X} (hz : IsRamificationPoint z) : z.val.2 = 0 ∧ 1 < |z.val.1| := by
    have h1 := foot_of_isRamificationPoint null_χ hz
    refine ⟨h1.1, ?_⟩
    by_contra h2
    have h3 := h1.2
    rw [χ, sh_mid (abs_le.1 (not_lt.1 h2)), ψ_zero] at h3
    exact lt_irrefl _ h3
  have hq2 : q.val.2 = 0 := by
    have h1 : Tendsto (fun n ↦ (e (a 1 (Or.inl rfl) n)).val.2) atTop (𝓝 q.val.2) :=
      ((by fun_prop : Continuous fun z : ↥X ↦ z.val.2).tendsto q).comp (hlim 1 (Or.inl rfl))
    exact tendsto_nhds_unique h1 (tendsto_const_nhds.congr
      fun n ↦ (hfoot (har 1 (Or.inl rfl) n)).1.symm)
  have hq1 : 1 ≤ |q.val.1| :=
    ge_of_tendsto' (hlim1 1 (Or.inl rfl)).abs fun n ↦ (hfoot (har 1 (Or.inl rfl) n)).2.le
  -- the limit lies at an end of the segment that is shrunk
  have hq : sh q.val.1 = 0 := by
    by_contra h0
    obtain ⟨δ, hδ, hiso⟩ := ψ_isolated h0
    have h1 : Tendsto (fun n ↦ |sh (e (a 1 (Or.inl rfl) n)).val.1 - sh q.val.1|) atTop (𝓝 0) := by
      have h2 := (continuous_sh.tendsto _).comp (hlim1 1 (Or.inl rfl))
      simpa using (h2.sub_const (sh q.val.1)).abs
    obtain ⟨n, hn⟩ := (h1.eventually_lt_const hδ).exists
    have h3 := foot_of_isRamificationPoint null_χ (har 1 (Or.inl rfl) n)
    have h4 : sh (e (a 1 (Or.inl rfl) n)).val.1 = sh q.val.1 := by
      by_contra hne
      have h5 := h3.2
      rw [χ, hiso _ hne hn] at h5
      exact lt_irrefl _ h5
    exact hane 1 (Or.inl rfl) n (he.injective (Subtype.ext
      (Prod.ext (sh_inj h4 (h4.trans_ne h0)) (h3.1.trans hq2.symm))))
  obtain ⟨κ, hκ, hκq⟩ : ∃ κ : ℝ, (κ = 1 ∨ κ = -1) ∧ q.val.1 = κ := by
    rcases cases_sh q.val.1 with ⟨h1, h2⟩ | ⟨h1, -⟩ | ⟨h1, h2⟩
    · linarith
    · rcases le_abs.1 hq1 with h2 | h2
      · exact ⟨1, Or.inl rfl, h1.2.antisymm h2⟩
      · exact ⟨-1, Or.inr rfl, by linarith [h1.1]⟩
    · linarith
  have hκκ : κ * κ = 1 := by rcases hκ with rfl | rfl <;> norm_num
  -- both sides contain a segment that starts in the limit
  let A (τ : ℝ) : Set ↥Y := {z | z.val.2 = 0 ∧ 0 ≤ τ * z.val.1}
  have hA (τ : ℝ) (hτ : τ = 1 ∨ τ = -1) : IsPreconnected (A τ) := by
    have h1 : Subtype.val '' A τ = (fun x ↦ (x, (0 : ℝ))) '' (Icc (-1) 1 ∩ {x | 0 ≤ τ * x}) := by
      ext w
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ⟨w.val.1, ⟨w.property.1, hw.2⟩, Prod.ext rfl hw.1.symm⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨⟨(x, 0), base_mem null_ψ hx.1⟩, ⟨rfl, hx.2⟩, rfl⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image, h1]
    refine IsPreconnected.image ?_ _ (by fun_prop)
    have h2 : OrdConnected {x : ℝ | 0 ≤ τ * x} := by
      refine ⟨fun x hx y hy z hz ↦ ?_⟩
      replace hx : 0 ≤ τ * x := hx
      replace hy : 0 ≤ τ * y := hy
      change 0 ≤ τ * z
      rcases hτ with rfl | rfl <;> linarith [hz.1, hz.2]
    exact (ordConnected_Icc.inter h2).isPreconnected
  have key (τ : ℝ) (hτ : τ = 1 ∨ τ = -1) : ∃ m > 0, ∀ u : ℝ, 0 < u → u < m → χ (κ * (1 + u)) = 0 →
      ∃ z ∈ e '' A τ, z.val = (κ * (1 + u), 0) := by
    have h1 : Tendsto (fun n ↦ κ * (e (a τ hτ n)).val.1) atTop (𝓝 1) := by
      have := (hlim1 τ hτ).const_mul κ
      rwa [hκq, hκκ] at this
    obtain ⟨n, hn⟩ := (h1.eventually_const_lt zero_lt_one).exists
    set v := e (a τ hτ n) with hv
    have h2 := (hfoot (har τ hτ n)).2
    rw [← hv] at h2
    have habs : |v.val.1| = κ * v.val.1 := by
      rcases hκ with rfl | rfl
      · rw [one_mul, abs_of_pos (by linarith)]
      · rw [neg_one_mul, abs_of_neg (by linarith)]
    rw [habs] at h2
    have hvA : v ∈ e '' A τ := ⟨_, ⟨rfl, by
      change 0 ≤ τ * (τ * c n)
      rcases hτ with rfl | rfl <;> linarith [c_pos n]⟩, rfl⟩
    have hqA : q ∈ e '' A τ := ⟨O, ⟨rfl, by change 0 ≤ τ * 0; rw [mul_zero]⟩, rfl⟩
    have hcon := (hA τ hτ).image e he.continuous.continuousOn
    have hvx : κ * v.val.1 ≤ 2 := by
      have := v.property.1
      rcases hκ with rfl | rfl <;> linarith [this.1, this.2]
    refine ⟨κ * v.val.1 - 1, by linarith, fun u hu hu' h0 ↦ ?_⟩
    have hmem : (κ * (1 + u), (0 : ℝ)) ∈ X := by
      refine base_mem null_χ ?_
      rcases hκ with rfl | rfl <;> constructor <;> linarith
    refine ⟨⟨_, hmem⟩, ?_, rfl⟩
    rcases hκ with rfl | rfl
    · exact mem_base null_χ hcon hqA hvA rfl (by rw [hκq]; change (1 : ℝ) < 1 * (1 + u); linarith)
        (by change 1 * (1 + u) < v.val.1; linarith)
    · exact mem_base null_χ hcon hvA hqA rfl (by change v.val.1 < -1 * (1 + u); linarith)
        (by rw [hκq]; change -1 * (1 + u) < (-1 : ℝ); linarith)
  obtain ⟨m, hm, h1⟩ := key 1 (Or.inl rfl)
  obtain ⟨m', hm', h2⟩ := key (-1) (Or.inr rfl)
  obtain ⟨u, hu, hu0, hum⟩ := exists_irrational_btwn (lt_min hm hm')
  have h0 : χ (κ * (1 + u)) = 0 := by
    have h3 : |sh (κ * (1 + u))| = u := by
      rcases hκ with rfl | rfl
      · rw [sh_right (by linarith), abs_of_pos (by linarith)]; ring
      · rw [sh_left (by linarith), abs_of_neg (by linarith)]; ring
    rw [χ, ψ, h3]
    exact φ_of_not fun ⟨n, hn⟩ ↦ c_ne_of_irrational hu n hn
  obtain ⟨z, ⟨w, hw, hwz⟩, hz⟩ := h1 u hu0 (hum.trans_le (min_le_left _ _)) h0
  obtain ⟨z', ⟨w', hw', hwz'⟩, hz'⟩ := h2 u hu0 (hum.trans_le (min_le_right _ _)) h0
  have h3 : w = w' := he.injective (by rw [hwz, hwz']; exact Subtype.ext (hz.trans hz'.symm))
  subst h3
  have h4 : w = O := Subtype.ext (Prod.ext (by
    have e1 := hw.2
    have e2 := hw'.2
    change w.val.1 = 0
    linarith) hw.1)
  have h5 : z = q := by rw [← hwz, h4]
  have h6 : κ * (1 + u) = κ :=
    (congrArg Prod.fst hz).symm.trans ((congrArg (fun z : ↥X ↦ z.val.1) h5).trans hκq)
  have h7 : κ * u = 0 := by linarith
  rcases mul_eq_zero.1 h7 with h | h
  · rw [h] at hκκ; norm_num at hκκ
  · exact hu0.ne' h

/-- **TBE-OP-4589.** A dendrite whose ramification points have order three and form a discrete set
need not embed in the dendrites that are mapped onto it by semi-confluent maps. -/
public theorem op4589 : ¬ CharatonikSemiConfluentDendriteContainsOrderThreeTarget := by
  intro H
  have hX : DendriteSpace ↥X := dendriteSpace null_χ (by norm_num)
  have hY : DendriteSpace ↥Y := dendriteSpace null_ψ (by norm_num)
  have : CompactSpace ↥X := hX.1
  refine no_embedding (H ↥X ↥Y hX hY isDiscrete (fun p _ ↦ no_four_arcs null_ψ p) f continuous_f
    f_surjective fun Q hQ hQc x₁ h₁ x₂ h₂ ↦ Or.inl ?_)
  have h := (continuous_f.isClosedMap.isQuotientMap continuous_f
    f_surjective).isCoinducing.isConnected_preimage_of_isClosed isConnected_fibre hQ.isClosed hQc
  rw [h.isPreconnected.connectedComponentIn h₁, h.isPreconnected.connectedComponentIn h₂]

end TopologyByExample.OpenProblems.Resolved.BlownUpComb
