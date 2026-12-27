/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.SphereSurjective
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic

/-!
# The monotone Effros property is not preserved by monotone equivalence

Let `Y` be the two-dimensional sphere with an arc attached at the north pole. The sphere is
homogeneous, `Y` is a monotone image of the sphere, and the sphere is a monotone image of `Y`. But
`Y` does not have the monotone version of the Effros property. If a monotone surjection `f` of `Y`
moves points by at most `1/2` and takes a point `a` of the arc to a point `b` of the sphere, both
different from the attaching point `c`, then the fibres of `b` and of `c` are connected and meet
both the sphere and the arc, so `f(c) = b` and `f(c) = c`. Here we use that maps of the
sphere to itself near the identity are surjective.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SphereWithWhisker

open SphereSurjective

/-- The sphere with an arc attached at the north pole. -/
private abbrev Y : Type :=
  {p : Sph × ℝ // p.2 = 0 ∨ (p.1 = north ∧ p.2 ∈ Icc (0 : ℝ) 1)}

/-- The inclusion of the sphere. -/
private def base (x : Sph) : Y := ⟨(x, 0), Or.inl rfl⟩

/-- The inclusion of the arc. -/
private def tip (t : unitInterval) : Y := ⟨(north, t), Or.inr ⟨rfl, t.property⟩⟩

private theorem continuous_base : Continuous base :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem continuous_tip : Continuous tip :=
  (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

private theorem snd_nonneg (y : Y) : 0 ≤ y.val.2 := by
  rcases y.property with h | h
  · rw [h]
  · exact h.2.1

private theorem eq_base {y : Y} (h : y.val.2 = 0) : y = base y.val.1 :=
  Subtype.ext (Prod.ext rfl h)

/-- The parametrisation of the sphere by cylindrical coordinates. -/
private noncomputable def cyl (t : ℝ) (z : Icc (-1 : ℝ) 1) : Sph :=
  mk (√(1 - z.val ^ 2) * (Circle.exp t : ℂ)) z (by
    have h : 0 ≤ 1 - z.val ^ 2 := by nlinarith [z.property.1, z.property.2]
    rw [norm_mul, Circle.norm_coe, mul_one, Complex.norm_real, Real.norm_eq_abs, sq_abs,
      Real.sq_sqrt h]
    ring)

private theorem continuous_cyl : Continuous fun p : ℝ × Icc (-1 : ℝ) 1 ↦ cyl p.1 p.2 := by
  refine Continuous.subtype_mk ((WithLp.prod_continuous_toLp 2 ℂ ℝ).comp ?_) _
  refine Continuous.prodMk (Continuous.mul ?_ ?_) (by fun_prop)
  · exact Complex.continuous_ofReal.comp (by fun_prop)
  · exact continuous_subtypeVal.comp (Circle.exp.continuous.comp continuous_fst)

private theorem snd_mem (x : Sph) : x.val.snd ∈ Icc (-1 : ℝ) 1 := by
  have h := eq_one x
  constructor <;> nlinarith [sq_nonneg ‖x.val.fst‖]

private theorem exists_cyl (x : Sph) : ∃ t, cyl t ⟨x.val.snd, snd_mem x⟩ = x := by
  refine ⟨Complex.arg x.val.fst, ext ?_ rfl⟩
  change (√(1 - x.val.snd ^ 2) : ℂ) * (Circle.exp _ : ℂ) = x.val.fst
  rw [show 1 - x.val.snd ^ 2 = ‖x.val.fst‖ ^ 2 by linarith [eq_one x],
    Real.sqrt_sq (norm_nonneg _), Circle.coe_exp]
  exact Complex.norm_mul_exp_arg_mul_I _

/-- The parallels of the sphere are connected. -/
private theorem isConnected_parallel {z : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) :
    IsConnected {x : Sph | x.val.snd = z} := by
  have h : {x : Sph | x.val.snd = z} = range fun t ↦ cyl t ⟨z, hz⟩ := by
    ext x
    constructor
    · rintro rfl; exact exists_cyl x
    · rintro ⟨t, rfl⟩; rfl
  rw [h]
  exact isConnected_range (continuous_cyl.comp (continuous_id.prodMk continuous_const))

private instance : ConnectedSpace Sph := by
  have : ConnectedSpace (Icc (-1 : ℝ) 1) :=
    isConnected_iff_connectedSpace.1 (isConnected_Icc (by norm_num))
  have h : Function.Surjective fun p : ℝ × Icc (-1 : ℝ) 1 ↦ cyl p.1 p.2 := fun x ↦ by
    obtain ⟨t, ht⟩ := exists_cyl x
    exact ⟨(t, _), ht⟩
  exact h.connectedSpace continuous_cyl

private def south : Sph := mk 0 (-1) (by simp)

private theorem south_ne : south ≠ north := fun h ↦ by
  have h1 : (-1 : ℝ) = 1 := congrArg (fun x : Sph ↦ x.val.snd) h
  norm_num at h1

private instance : Nontrivial Sph := ⟨⟨_, _, south_ne⟩⟩

private theorem isMetricContinuum_sphere : IsMetricContinuum Sph :=
  ⟨⟨inferInstance, isCompact_iff_compactSpace.1 (isCompact_sphere _ _), inferInstance,
    inferInstance⟩, inferInstance⟩

/-- The scaling factor of the monotone map. -/
private noncomputable def fac (z : ℝ) : ℝ := √(max 0 (-(4 * z) / (1 - z)))

/-- The map which collapses the upper half of the sphere. -/
private noncomputable def shrink (x : Sph) : Sph :=
  mk (fac x.val.snd * x.val.fst) (min 1 (2 * x.val.snd + 1)) (by
    have h := eq_one x
    have hz := snd_mem x
    rw [norm_mul, Complex.norm_real, mul_pow, Real.norm_eq_abs, sq_abs, fac,
      Real.sq_sqrt (le_max_left _ _)]
    rcases le_total 0 x.val.snd with h1 | h1
    · rw [max_eq_left (div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [hz.2])),
        min_eq_left (by linarith)]
      ring
    · have h2 : 0 < 1 - x.val.snd := by linarith
      rw [max_eq_right (div_nonneg (by linarith) h2.le), min_eq_right (by linarith),
        show ‖x.val.fst‖ ^ 2 = (1 - x.val.snd) * (1 + x.val.snd) by linarith]
      field_simp
      ring)

private theorem shrink_upper {x : Sph} (h : 0 ≤ x.val.snd) : shrink x = north := by
  refine ext ?_ (min_eq_left (by linarith))
  change (fac x.val.snd : ℂ) * _ = 0
  have : fac x.val.snd = 0 := by
    unfold fac
    rw [max_eq_left (div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [(snd_mem x).2])),
      Real.sqrt_zero]
  rw [this, Complex.ofReal_zero, zero_mul]

