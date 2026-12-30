/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Algebra.Algebra
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The square with flaps

A contractible compact metric space admits an open continuous surjection onto the unit interval
with all fibres homeomorphic to the interval, yet fails to be locally connected. The flaps are
parts of the surface `z = t * y` attached along the edge `y = 0` of the square `z = 0`. On the
complement of this edge the slope `z / y` detects the failure of local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Function Filter Topology Real
open scoped unitInterval

namespace TopologyByExample.SquareFlaps

/-- The length in the `y` direction of the flap over `t`, taken to be zero at zero. -/
def height (t : I) : I :=
  ⟨|sin (π / t)|, abs_nonneg _, abs_sin_le_one _⟩

/-- There is no flap at zero. -/
theorem height_zero : height 0 = 0 :=
  Subtype.ext <| by simp [height]

/-- The lengths vary continuously away from zero. -/
theorem continuousAt_height {t : I} (ht : t ≠ 0) : ContinuousAt height t := by
  apply tendsto_subtype_rng.mpr
  change ContinuousAt (fun u : I ↦ |sin (π / u)|) t
  fun_prop (disch := exact unitInterval.coe_ne_zero.mpr ht)

/-- The square in the plane `z = 0` and the flaps attached along the edge `y = 0`. -/
def carrier : Set (I × I × I) :=
  {p | p.2.2 = 0 ∨ (p.2.2 = p.1 * p.2.1 ∧ p.2.1 ≤ height p.1)}

/-- The square with flaps as a subspace of the cube. -/
abbrev Space := ↥carrier

/-- A point of the square. -/
def sheet (t y : I) : Space := ⟨(t, y, 0), Or.inl rfl⟩

/-- A point of a flap. -/
def flap (t y : I) (hy : y ≤ height t) : Space :=
  ⟨(t, y, t * y), Or.inr ⟨rfl, hy⟩⟩

/-- Projection to the parameter of the flaps. -/
def projection (x : Space) : I := x.val.1

/-- The projection is continuous. -/
theorem continuous_projection : Continuous projection := continuous_subtypeVal.fst

/-- The common edge projects onto the whole interval. -/
theorem surjective_projection : Surjective projection := fun t ↦ ⟨sheet t 0, rfl⟩

instance : Nontrivial Space := surjective_projection.nontrivial

/-- The possible discontinuity of the height at zero is harmless since `z = t * y`
forces any limit of flap points there to be on the square. -/
theorem isClosed_carrier : IsClosed carrier := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨t, y, z⟩ hp
  change ¬ (z = 0 ∨ z = t * y ∧ y ≤ height t) at hp
  have hn : ∀ᶠ p : I × I × I in 𝓝 (t, y, z), p.2.2 ≠ 0 :=
    continuous_snd.snd.continuousAt.eventually_ne fun h ↦ hp (.inl h)
  by_cases he : z = t * y
  · have ht : t ≠ 0 := fun h ↦ hp (.inl (by rw [he, h, zero_mul]))
    have hy : height t < y := lt_of_not_ge fun h ↦ hp (.inr ⟨he, h⟩)
    have hc : ContinuousAt (fun p : I × I × I ↦ height p.1) (t, y, z) :=
      (continuousAt_height ht).comp' continuous_fst.continuousAt
    have hlt := hc.eventually_lt continuous_snd.fst.continuousAt hy
    filter_upwards [hlt, hn] with p hp' hp''
    exact fun h ↦ h.elim hp'' fun h' ↦ hp'.not_ge h'.2
  · have hne : ∀ᶠ p : I × I × I in 𝓝 (t, y, z), p.2.2 ≠ p.1 * p.2.1 :=
      (isClosed_eq continuous_snd.snd (continuous_fst.mul continuous_snd.fst)).isOpen_compl
        |>.mem_nhds he
    filter_upwards [hne, hn] with p hp' hp''
    exact fun h ↦ h.elim hp'' fun h' ↦ hp' h'.1

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_carrier.isCompact

/-! ## A continuous section through every point -/

/-- On the flap through `(t,y,t*y)`, taper the chosen length to zero at the left endpoint. -/
private def taper (t y u : I) : I :=
  ⟨min (height u : ℝ) (min (y : ℝ) ((u : ℝ) / t)),
    le_min (height u).property.1 (le_min y.property.1 (div_nonneg u.property.1 t.property.1)),
    (min_le_left _ _).trans (height u).property.2⟩

private theorem taper_le (t y u : I) : taper t y u ≤ height u :=
  Subtype.coe_le_coe.mp (min_le_left _ _)

