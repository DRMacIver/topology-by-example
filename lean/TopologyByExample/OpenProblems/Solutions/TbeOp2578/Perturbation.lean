/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# A perturbation lemma for fixed points in Tychonoff cubes

Let `I = [0, 1]` and suppose the cube `J → I` has the fixed-point property. Let
`H : (J → I) → (J → I) → (J → I)` be jointly continuous, viewed as a family of self-maps `H z` of
the cube indexed by `z`. If a parameter `w` lies in the closure of two sets `Z₀` and `Z₁` such
that every fixed point of `H z` has coordinate `α` equal to `0` for `z ∈ Z₀` and equal to `1` for
`z ∈ Z₁`, then `H w` has a fixed point whose coordinate `α` is neither `0` nor `1`
(`false_of_perturbation` derives a contradiction from the opposite assumption).

The proof is a "continuity of fixed points" argument. On the compact slab `K` of points whose
coordinate `α` lies in `[1/4, 3/4]`, the map `H w` moves every point, and a finite subcover yields
finitely many coordinates and an `ε > 0` such that each point of `K` is moved by more than `2ε` in
one of these coordinates. By uniform convergence of `H z` to `H w` as `z → w`, there are
`z₀ ∈ Z₀` and `z₁ ∈ Z₁` with `H z₀` and `H z₁` within `ε` of `H w` in those coordinates. The map
interpolating between `H z₁` (where coordinate `α` is below `1/4`) and `H z₀` (where it is above
`3/4`) then has no fixed point, against the fixed-point property.

This is the agents' own streamlining of Lemmas 5 and 6 of Koszmider's paper on fixed-point
properties of products (Canad. Math. Bull. 35 (1992)), merging them into one interpolation step
and avoiding metrics on the cube; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

/-- The cut-off function `t ↦ max 0 (min 1 (3/2 - 2t))`: equal to `1` for `t ≤ 1/4`, to `0` for
`t ≥ 3/4`, continuous, with values in `[0, 1]`. -/
noncomputable def perturbationCutoff (t : ℝ) : ℝ := max 0 (min 1 (3 / 2 - 2 * t))

/-- The cut-off is nonnegative. -/
lemma perturbationCutoff_nonneg (t : ℝ) : 0 ≤ perturbationCutoff t := le_max_left _ _

/-- The cut-off is at most `1`. -/
lemma perturbationCutoff_le_one (t : ℝ) : perturbationCutoff t ≤ 1 :=
  max_le zero_le_one (min_le_left _ _)

/-- The cut-off is continuous. -/
lemma continuous_perturbationCutoff : Continuous perturbationCutoff := by
  unfold perturbationCutoff; fun_prop

/-- The cut-off equals `1` at and below `1/4`. -/
lemma perturbationCutoff_of_le {t : ℝ} (ht : t ≤ 1 / 4) : perturbationCutoff t = 1 := by
  unfold perturbationCutoff
  rw [min_eq_left (by linarith), max_eq_right zero_le_one]

/-- The cut-off equals `0` at and above `3/4`. -/
lemma perturbationCutoff_of_ge {t : ℝ} (ht : 3 / 4 ≤ t) : perturbationCutoff t = 0 := by
  unfold perturbationCutoff
  rw [min_eq_right (by linarith), max_eq_left (by linarith)]