private theorem fac_pos {z : ℝ} (h : z < 0) : 0 < fac z :=
  Real.sqrt_pos.2 (lt_max_of_lt_right (div_pos (by linarith) (by linarith)))

/-- The point is determined by its image if it lies in the lower half. -/
private theorem shrink_lower {x : Sph} (h : x.val.snd < 0) :
    (shrink x).val.snd = 2 * x.val.snd + 1 ∧
      x.val.fst = (fac x.val.snd : ℂ)⁻¹ * (shrink x).val.fst := by
  refine ⟨min_eq_right (by linarith), ?_⟩
  change _ = (fac x.val.snd : ℂ)⁻¹ * ((fac x.val.snd : ℂ) * _)
  rw [inv_mul_cancel_left₀ (Complex.ofReal_ne_zero.2 (fac_pos h).ne')]

private theorem shrink_ne {x : Sph} (h : x.val.snd < 0) : shrink x ≠ north := fun h1 ↦ by
  have h2 : (shrink x).val.snd = 1 := congrArg (fun x : Sph ↦ x.val.snd) h1
  linarith [(shrink_lower h).1]

private theorem continuous_shrink : Continuous shrink := by
  refine Continuous.subtype_mk ((WithLp.prod_continuous_toLp 2 ℂ ℝ).comp ?_) _
  have h1 : Continuous fun x : Sph ↦ x.val.snd :=
    (WithLp.continuous_snd 2 ℂ ℝ).comp continuous_subtypeVal
  have h2 : Continuous fun x : Sph ↦ x.val.fst :=
    (WithLp.continuous_fst 2 ℂ ℝ).comp continuous_subtypeVal
  have h3 : Continuous fun x : Sph ↦ fac x.val.snd := by
    have h4 : (fun x : Sph ↦ fac x.val.snd) =
        fun x ↦ √(-(4 * min x.val.snd 0) / (1 - min x.val.snd 0)) := by
      funext x
      unfold fac
      rcases le_total x.val.snd 0 with h | h
      · rw [min_eq_left h, max_eq_right (div_nonneg (by linarith) (by linarith))]
      · rw [min_eq_right h, max_eq_left (div_nonpos_of_nonpos_of_nonneg (by linarith)
          (by linarith [(snd_mem x).2]))]
        simp
    rw [h4]
    refine (Continuous.div (by fun_prop) (by fun_prop) fun x ↦ ?_).sqrt
    linarith [min_le_right x.val.snd 0]
  exact ((Complex.continuous_ofReal.comp h3).mul h2).prodMk (by fun_prop)

/-- The monotone map of the sphere onto `Y`. -/
private noncomputable def toY (x : Sph) : Y :=
  ⟨(shrink x, max 0 x.val.snd), by
    rcases le_total 0 x.val.snd with h | h
    · exact Or.inr ⟨shrink_upper h, le_max_left _ _, max_le zero_le_one (snd_mem x).2⟩
    · exact Or.inl (max_eq_left h)⟩

private theorem isMonotoneMap_toY : IsMonotoneMap toY := by
  have hc : Continuous toY := by
    refine (continuous_shrink.prodMk (continuous_const.max ?_)).subtype_mk _
    exact (WithLp.continuous_snd 2 ℂ ℝ).comp continuous_subtypeVal
  -- the fibres over the arc
  have harc (t : unitInterval) : toY ⁻¹' {tip t} = {x : Sph | x.val.snd = t} := by
    ext x
    constructor
    · intro h
      have h1 : shrink x = north := congrArg (fun y : Y ↦ y.val.1) h
      have h2 : max 0 x.val.snd = t := congrArg (fun y : Y ↦ y.val.2) h
      have h3 : 0 ≤ x.val.snd := not_lt.1 fun h3 ↦ shrink_ne h3 h1
      rwa [max_eq_right h3] at h2
    · intro h
      have h' : x.val.snd = t := h
      have h3 : 0 ≤ x.val.snd := h' ▸ t.property.1
      exact Subtype.ext (Prod.ext (shrink_upper h3) ((max_eq_right h3).trans h'))
  have harc' (t : unitInterval) : IsConnected (toY ⁻¹' {tip t}) := by
    rw [harc]
    exact isConnected_parallel ⟨by linarith [t.property.1], t.property.2⟩
  -- the other fibres
  have hpt {y : Sph} (hy : y ≠ north) : ∃ x, toY ⁻¹' {base y} = {x} := by
    have h1 := eq_one y
    have h2 : y.val.snd < 1 := by
      refine lt_of_le_of_ne (snd_mem y).2 fun h ↦ hy (ext ?_ h)
      rw [h] at h1
      exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (by linarith))
    have h3 := (snd_mem y).1
    let z := (y.val.snd - 1) / 2
    have hz : z < 0 := by simp only [z]; linarith
    have hz1 : -1 ≤ z := by simp only [z]; linarith
    have hf := fac_pos hz
    have hf2 : fac z ^ 2 = -(4 * z) / (1 - z) := by
      unfold fac
      rw [Real.sq_sqrt (le_max_left _ _), max_eq_right (div_nonneg (by linarith) (by linarith))]
    let x : Sph := mk ((fac z : ℂ)⁻¹ * y.val.fst) z (by
      rw [norm_mul, norm_inv, Complex.norm_real, Real.norm_of_nonneg hf.le, mul_pow, inv_pow, hf2,
        show ‖y.val.fst‖ ^ 2 = -(4 * z) * (1 + z) by simp only [z]; linarith]
      have h4 : z ≠ 0 := hz.ne
      have h5 : 1 - z ≠ 0 := by linarith
      field_simp
      ring)
    refine ⟨x, ?_⟩
    ext x'
    constructor
    · intro h
      have h4 : shrink x' = y := congrArg (fun y : Y ↦ y.val.1) h
      have h5 : x'.val.snd < 0 := not_le.1 fun h5 ↦ hy (h4 ▸ shrink_upper h5)
      obtain ⟨h6, h7⟩ := shrink_lower h5
      rw [h4] at h6 h7
      have h8 : x'.val.snd = z := by simp only [z]; linarith
      exact ext (by rw [h7, h8]; rfl) h8
    · rintro rfl
      refine Subtype.ext (Prod.ext (ext ?_ ?_) (max_eq_left hz.le))
      · change (fac z : ℂ) * ((fac z : ℂ)⁻¹ * y.val.fst) = y.val.fst
        rw [mul_inv_cancel_left₀ (Complex.ofReal_ne_zero.2 hf.ne')]
      · change min 1 (2 * z + 1) = y.val.snd
        rw [min_eq_right (by linarith)]; simp only [z]; ring
  have hall (y : Y) : IsConnected (toY ⁻¹' {y}) := by
    by_cases h : y.val.1 = north
    · have : ∃ t, y = tip t := by
        rcases y.property with h1 | h1
        · exact ⟨0, Subtype.ext (Prod.ext h h1)⟩
        · exact ⟨⟨_, h1.2⟩, Subtype.ext (Prod.ext h rfl)⟩
      obtain ⟨t, rfl⟩ := this
      exact harc' t
    · rw [eq_base (y.property.resolve_right fun h1 ↦ h h1.1)]
      obtain ⟨x, hx⟩ := hpt h
      rw [hx]; exact isConnected_singleton
  exact ⟨hc, fun y ↦ (hall y).nonempty, hall⟩

private theorem isMonotoneMap_fst : IsMonotoneMap fun y : Y ↦ y.val.1 := by
  refine ⟨by fun_prop, fun x ↦ ⟨base x, rfl⟩, fun x ↦ ?_⟩
  by_cases h : x = north
  · have : (fun y : Y ↦ y.val.1) ⁻¹' {x} = range tip := by
      ext y
      constructor
      · intro hy
        have hy' : y.val.1 = north := h ▸ hy
        rcases y.property with h1 | h1
        · exact ⟨0, Subtype.ext (Prod.ext hy'.symm h1.symm)⟩
        · exact ⟨⟨_, h1.2⟩, Subtype.ext (Prod.ext hy'.symm rfl)⟩
      · rintro ⟨t, rfl⟩; exact h.symm
    rw [this]; exact isConnected_range continuous_tip
  · have : (fun y : Y ↦ y.val.1) ⁻¹' {x} = {base x} := by
      ext y
      constructor
      · intro hy
        have hy' : y.val.1 = x := hy
        have := eq_base (y.property.resolve_right fun h1 ↦ h (hy' ▸ h1.1))
        rw [hy'] at this; exact this
      · rintro rfl; rfl
    rw [this]; exact isConnected_singleton

private theorem isMetricContinuum : IsMetricContinuum Y := by
  have h := isMonotoneMap_toY
  have := isMetricContinuum_sphere.1.2.1
  refine ⟨⟨⟨base south, base north, fun h ↦ south_ne (congrArg (fun y : Y ↦ y.val.1) h)⟩,
    h.2.1.compactSpace h.1, h.2.1.connectedSpace h.1, inferInstance⟩, inferInstance⟩

/-- A connected set which meets the sphere and the arc contains the attaching point. -/
private theorem mem_of_meets {C : Set Y} (hC : IsPreconnected C) {y z : Y} (hy : y ∈ C)
    (hy' : y.val.2 = 0) (hz : z ∈ C) (hz' : z.val.1 = north) : base north ∈ C := by
  by_contra hcon
  have h1 : IsOpen {y : Y | y.val.1 ≠ north} := isOpen_ne_fun (by fun_prop) continuous_const
  have h2 : IsOpen {y : Y | 0 < y.val.2} := isOpen_lt continuous_const (by fun_prop)
  have hor {y : Y} (hy : y ∈ C) : y.val.1 ≠ north ∨ 0 < y.val.2 := by
    by_contra! h
    refine hcon ?_
    have h3 := eq_base (le_antisymm h.2 (snd_nonneg y))
    rw [h.1] at h3
    exact h3 ▸ hy
  obtain ⟨w, -, hw1, hw2⟩ := hC _ _ h1 h2 (fun y hy ↦ hor hy)
    ⟨y, hy, (hor hy).resolve_right (by rw [hy']; exact lt_irrefl _)⟩
    ⟨z, hz, (hor hz).resolve_left (not_not.2 hz')⟩
  rcases w.property with h | h
  · exact (show 0 < w.val.2 from hw2).ne' h
  · exact hw1 h.1

private theorem not_effros {δ : ℝ} (hδ : 0 < δ) (h : ∀ a b : Y, dist a b < δ →
    ∃ f : Y → Y, IsMonotoneMap f ∧ f a = b ∧ ∀ y : Y, dist (f y) y ≤ 1 / 2) : False := by
  obtain ⟨x, hx, hxδ⟩ : ∃ x : Sph, x ≠ north ∧ dist north x < δ := by
    have h1 : (𝓝[≠] north).NeBot := inferInstance
    obtain ⟨x, h2, h3⟩ := ((mem_nhdsWithin_of_mem_nhds
      (Metric.ball_mem_nhds north hδ)) |> fun h ↦ h1.nonempty_of_mem
        (Filter.inter_mem h self_mem_nhdsWithin))
    exact ⟨x, h3, by rw [dist_comm]; exact h2⟩
  let η : unitInterval := ⟨min 1 (δ / 2), le_min zero_le_one (by linarith), min_le_left _ _⟩
  have hη : 0 < (η : ℝ) := lt_min one_pos (by linarith)
  obtain ⟨f, ⟨hf, -, hfib⟩, hab, hd⟩ := h (tip η) (base x) (by
    refine max_lt hxδ ?_
    change dist (η : ℝ) 0 < δ
    rw [Real.dist_eq, sub_zero, abs_of_pos hη]
    exact (min_le_right _ _).trans_lt (by linarith))
  -- the sphere is mapped onto the sphere modulo the arc
  have hsurj : Function.Surjective fun x ↦ (f (base x)).val.1 :=
    surjective_of_near (continuous_fst.comp (continuous_subtypeVal.comp (hf.comp continuous_base)))
      fun x ↦ (le_max_left _ _).trans (hd (base x))
  -- a point of the arc is mapped to the attaching point
  obtain ⟨t, ht, hft⟩ : ∃ t : unitInterval, 0 < (t : ℝ) ∧ f (tip t) = base north := by
    have h1 : IsPreconnected (f ∘ tip '' Icc η 1) :=
      isPreconnected_Icc.image _ (hf.comp continuous_tip).continuousOn
    have h2 : (f (tip 1)).val.1 = north := by
      have h3 : dist (f (tip 1)).val.2 1 ≤ 1 / 2 := (le_max_right _ _).trans (hd (tip 1))
      rw [Real.dist_eq, abs_le] at h3
      rcases (f (tip 1)).property with h4 | h4
      · linarith [h3.1]
      · exact h4.1
    obtain ⟨t, ht, h3⟩ := mem_of_meets h1 ⟨η, ⟨le_rfl, η.property.2⟩, hab⟩ rfl
      ⟨1, ⟨η.property.2, le_rfl⟩, rfl⟩ h2
    exact ⟨t, hη.trans_le ht.1, h3⟩
  have h1 : f (base north) = base x := by
    obtain ⟨s, hs⟩ := hsurj x
    have hs' : (f (base s)).val.1 = x := hs
    have h2 : f (base s) = base x := by
      have h3 := eq_base ((f (base s)).property.resolve_right fun h3 ↦ hx (hs' ▸ h3.1))
      rwa [hs'] at h3
    exact mem_of_meets (hfib (base x)).isPreconnected (y := base s) h2 rfl (z := tip η) hab rfl
  have h2 : f (base north) = base north := by
    obtain ⟨s, hs⟩ := hsurj north
    obtain ⟨s', hs'⟩ : base north ∈ range (f ∘ base) :=
      mem_of_meets (isPreconnected_range (hf.comp continuous_base)) (y := base x) ⟨north, h1⟩ rfl
        (z := f (base s)) ⟨s, rfl⟩ hs
    exact mem_of_meets (hfib (base north)).isPreconnected (y := base s') hs' rfl
      (z := tip t) hft rfl
  exact hx (congrArg (fun y : Y ↦ y.val.1) (h1.symm.trans h2))

/-- **TBE-OP-4437.** The sphere with an arc attached is monotonically equivalent to the sphere, but
it does not have the monotone Effros property. -/
public theorem op4437 :
    ¬ HoustonAndNadlerContinua.CookMonotoneEffrosForMonotoneEquivalentToHomogeneous := by
  intro h
  obtain ⟨δ, hδ, h1⟩ := h Sph Y toY (fun y ↦ y.val.1) isMetricContinuum_sphere
    exists_homeomorph isMetricContinuum isMonotoneMap_toY isMonotoneMap_fst (1 / 2) (by norm_num)
  exact not_effros hδ h1

end TopologyByExample.OpenProblems.Resolved.SphereWithWhisker