private theorem taper_self {t y : I} (ht : t ≠ 0) (hy : y ≤ height t) : taper t y t = y := by
  apply Subtype.ext
  change min (height t : ℝ) (min (y : ℝ) ((t : ℝ) / t)) = y
  rw [div_self (unitInterval.coe_ne_zero.mpr ht), min_eq_left y.property.2,
    min_eq_right (Subtype.coe_le_coe.mpr hy)]

private theorem continuous_taper (t y : I) : Continuous (taper t y) := by
  have hdiv : Continuous (fun u : I ↦ (u : ℝ) / t) := continuous_subtypeVal.div_const _
  apply continuous_iff_continuousAt.mpr
  intro u
  apply tendsto_subtype_rng.mpr
  by_cases hu : u = 0
  · subst u
    have hzero : taper t y 0 = 0 :=
      le_antisymm (by simpa only [height_zero] using taper_le t y 0) (taper t y 0).property.1
    rw [hzero, Set.Icc.coe_zero]
    have hlim : Tendsto (fun u : I ↦ (u : ℝ) / t) (𝓝 0) (𝓝 0) := by
      simpa only [Set.Icc.coe_zero, zero_div] using hdiv.tendsto 0
    exact tendsto_const_nhds.squeeze hlim (fun v ↦ (taper t y v).property.1)
      (fun _ ↦ (min_le_right _ _).trans (min_le_right _ _))
  · have hh : ContinuousAt (fun v : I ↦ (height v : ℝ)) u :=
      continuous_subtypeVal.continuousAt.comp' (continuousAt_height hu)
    exact hh.min (continuousAt_const.min hdiv.continuousAt)

/-- Every point of the square with flaps belongs to a global continuous section. -/
theorem exists_section (x : Space) :
    ∃ s : I → Space, Continuous s ∧ RightInverse s projection ∧ s (projection x) = x := by
  obtain ⟨⟨t, y, z⟩, hx⟩ := x
  change z = 0 ∨ z = t * y ∧ y ≤ height t at hx
  by_cases hz : z = 0
  · subst z
    exact ⟨fun u ↦ sheet u y, by unfold sheet; fun_prop, fun _ ↦ rfl, rfl⟩
  obtain ⟨rfl, hy⟩ := hx.resolve_left hz
  have ht : t ≠ 0 := fun h ↦ hz (by rw [h, zero_mul])
  refine ⟨fun u ↦ flap u (taper t y u) (taper_le t y u), ?_, fun _ ↦ rfl, ?_⟩
  · have := continuous_taper t y
    unfold flap
    fun_prop
  · apply Subtype.ext
    change (t, taper t y t, t * taper t y t) = (t, y, t * y)
    rw [taper_self ht hy]

/-- An open set containing a point contains a segment of any section through that point. -/
theorem isOpenMap_projection : IsOpenMap projection := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨s, hs, hr, hsx⟩ := exists_section x
  have hsU : s ⁻¹' U ∈ 𝓝 (projection x) :=
    hs.continuousAt.preimage_mem_nhds (hU.mem_nhds (hsx.symm ▸ hx))
  exact mem_of_superset hsU fun u hu ↦ ⟨s u, hu, hr u⟩

/-! ## The fibres are arcs -/

