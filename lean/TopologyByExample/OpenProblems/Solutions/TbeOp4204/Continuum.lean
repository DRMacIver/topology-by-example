/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4204.Space
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Theorems.ArcJoining

/-!
# A disc with a spiral: a non-circular arcwise connected continuum with a free arc

For the space `X = D ∪ S` of `TbeOp4204.Space` we show:

* `X` is a metric continuum: compact (closed and bounded), connected (`D` and `S` are connected and
  share the centre), Hausdorff, metrizable and nondegenerate;
* `X` is arcwise connected: every point is joined to the centre by a segment of `D` or by an initial
  piece of the spiral;
* `X` has a free arc, the piece `γ [1, 2]` of the spiral: its interior is cut out of `X` by the open
  conditions `0 < x` and `ρ 1 < ‖z‖ < ρ 2`;
* `X` is not homeomorphic to the circle: removing the two boundary points `(±1, 0)` of the disc
  leaves `X` connected (the punctured disc is star-shaped about the centre), whereas removing any
  two points disconnects the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-! ### Basic membership facts -/

theorem zero_mem_D : (0 : E) ∈ D := by simp [D]

theorem zero_mem_XS : (0 : E) ∈ XS := Or.inl zero_mem_D

theorem gam_mem_XS {t : ℝ} (ht : 0 ≤ t) : gam t ∈ XS := Or.inr ⟨t, ht, rfl⟩

/-- The centre of the disc as a point of `X`. -/
def c0 : X := ⟨0, zero_mem_XS⟩

/-- The spiral as a map into `X` (for `t ≥ 0`). -/
def gamX (t : ℝ) (ht : 0 ≤ t) : X := ⟨gam t, gam_mem_XS ht⟩

theorem isConnected_D : IsConnected D := by
  have h : D = (fun z : ℂ ↦ ((z, 0) : E)) '' closedBall 0 1 := by
    ext ⟨z, x⟩
    simp only [D, mem_ofPred_eq, mem_image, mem_closedBall, dist_zero_right, Prod.mk.injEq]
    constructor
    · rintro ⟨h1, rfl⟩; exact ⟨z, h1, rfl, rfl⟩
    · rintro ⟨w, hw, rfl, rfl⟩; exact ⟨hw, rfl⟩
  rw [h]
  exact ((convex_closedBall (0 : ℂ) 1).isConnected (nonempty_closedBall.2 (by norm_num))).image _
    (by fun_prop)

theorem isConnected_S : IsConnected S :=
  isConnected_Ici.image _ continuous_gam.continuousOn

theorem isConnected_XS : IsConnected XS := by
  refine isConnected_D.union ?_ isConnected_S
  exact ⟨0, zero_mem_D, 0, mem_Ici.2 le_rfl, gam_zero⟩

instance : ConnectedSpace X := isConnected_iff_connectedSpace.1 isConnected_XS

theorem one_mem_XS : ((1 : ℂ), (0 : ℝ)) ∈ XS := Or.inl ⟨by simp, rfl⟩

theorem neg_one_mem_XS : ((-1 : ℂ), (0 : ℝ)) ∈ XS := Or.inl ⟨by simp, rfl⟩

instance : Nontrivial X :=
  ⟨⟨c0, ⟨((1 : ℂ), (0 : ℝ)), one_mem_XS⟩, fun h ↦ by
    have := congrArg (fun p : X ↦ (p : E).1) h
    simp [c0] at this⟩⟩

/-- `X` is a metric continuum. -/
theorem isMetricContinuum_X : IsMetricContinuum X :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-! ### Arc connectedness -/

theorem arcJoined_c0_D (p : X) (hp : (p : E) ∈ D) : ArcJoined c0 p := by
  refine arcJoined_of_segment_subset (s := XS) (x := c0) (y := p) ?_
  intro q hq
  rw [segment_eq_image'] at hq
  obtain ⟨t, ⟨ht0, ht1⟩, rfl⟩ := hq
  left
  change ‖((0 : E) + t • ((p : E) - 0)).1‖ ≤ 1 ∧ ((0 : E) + t • ((p : E) - 0)).2 = 0
  simp only [zero_add, sub_zero, Prod.smul_fst, Prod.smul_snd, hp.2, smul_zero, and_true]
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ht0]
  nlinarith [hp.1, norm_nonneg (p : E).1]