/-- **Perturbation lemma.** Suppose the cube `J → [0, 1]` has the fixed-point property and `H` is
a jointly continuous family of self-maps of the cube. If `w` is in the closure of `Z₀` and of
`Z₁`, every fixed point of `H z` has coordinate `α` equal to `0` for `z ∈ Z₀` and equal to `1`
for `z ∈ Z₁`, then some fixed point of `H w` has coordinate `α` different from `0` and `1`. -/
theorem false_of_perturbation {J : Type*} [FixedPointProperty (J → unitInterval)]
    (α : J) (H : (J → unitInterval) → (J → unitInterval) → (J → unitInterval))
    (hH : Continuous (Function.uncurry H)) (w : J → unitInterval)
    (Z₀ Z₁ : Set (J → unitInterval)) (h₀ : w ∈ closure Z₀) (h₁ : w ∈ closure Z₁)
    (ha₀ : ∀ z ∈ Z₀, ∀ y, H z y = y → y α = 0)
    (ha₁ : ∀ z ∈ Z₁, ∀ y, H z y = y → y α = 1)
    (hb : ∀ y, H w y = y → y α = 0 ∨ y α = 1) : False := by
  classical
  have hev : Continuous fun y : J → unitInterval => ((y α : unitInterval) : ℝ) :=
    continuous_subtypeVal.comp (continuous_apply α)
  have hHz : ∀ z, Continuous (H z) := fun z => hH.comp (Continuous.prodMk_right z)
  -- The compact slab `K` and a finite subcover by "moved in coordinate `i`" sets.
  set K : Set (J → unitInterval) := {y | (1 / 4 : ℝ) ≤ y α ∧ (y α : ℝ) ≤ 3 / 4} with hK
  have hKc : IsCompact K :=
    ((isClosed_le continuous_const hev).inter (isClosed_le hev continuous_const)).isCompact
  let O : J × ℕ → Set (J → unitInterval) :=
    fun p => {y | 1 / ((p.2 : ℝ) + 1) < dist (H w y p.1) (y p.1)}
  have hO : ∀ p, IsOpen (O p) := fun p =>
    isOpen_lt continuous_const (((continuous_apply p.1).comp (hHz w)).dist (continuous_apply p.1))
  have hcover : K ⊆ ⋃ p, O p := by
    intro y hy
    have hne : H w y ≠ y := by
      intro h
      rcases hb y h with h0 | h1
      · have := hy.1; rw [h0] at this; norm_num at this
      · have := hy.2; rw [h1] at this; norm_num at this
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hi)
    exact mem_iUnion.mpr ⟨(i, n), hn⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover O hO hcover
  set N := t.sup Prod.snd
  set ε : ℝ := 1 / (2 * ((N : ℝ) + 1)) with hεdef
  have hε : 0 < ε := by positivity
  have hmoved : ∀ y ∈ K, ∃ p ∈ t, 2 * ε < dist (H w y p.1) (y p.1) := by
    intro y hy
    obtain ⟨p, hp, hyp⟩ := mem_iUnion₂.mp (ht hy)
    refine ⟨p, hp, lt_of_le_of_lt ?_ hyp⟩
    have hle : (p.2 : ℝ) + 1 ≤ N + 1 := by
      have : p.2 ≤ N := Finset.le_sup (f := Prod.snd) hp
      exact_mod_cast Nat.succ_le_succ this
    have h2 : 2 * ε = 1 / ((N : ℝ) + 1) := by
      rw [hεdef]; field_simp
    rw [h2]
    exact one_div_le_one_div_of_le (by positivity) hle
  -- Uniform closeness of `H z` to `H w` in the finitely many relevant coordinates.
  have hunif : ∀ i, ∀ᶠ z in 𝓝 w, ∀ y, dist (H z y i) (H w y i) < ε := by
    intro i
    have hc : Continuous (Function.uncurry fun z y => H z y i) := (continuous_apply i).comp hH
    have hu := Metric.tendstoUniformly_iff.mp
      (Continuous.tendstoUniformly (fun z y => H z y i) hc w) ε hε
    filter_upwards [hu] with z hz y
    rw [dist_comm]; exact hz y
  have hall : ∀ᶠ z in 𝓝 w, ∀ p ∈ t, ∀ y, dist (H z y p.1) (H w y p.1) < ε :=
    (eventually_all_finset t).2 fun p _ => hunif p.1
  obtain ⟨z₀, hz₀, hcl₀⟩ := ((mem_closure_iff_frequently.mp h₀).and_eventually hall).exists
  obtain ⟨z₁, hz₁, hcl₁⟩ := ((mem_closure_iff_frequently.mp h₁).and_eventually hall).exists
  -- The interpolated map.
  let β : (J → unitInterval) → ℝ := fun y => perturbationCutoff (y α)
  have hβ0 : ∀ y, 0 ≤ β y := fun y => perturbationCutoff_nonneg _
  have hβ1 : ∀ y, β y ≤ 1 := fun y => perturbationCutoff_le_one _
  have hmem : ∀ y i, β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ) ∈ unitInterval := by
    intro y i
    have a0 := (H z₁ y i).property.1; have a1 := (H z₁ y i).property.2
    have c0 := (H z₀ y i).property.1; have c1 := (H z₀ y i).property.2
    have b0 := hβ0 y; have b1 := hβ1 y
    constructor <;> nlinarith [mul_nonneg b0 a0, mul_nonneg (sub_nonneg.2 b1) c0,
      mul_nonneg b0 (sub_nonneg.2 a1), mul_nonneg (sub_nonneg.2 b1) (sub_nonneg.2 c1)]
  let g : (J → unitInterval) → (J → unitInterval) :=
    fun y i => ⟨β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ), hmem y i⟩
  have hβc : Continuous β := continuous_perturbationCutoff.comp hev
  have hgc : Continuous g := by
    refine continuous_pi fun i => Continuous.subtype_mk ?_ _
    have h1 : Continuous fun y => (H z₁ y i : ℝ) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp (hHz z₁))
    have h0 : Continuous fun y => (H z₀ y i : ℝ) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp (hHz z₀))
    exact (hβc.mul h1).add ((continuous_const.sub hβc).mul h0)
  obtain ⟨y, hy⟩ := FixedPointProperty.out g hgc
  have hyi : ∀ i, β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ) = y i := fun i =>
    congrArg Subtype.val (congrFun hy i)
  by_cases hlo : (y α : ℝ) < 1 / 4
  · have hβy : β y = 1 := perturbationCutoff_of_le hlo.le
    have hfix : H z₁ y = y := funext fun i => Subtype.ext (by simpa [hβy] using hyi i)
    have := ha₁ z₁ hz₁ y hfix
    rw [this] at hlo; norm_num at hlo
  by_cases hhi : 3 / 4 < (y α : ℝ)
  · have hβy : β y = 0 := perturbationCutoff_of_ge hhi.le
    have hfix : H z₀ y = y := funext fun i => Subtype.ext (by simpa [hβy] using hyi i)
    have := ha₀ z₀ hz₀ y hfix
    rw [this] at hhi; norm_num at hhi
  obtain ⟨p, hp, hfar⟩ := hmoved y ⟨not_lt.mp hlo, not_lt.mp hhi⟩
  have e1 := hcl₁ p hp y
  have e0 := hcl₀ p hp y
  rw [Subtype.dist_eq, Real.dist_eq] at e1 e0 hfar
  rw [← hyi p.1] at hfar
  set a : ℝ := (H z₁ y p.1 : ℝ)
  set c : ℝ := (H z₀ y p.1 : ℝ)
  set d : ℝ := (H w y p.1 : ℝ)
  have b0 := hβ0 y
  have b1 := hβ1 y
  have key : |d - (β y * a + (1 - β y) * c)| ≤ ε := by
    rw [abs_le]
    obtain ⟨e1l, e1r⟩ := abs_lt.mp e1
    obtain ⟨e0l, e0r⟩ := abs_lt.mp e0
    constructor <;> nlinarith [mul_nonneg b0 (sub_nonneg.2 b1)]
  linarith

end TopologyByExample.CompleteInvariance