/-- The fibre at `t`, with its subspace topology. -/
abbrev Fibre (t : I) := {x : Space // projection x = t}

variable {t : I}

/-- The point at distance `y` from the common edge on the square side of a fibre. -/
private def onSheet (t y : I) : Fibre t := ⟨sheet t y, rfl⟩

/-- The point at coordinate `y` on the flap side of a fibre. -/
private def onFlap (t y : I) (hy : y ≤ height t) : Fibre t := ⟨flap t y hy, rfl⟩

private theorem fibre_cases (x : Fibre t) :
    (∃ y, x = onSheet t y) ∨ (∃ y hy, x = onFlap t y hy) := by
  obtain ⟨⟨⟨u, y, z⟩, hx⟩, hu⟩ := x
  change u = t at hu
  subst u
  change z = 0 ∨ z = t * y ∧ y ≤ height t at hx
  rcases hx with rfl | ⟨rfl, hy⟩
  · exact .inl ⟨y, rfl⟩
  · exact .inr ⟨y, hy, rfl⟩

/-- The signed coordinate along a fibre, negative on the flap. -/
private def coord (x : Fibre t) : ℝ :=
  (x.val.val.2.1 : ℝ) - 2 * ((x.val.val.2.2 : ℝ) / t)

private theorem coord_onSheet (t y : I) : coord (onSheet t y) = y := by
  simp [coord, onSheet, sheet]

private theorem coord_onFlap (t y : I) (hy : y ≤ height t) : coord (onFlap t y hy) = -y.val := by
  change (y : ℝ) - 2 * (((t * y : I) : ℝ) / t) = -(y : ℝ)
  by_cases ht : t = 0
  · have hy0 : y = 0 :=
      le_antisymm (by simpa only [ht, height_zero] using hy) y.property.1
    simp [hy0]
  rw [Set.Icc.coe_mul, mul_div_cancel_left₀ _ (unitInterval.coe_ne_zero.mpr ht)]
  ring

private theorem coord_mem (x : Fibre t) : coord x ∈ Icc (-(height t : ℝ)) 1 := by
  rcases fibre_cases x with ⟨y, rfl⟩ | ⟨y, hy, rfl⟩
  · rw [coord_onSheet]
    exact ⟨(neg_nonpos.mpr (height t).property.1).trans y.property.1, y.property.2⟩
  · rw [coord_onFlap]
    exact ⟨neg_le_neg (Subtype.coe_le_coe.mpr hy), (neg_nonpos.mpr y.property.1).trans zero_le_one⟩

private theorem onSheet_eq_onFlap {y z : I} {hz : z ≤ height t}
    (h : coord (onSheet t y) = coord (onFlap t z hz)) :
    onSheet t y = onFlap t z hz := by
  rw [coord_onSheet, coord_onFlap] at h
  have hy0 : y = 0 := Subtype.ext (le_antisymm (h.le.trans (neg_nonpos.mpr z.property.1))
    y.property.1)
  have hz0 : z = 0 := Subtype.ext (by simpa [hy0] using h.symm)
  subst y z
  apply Subtype.ext
  apply Subtype.ext
  change (t, (0 : I), (0 : I)) = (t, (0 : I), t * 0)
  rw [mul_zero]

private theorem coord_injective (t : I) : Injective (@coord t) := by
  intro x x' h
  rcases fibre_cases x with ⟨y, rfl⟩ | ⟨y, hy, rfl⟩ <;>
    rcases fibre_cases x' with ⟨z, rfl⟩ | ⟨z, hz, rfl⟩
  · rw [coord_onSheet, coord_onSheet] at h
    exact congrArg (onSheet t) (Subtype.ext h)
  · exact onSheet_eq_onFlap h
  · exact (onSheet_eq_onFlap h.symm).symm
  · rw [coord_onFlap, coord_onFlap] at h
    have : y = z := Subtype.ext (neg_injective h)
    subst z
    rfl

private theorem coord_surjective (t : I) :
    Surjective (fun x : Fibre t ↦ (⟨coord x, coord_mem x⟩ : Icc (-(height t : ℝ)) 1)) := by
  rintro ⟨s, hs, hs'⟩
  rcases le_total 0 s with h | h
  · exact ⟨onSheet t ⟨s, h, hs'⟩, Subtype.ext (coord_onSheet _ _)⟩
  · have hle : -s ≤ (height t : ℝ) := neg_le.mp hs
    let y : I := ⟨-s, neg_nonneg.mpr h, hle.trans (height t).property.2⟩
    refine ⟨onFlap t y hle, Subtype.ext ?_⟩
    exact (coord_onFlap t y hle).trans (neg_neg s)

/-- Every fibre is an arc, including the fibres where the flap has shrunk to a point. -/
theorem nonempty_fibreHomeomorph (t : I) : Nonempty (Fibre t ≃ₜ I) := by
  have : CompactSpace (Fibre t) :=
    isCompact_iff_compactSpace.mp (isClosed_eq continuous_projection continuous_const).isCompact
  let e : Fibre t ≃ Icc (-(height t : ℝ)) 1 :=
    Equiv.ofBijective _ ⟨fun _ _ h ↦ coord_injective t (congrArg Subtype.val h),
      coord_surjective t⟩
  have he : Continuous e := by
    suffices Continuous (@coord t) from this.subtype_mk coord_mem
    unfold coord
    fun_prop
  exact ⟨he.homeoOfEquivCompactToT2.trans
    (iccHomeoI _ _ ((neg_nonpos.mpr (height t).property.1).trans_lt zero_lt_one))⟩

/-- An open and closed continuous surjection onto the interval with all fibres arcs. -/
theorem open_arc_projection :
    Continuous projection ∧ Surjective projection ∧ IsOpenMap projection ∧
    IsClosedMap projection ∧ ∀ t : I, Nonempty (Fibre t ≃ₜ I) :=
  ⟨continuous_projection, surjective_projection, isOpenMap_projection,
    continuous_projection.isClosedMap, nonempty_fibreHomeomorph⟩

/-! ## Contraction along the fibres and then the common edge -/

/-- Retraction onto the common edge of the square and the flaps. -/
def edge : C(Space, Space) :=
  ⟨fun x ↦ sheet (projection x) 0, by unfold sheet projection; fun_prop⟩

private theorem shrink_mem (s : I) (x : Space) :
    (x.val.1, σ s * x.val.2.1, σ s * x.val.2.2) ∈ carrier := by
  rcases x.property with h | ⟨h, hy⟩
  · exact .inl (by rw [h, mul_zero])
  · exact .inr ⟨by rw [h, mul_left_comm], unitInterval.mul_le_right.trans hy⟩

/-- The interval fibres contract simultaneously to the common edge, fixing it pointwise. -/
theorem deformation :
    ∃ H : (ContinuousMap.id Space).Homotopy edge,
      (∀ s x, projection (H (s, x)) = projection x) ∧
      ∀ s t, H (s, sheet t 0) = sheet t 0 := by
  let H : (ContinuousMap.id Space).Homotopy edge := {
    toFun := fun p ↦ ⟨_, shrink_mem p.1 p.2⟩
    continuous_toFun := by fun_prop
    map_zero_left := fun x ↦ Subtype.ext (by simp)
    map_one_left := fun x ↦ Subtype.ext (by simp [edge, projection, sheet])
  }
  refine ⟨H, fun _ _ ↦ rfl, fun s t ↦ Subtype.ext ?_⟩
  change (t, σ s * 0, σ s * 0) = (t, (0 : I), (0 : I))
  rw [mul_zero]

/-- After contracting the fibres, contract the edge to the origin. -/
theorem contractibleSpace : ContractibleSpace Space := by
  obtain ⟨H, _⟩ := deformation
  let K : edge.Homotopy (ContinuousMap.const Space (sheet 0 0)) := {
    toFun := fun p ↦ sheet (σ p.1 * projection p.2) 0
    continuous_toFun := by unfold sheet projection; fun_prop
    map_zero_left := fun x ↦ by simp [edge]
    map_one_left := fun x ↦ by simp
  }
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨sheet 0 0, ⟨H.trans K⟩⟩

/-- The metric on the cube restricts to the square with flaps. -/
theorem metrizableSpace : TopologicalSpace.MetrizableSpace Space := inferInstance

/-! ## Slopes away from the common edge -/

/-- A sequence of parameters at which the flap lengths are all the same. -/
private def mark (d : ℝ) (hd : 0 ≤ d) (n : ℕ) : I :=
  ⟨((n : ℝ) + 1 + d)⁻¹, inv_nonneg.mpr (by positivity),
    inv_le_one_of_one_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n])⟩