theorem arcJoined_c0_gam {t : ℝ} (ht : 0 ≤ t) : ArcJoined c0 (gamX t ht) := by
  intro hne
  have ht' : 0 < t := by
    rcases eq_or_lt_of_le ht with h | h
    · subst h; exact (hne (Subtype.ext (by simp [c0, gamX, gam_zero]))).elim
    · exact h
  let q : Path c0 (gamX t ht) :=
    { toFun := fun u ↦ ⟨gam (u * t), gam_mem_XS (mul_nonneg u.property.1 ht)⟩
      continuous_toFun := by
        refine Continuous.subtype_mk ?_ _
        exact continuous_gam.comp (continuous_subtypeVal.mul continuous_const)
      source' := Subtype.ext (by simp [c0, gam_zero])
      target' := Subtype.ext (by simp [gamX]) }
  refine ⟨q, fun u v h ↦ ?_⟩
  have h' : gam (u * t) = gam (v * t) := congrArg Subtype.val h
  have := gam_injOn (mem_Ici.2 (mul_nonneg u.property.1 ht))
    (mem_Ici.2 (mul_nonneg v.property.1 ht)) h'
  exact Subtype.ext (mul_right_cancel₀ ht'.ne' this)

theorem arcJoined_c0 (p : X) : ArcJoined c0 p := by
  rcases p.property with hp | ⟨t, ht, hpt⟩
  · exact arcJoined_c0_D p hp
  · have : p = gamX t ht := Subtype.ext hpt.symm
    rw [this]; exact arcJoined_c0_gam ht

instance : InjectivelyPathConnectedSpace X :=
  ⟨fun x y ↦ ((arcJoined_c0 x).symm.trans (arcJoined_c0 y))⟩

/-! ### A free arc -/

/-- The free arc `u ↦ γ (1 + u)`. -/
def freeArc (u : unitInterval) : X :=
  gamX (1 + u) (by linarith [u.property.1])

theorem continuous_freeArc : Continuous freeArc := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_gam.comp (continuous_const.add continuous_subtypeVal)

theorem injective_freeArc : Function.Injective freeArc := by
  intro u v h
  have h' : gam (1 + u) = gam (1 + v) := congrArg Subtype.val h
  have := gam_injOn (mem_Ici.2 (by linarith [u.property.1]))
    (mem_Ici.2 (by linarith [v.property.1])) h'
  exact Subtype.ext (by linarith)

theorem isEmbedding_freeArc : Topology.IsEmbedding freeArc :=
  (continuous_freeArc.isClosedEmbedding injective_freeArc).isEmbedding

theorem freeArc_image_open :
    IsOpen (freeArc '' {t : unitInterval | 0 < (t : ℝ) ∧ (t : ℝ) < 1}) := by
  have hV : IsOpen {p : E | 0 < p.2 ∧ rho 1 < ‖p.1‖ ∧ ‖p.1‖ < rho 2} :=
    (isOpen_lt continuous_const continuous_snd).inter
      ((isOpen_lt continuous_const (continuous_norm.comp continuous_fst)).inter
        (isOpen_lt (continuous_norm.comp continuous_fst) continuous_const))
  convert hV.preimage continuous_subtypeVal using 1
  ext p
  simp only [mem_image, mem_ofPred_eq, mem_preimage]
  constructor
  · rintro ⟨u, ⟨hu0, hu1⟩, rfl⟩
    have h1 : (0 : ℝ) ≤ 1 + u := by linarith
    refine ⟨sig_pos (by linarith), ?_, ?_⟩
    · change rho 1 < ‖(gam (1 + u)).1‖
      rw [norm_gam_fst h1]; exact rho_strictMono (by linarith)
    · change ‖(gam (1 + u)).1‖ < rho 2
      rw [norm_gam_fst h1]; exact rho_strictMono (by linarith)
  · rintro ⟨h0, h1, h2⟩
    rcases p.property with hp | ⟨t, ht, hpt⟩
    · exact absurd hp.2 h0.ne'
    · rw [← hpt, norm_gam_fst ht] at h1 h2
      have a := rho_strictMono.lt_iff_lt.1 h1
      have b := rho_strictMono.lt_iff_lt.1 h2
      refine ⟨⟨t - 1, by linarith, by linarith⟩,
        ⟨by simp; linarith, by simp; linarith⟩, Subtype.ext ?_⟩
      simp [freeArc, gamX, hpt]

/-! ### Not a circle -/

/-- Two distinct points disconnect the circle. -/
theorem circle_not_isPreconnected_compl_pair (a b : Circle) (hab : a ≠ b) :
    ¬ IsPreconnected ({a, b}ᶜ : Set Circle) := by
  intro hpre
  set a1 := (a : ℂ).re
  set a2 := (a : ℂ).im
  set d1 := (b : ℂ).re - a1
  set d2 := (b : ℂ).im - a2
  have ha : a1 ^ 2 + a2 ^ 2 = 1 := by
    have := Circle.normSq_coe a
    rw [Complex.normSq_apply] at this; nlinarith
  have hb : (b : ℂ).re ^ 2 + (b : ℂ).im ^ 2 = 1 := by
    have := Circle.normSq_coe b
    rw [Complex.normSq_apply] at this; nlinarith
  have hd : 0 < d1 ^ 2 + d2 ^ 2 := by
    by_contra h
    have h1 : d1 = 0 := by nlinarith [sq_nonneg d1, sq_nonneg d2]
    have h2 : d2 = 0 := by nlinarith [sq_nonneg d1, sq_nonneg d2]
    exact hab (Circle.ext (Complex.ext (by simp only [d1] at h1; linarith)
      (by simp only [d2] at h2; linarith))).symm
  -- the side function
  let g : Circle → ℝ := fun z ↦ ((z : ℂ).im - a2) * d1 - ((z : ℂ).re - a1) * d2
  have hg : Continuous g := by fun_prop
  -- zeros of `g` on the circle are `a` and `b`
  have hzero : ∀ z : Circle, g z = 0 → z = a ∨ z = b := by
    intro z hz
    set z1 := (z : ℂ).re
    set z2 := (z : ℂ).im
    have hz1 : z1 ^ 2 + z2 ^ 2 = 1 := by
      have := Circle.normSq_coe z
      rw [Complex.normSq_apply] at this; nlinarith
    set n := d1 ^ 2 + d2 ^ 2
    set t := ((z1 - a1) * d1 + (z2 - a2) * d2) / n
    have hz : (z2 - a2) * d1 - (z1 - a1) * d2 = 0 := hz
    have e1 : z1 - a1 = t * d1 := by
      simp only [t]; field_simp; linear_combination (-d2) * hz
    have e2 : z2 - a2 = t * d2 := by
      simp only [t]; field_simp; linear_combination d1 * hz
    have hdot : a1 * d1 + a2 * d2 = -n / 2 := by
      simp only [n, d1, d2]; linear_combination (1 / 2 : ℝ) * hb - (1 / 2 : ℝ) * ha
    have ht : t * (t - 1) * n = 0 := by
      have : (a1 + t * d1) ^ 2 + (a2 + t * d2) ^ 2 = 1 := by
        rw [← e1, ← e2]; ring_nf; linarith
      linear_combination this - ha - 2 * t * hdot
    rcases mul_eq_zero.1 ht with h | h
    · rcases mul_eq_zero.1 h with h | h
      · left
        refine Circle.ext (Complex.ext ?_ ?_)
        · change z1 = a1; rw [h] at e1; linarith
        · change z2 = a2; rw [h] at e2; linarith
      · right
        have h1 : t = 1 := by linarith
        refine Circle.ext (Complex.ext ?_ ?_)
        · change z1 = (b : ℂ).re; rw [h1] at e1; simp only [d1] at e1; linarith
        · change z2 = (b : ℂ).im; rw [h1] at e2; simp only [d2] at e2; linarith
    · exact absurd h hd.ne'
  -- two points where `g` has opposite signs
  set m := Real.sqrt (d1 ^ 2 + d2 ^ 2)
  have hm : 0 < m := Real.sqrt_pos.2 hd
  have hm2 : m ^ 2 = d1 ^ 2 + d2 ^ 2 := Real.sq_sqrt hd.le
  set k := a1 * d2 - a2 * d1
  have hdot : a1 * d1 + a2 * d2 = -(d1 ^ 2 + d2 ^ 2) / 2 := by
    simp only [d1, d2]; linear_combination (1 / 2 : ℝ) * hb - (1 / 2 : ℝ) * ha
  have hk : k ^ 2 < m ^ 2 := by
    have e : k ^ 2 + (a1 * d1 + a2 * d2) ^ 2 = m ^ 2 := by
      rw [hm2]; simp only [k]; linear_combination (d1 ^ 2 + d2 ^ 2) * ha
    have : 0 < (a1 * d1 + a2 * d2) ^ 2 := by rw [hdot]; nlinarith [hd]
    linarith
  have hk' : |k| < m := abs_lt_of_sq_lt_sq hk hm.le
  have hw (s : ℝ) (hs : s ^ 2 = 1) : ‖(⟨-s * d2 / m, s * d1 / m⟩ : ℂ)‖ = 1 := by
    have h2 : ‖(⟨-s * d2 / m, s * d1 / m⟩ : ℂ)‖ ^ 2 = 1 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_mk]
      field_simp
      linear_combination (d1 ^ 2 + d2 ^ 2) * hs - hm2
    have := norm_nonneg (⟨-s * d2 / m, s * d1 / m⟩ : ℂ)
    nlinarith
  let w (s : ℝ) (hs : s ^ 2 = 1) : Circle :=
    ⟨⟨-s * d2 / m, s * d1 / m⟩, mem_sphere_zero_iff_norm.2 (hw s hs)⟩
  have hgw (s : ℝ) (hs : s ^ 2 = 1) : g (w s hs) = s * m + k := by
    change (s * d1 / m - a2) * d1 - (-s * d2 / m - a1) * d2 = s * m + k
    simp only [k]
    field_simp
    linear_combination (-s) * hm2
  have hga : g a = 0 := by simp [g, a1, a2]
  have hgb : g b = 0 := by simp only [g, d1, d2]; ring
  have hmem (z : Circle) (hz : g z ≠ 0) : z ∈ ({a, b}ᶜ : Set Circle) := by
    rintro (rfl | rfl)
    · exact hz hga
    · exact hz hgb
  have e1 : (1 : ℝ) ^ 2 = 1 := by norm_num
  have e2 : (-1 : ℝ) ^ 2 = 1 := by norm_num
  have hk2 := abs_lt.1 hk'
  have hp : g (w 1 e1) ≠ 0 := by rw [hgw 1 e1]; linarith
  have hn : g (w (-1) e2) ≠ 0 := by rw [hgw (-1) e2]; linarith
  obtain ⟨z, hz, hz0⟩ := hpre.intermediate_value (hmem _ hn) (hmem _ hp) hg.continuousOn
    (show (0 : ℝ) ∈ Icc _ _ by
      rw [hgw 1 e1, hgw (-1) e2]
      constructor <;> linarith)
  rcases hzero z hz0 with rfl | rfl
  · exact hz (Or.inl rfl)
  · exact hz (Or.inr rfl)