private theorem mark_pos (d : ℝ) (hd : 0 ≤ d) (n : ℕ) : 0 < (mark d hd n : ℝ) :=
  inv_pos.mpr (by positivity)

private theorem tendsto_mark (d : ℝ) (hd : 0 ≤ d) : Tendsto (mark d hd) atTop (𝓝 0) := by
  apply tendsto_subtype_rng.mpr
  exact (tendsto_atTop_add_const_right _ d
    (tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop)).inv_tendsto_atTop

private theorem height_mark (d : ℝ) (hd : 0 ≤ d) (n : ℕ) :
    (height (mark d hd n) : ℝ) = |sin (d * π)| := by
  change |sin (π / ((n : ℝ) + 1 + d)⁻¹)| = _
  rw [div_inv_eq_mul, show π * ((n : ℝ) + 1 + d) = d * π + ((n + 1 : ℕ) : ℝ) * π by
    rw [Nat.cast_add, Nat.cast_one]
    ring]
  rw [sin_add_nat_mul_pi]
  simp [abs_pow]

private theorem height_trough (n : ℕ) : height (mark 0 le_rfl n) = 0 :=
  Subtype.ext (by simp [height_mark])

private theorem height_peak (n : ℕ) : height (mark (1/2) (by norm_num) n) = 1 := by
  apply Subtype.ext
  rw [height_mark, show (1:ℝ)/2 * π = π/2 by ring, sin_pi_div_two, abs_one, Set.Icc.coe_one]

/-- The slope is zero on the square and `t` on a flap off the common edge. -/
private def slope (x : Space) : ℝ := (x.val.2.2 : ℝ) / x.val.2.1

private theorem slope_flap (x : Space) (hy : 0 < x.val.2.1)
    (hx : x.val.2.2 = x.val.1 * x.val.2.1) : slope x = x.val.1 := by
  unfold slope
  rw [hx, Set.Icc.coe_mul, mul_div_cancel_right₀ _ (unitInterval.coe_ne_zero.mpr hy.ne')]

private theorem slope_ne_trough (x : Space) (hy : 0 < x.val.2.1) (n : ℕ) :
    slope x ≠ (mark 0 le_rfl n : ℝ) := by
  intro he
  rcases x.property with h | ⟨h, h'⟩
  · have hz : slope x = 0 := by simp [slope, h]
    exact (mark_pos 0 le_rfl n).ne (hz.symm.trans he)
  · have ht : x.val.1 = mark 0 le_rfl n := Subtype.ext ((slope_flap x hy h).symm.trans he)
    rw [ht, height_trough] at h'
    exact hy.not_ge h'

/-- A connected set missing the common edge and meeting the square lies in the square. -/
theorem lies_in_sheet {S : Set Space} (hS : IsPreconnected S)
    (hy : ∀ x ∈ S, 0 < x.val.2.1) {a : Space} (ha : a ∈ S) (ha' : a.val.2.2 = 0)
    {b : Space} (hb : b ∈ S) : b.val.2.2 = 0 := by
  by_contra h
  have hs : ContinuousOn slope S := by
    unfold slope
    exact ContinuousOn.div (by fun_prop) (by fun_prop)
      (fun x hx ↦ unitInterval.coe_ne_zero.mpr (hy x hx).ne')
  have hsa : slope a = 0 := by simp [slope, ha']
  have hsb : 0 < slope b :=
    div_pos (lt_of_le_of_ne b.val.2.2.property.1 (unitInterval.coe_ne_zero.mpr h).symm)
      (unitInterval.coe_pos.mpr (hy b hb))
  have hlim := (tendsto_subtype_rng.mp (tendsto_mark 0 le_rfl)).eventually
    (gt_mem_nhds hsb)
  obtain ⟨n, hn⟩ := hlim.exists
  obtain ⟨x, hx, he⟩ := hS.intermediate_value ha hb hs
    (show (mark 0 le_rfl n : ℝ) ∈ Icc (slope a) (slope b) from
      ⟨hsa.le.trans (mark_pos 0 le_rfl n).le, le_of_lt hn⟩)
  exact slope_ne_trough x (hy x hx) n he

/-- Along successive full-height flaps, approach a specified point of the left edge. -/
private def approach (y : I) (n : ℕ) : Space :=
  flap (mark (1/2) (by norm_num) n) y (by rw [height_peak]; exact y.property.2)

private theorem tendsto_approach (y : I) :
    Tendsto (approach y) atTop (𝓝 (sheet 0 y)) := by
  have ht := tendsto_mark (1/2) (by norm_num)
  have hz := ht.mul (tendsto_const_nhds (x := y))
  rw [zero_mul] at hz
  exact tendsto_subtype_rng.mpr (ht.prodMk_nhds (tendsto_const_nhds.prodMk_nhds hz))

/-- At every point of the left edge except the common endpoint, deleting the common
edge leaves a neighbourhood containing no connected neighbourhood of the point. -/
theorem no_connected_nhds {y : I} (hy : 0 < y) :
    ∃ U ∈ 𝓝 (sheet 0 y), ¬ ∃ V ∈ 𝓝 (sheet 0 y), IsPreconnected V ∧ V ⊆ U := by
  refine ⟨{x : Space | 0 < x.val.2.1}, ?_, ?_⟩
  · exact (isOpen_lt continuous_const continuous_subtypeVal.snd.fst).mem_nhds hy
  rintro ⟨V, hV, hconn, hsub⟩
  obtain ⟨n, hn⟩ := ((tendsto_approach y).eventually hV).exists
  have he := lies_in_sheet hconn (fun _ hx ↦ hsub hx) (mem_of_mem_nhds hV) rfl hn
  exact mul_ne_zero (unitInterval.coe_ne_zero.mp (mark_pos _ _ n).ne') hy.ne' he

/-- The square with flaps is not locally connected. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  obtain ⟨U, hU, h⟩ := no_connected_nhds (show (0 : I) < 1 from zero_lt_one)
  exact fun hl ↦ h (locallyConnectedSpace_iff_connected_subsets.mp hl _ U hU)

end TopologyByExample.SquareFlaps