/-- The boundary point `(1, 0)` of the disc. -/
def pPlus : X := ⟨((1 : ℂ), (0 : ℝ)), one_mem_XS⟩

/-- The boundary point `(-1, 0)` of the disc. -/
def pMinus : X := ⟨((-1 : ℂ), (0 : ℝ)), neg_one_mem_XS⟩

theorem pPlus_ne_pMinus : pPlus ≠ pMinus := by
  intro h
  have := congrArg (fun p : X ↦ ((p : E).1).re) h
  simp [pPlus, pMinus] at this
  norm_num at this

/-- The disc minus `(±1, 0)` is star-shaped about the centre. -/
theorem starConvex_D_diff :
    StarConvex ℝ (0 : E) (D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))}) := by
  intro p hp a b ha hb hab
  obtain ⟨⟨hp1, hp2⟩, hpn⟩ := hp
  simp only [smul_zero, zero_add]
  refine ⟨⟨?_, by simp [hp2]⟩, ?_⟩
  · rw [Prod.smul_fst, norm_smul, Real.norm_eq_abs, abs_of_nonneg hb]
    nlinarith [norm_nonneg p.1]
  · rcases eq_or_lt_of_le (show b ≤ 1 by linarith) with h | h
    · rw [h, one_smul]; exact hpn
    · intro hm
      have hn : ‖(b • p).1‖ = 1 := by
        rcases hm with hm | hm <;> rw [hm] <;> simp
      rw [Prod.smul_fst, norm_smul, Real.norm_eq_abs, abs_of_nonneg hb] at hn
      nlinarith [norm_nonneg p.1]

theorem isPreconnected_compl_pair : IsPreconnected ({pPlus, pMinus}ᶜ : Set X) := by
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
  have h : Subtype.val '' ({pPlus, pMinus}ᶜ : Set X) =
      (D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))}) ∪ S := by
    ext q
    simp only [mem_image, mem_compl_iff, mem_insert_iff, mem_singleton_iff, mem_union,
      Set.mem_sdiff]
    constructor
    · rintro ⟨p, hp, rfl⟩
      rcases p.property with hD | hS
      · refine Or.inl ⟨hD, ?_⟩
        rintro (h | h)
        · exact hp (Or.inl (Subtype.ext h))
        · exact hp (Or.inr (Subtype.ext h))
      · exact Or.inr hS
    · rintro (⟨hD, hn⟩ | hS)
      · refine ⟨⟨q, Or.inl hD⟩, ?_, rfl⟩
        rintro (h | h)
        · exact hn (Or.inl (congrArg Subtype.val h))
        · exact hn (Or.inr (congrArg Subtype.val h))
      · refine ⟨⟨q, Or.inr hS⟩, ?_, rfl⟩
        obtain ⟨t, ht, rfl⟩ := hS
        have hpm : ∀ r : ℂ, ‖r‖ = 1 → gam t ≠ (r, (0 : ℝ)) := by
          intro r hr he
          have h0 : t = 0 := (gam_mem_D_iff ht).1 (by rw [he]; exact ⟨hr.le, rfl⟩)
          rw [h0, gam_zero] at he
          have := congrArg (fun p : E ↦ ‖p.1‖) he
          simp [hr] at this
        rintro (h | h)
        · exact hpm 1 (by simp) (congrArg Subtype.val h)
        · exact hpm (-1) (by simp) (congrArg Subtype.val h)
  rw [h]
  have h0 : (0 : E) ∈ D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))} := by
    refine ⟨zero_mem_D, ?_⟩
    rintro (h | h) <;> simp [Prod.ext_iff] at h
  exact IsPreconnected.union 0 h0 ⟨0, mem_Ici.2 le_rfl, gam_zero⟩
    (starConvex_D_diff.isPathConnected h0).isConnected.isPreconnected
    isConnected_S.isPreconnected

/-- `X` is not homeomorphic to the circle. -/
theorem not_nonempty_homeomorph_circle : ¬ Nonempty (X ≃ₜ Circle) := by
  rintro ⟨φ⟩
  have h := isPreconnected_compl_pair.image φ φ.continuous.continuousOn
  rw [Set.image_compl_eq φ.bijective, image_pair] at h
  exact circle_not_isPreconnected_compl_pair _ _ (φ.injective.ne pPlus_ne_pMinus) h

end TopologyByExample.OpenProblems.Solutions.TbeOp4204
