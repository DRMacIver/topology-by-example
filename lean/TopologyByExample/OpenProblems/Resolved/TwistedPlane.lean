/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.TwistedTube
public import TopologyByExample.OpenProblems.Resolved.TwistedAngles
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Tactic

/-!
# Twisted long planes

Let `u α` be functions from the long ray to the circle such that `u β / u α` is continuous below
`α` for `α < β`. We define a surface whose points are the pairs `(p, z)`, where `p` is a point of
the long ray and `z` is a complex number of norm `rad p`. The map `(p, z) ↦ (p, u α p * z)` is a
chart of the open set of the points with `p < α`. This surface is simply connected, not compact, and
the closures of its countable subsets are compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter Order

namespace TopologyByExample.OpenProblems.Resolved.TwistedPlane

open LongRay TwistedTube Directions Twist

/-- The condition for a family of angles. -/
@[expose] public def Coherent (u : OmegaOne → LongRay → Circle) : Prop :=
  ∀ β α, β < α → ContinuousOn (fun p ↦ u α p / u β p) (Iio (ofOmegaOne β))

/-- The points of the surface. -/
@[expose] public def Plane (_u : OmegaOne → LongRay → Circle) : Type :=
  {x : LongRay × ℂ // ‖x.2‖ = rad x.1}

variable {u : OmegaOne → LongRay → Circle}

/-- The projection to the long ray. -/
@[expose] public def height (x : Plane u) : LongRay := x.val.1

/-- The chart with index `α`, seen as a map to the plane. -/
@[expose] public noncomputable def coord (α : OmegaOne) (x : Plane u) : ℂ := u α x.val.1 * x.val.2

/-- The inverse of the chart with index `α`. -/
@[expose] public noncomputable def chart (u : OmegaOne → LongRay → Circle) (α : OmegaOne)
    (q : Piece α) : Plane u :=
  ⟨(q.val.1.val, ((u α q.val.1.val)⁻¹ : Circle) * q.val.2.val), by
    rw [norm_mul, Circle.norm_coe, one_mul]
    exact q.property⟩

/-- The topology for which all charts are homeomorphisms. -/
public noncomputable instance : TopologicalSpace (Plane u) :=
  ⨆ α, TopologicalSpace.coinduced (chart u α) inferInstance

private theorem isOpen_iff {U : Set (Plane u)} : IsOpen U ↔ ∀ α, IsOpen (chart u α ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

private theorem continuousAt_div (hu : Coherent u) {α β : OmegaOne} {p : LongRay}
    (hα : p < ofOmegaOne α) (hβ : p < ofOmegaOne β) : ContinuousAt (fun p ↦ u α p / u β p) p := by
  rcases lt_trichotomy α β with h | rfl | h
  · have h1 := ((hu α β h).continuousAt (Iio_mem_nhds hα)).inv
    exact h1.congr (.of_forall fun p ↦ inv_div _ _)
  · simp only [div_self']
    exact continuousAt_const
  · exact (hu β α h).continuousAt (Iio_mem_nhds hβ)

private theorem norm_coe {α : OmegaOne} (q : Piece α) : ‖q.val.2.val‖ = rad q.val.1.val :=
  q.property

private theorem coord_chart (α : OmegaOne) (q : Piece α) : coord α (chart u α q) = q.val.2.val := by
  change (u α q.val.1.val : ℂ) * (((u α q.val.1.val)⁻¹ : Circle) * q.val.2.val) = _
  rw [← mul_assoc, ← Circle.coe_mul, mul_inv_cancel, Circle.coe_one, one_mul]

private theorem chart_injective (α : OmegaOne) : Injective (chart u α) := fun q r h ↦ by
  have h1 : q.val.1 = r.val.1 := Subtype.ext (congrArg height h)
  have h2 := congrArg (coord α) h
  rw [coord_chart, coord_chart] at h2
  exact Subtype.ext (Prod.ext h1 (Subtype.ext h2))

private theorem isOpenEmbedding_chart (hu : Coherent u) (α : OmegaOne) :
    IsOpenEmbedding (chart u α) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.2 fun U hU ↦ isOpen_iff.1 hU α)
    (chart_injective α) fun V hV ↦ isOpen_iff.2 fun β ↦ ?_
  let O : Set (Piece β) := {q | q.val.1.val < ofOmegaOne α}
  have hO : IsOpen O := isOpen_Iio.preimage
    (by fun_prop : Continuous fun q : Piece β ↦ q.val.1.val)
  have hr : Continuous fun q : O ↦ u α q.val.val.1.val / u β q.val.val.1.val :=
    continuous_iff_continuousAt.2 fun q ↦
      (continuousAt_div hu q.property q.val.val.1.property).comp
        (f := fun q : O ↦ q.val.val.1.val) (by fun_prop)
  let z : O → ℂ := fun q ↦ (u α q.val.val.1.val / u β q.val.val.1.val : Circle) * q.val.val.2.val
  have hz : ∀ q, ‖z q‖ = rad q.val.val.1.val := fun q ↦ by
    rw [norm_mul, Circle.norm_coe, one_mul]
    exact norm_coe q.val
  let g : O → Piece α := fun q ↦ ⟨(⟨q.val.val.1.val, q.property⟩, ⟨z q, by
    rw [mem_closedBall_zero_iff, hz]
    exact rad_le_one _⟩), hz q⟩
  have hg : Continuous g := by
    refine .subtype_mk (.prodMk (by fun_prop) (.subtype_mk ?_ _)) _
    exact ((by fun_prop : Continuous fun c : Circle ↦ (c : ℂ)).comp hr).mul (by fun_prop)
  have he (q : O) : chart u α (g q) = chart u β q.val := by
    refine Subtype.ext (Prod.ext rfl ?_)
    change (((u α q.val.val.1.val)⁻¹ : Circle) : ℂ) *
      ((u α q.val.val.1.val / u β q.val.val.1.val : Circle) * q.val.val.2.val) = _
    rw [← mul_assoc, ← Circle.coe_mul, ← mul_div_assoc,
      inv_mul_cancel, one_div]
    rfl
  convert hO.isOpenMap_subtypeVal _ (hV.preimage hg) using 1
  ext q
  constructor
  · rintro ⟨r, hr, h⟩
    have hq : q ∈ O := by
      have h1 : r.val.1.val = q.val.1.val := congrArg height h
      change q.val.1.val < _
      rw [← h1]
      exact r.val.1.property
    refine ⟨⟨q, hq⟩, ?_, rfl⟩
    rwa [mem_preimage, chart_injective α ((he ⟨q, hq⟩).trans h.symm)]
  · rintro ⟨r, hr, rfl⟩
    exact ⟨_, hr, he r⟩

private theorem range_chart (α : OmegaOne) :
    range (chart u α) = height ⁻¹' Iio (ofOmegaOne α) := by
  ext x
  constructor
  · rintro ⟨q, rfl⟩
    exact q.val.1.property
  · intro hx
    have h : ‖coord α x‖ = rad x.val.1 := by
      rw [coord, norm_mul, Circle.norm_coe, one_mul, x.property]
    refine ⟨⟨(⟨x.val.1, hx⟩, ⟨coord α x, ?_⟩), h⟩, Subtype.ext (Prod.ext rfl ?_)⟩
    · rw [mem_closedBall_zero_iff, h]
      exact rad_le_one _
    · change (((u α x.val.1)⁻¹ : Circle) : ℂ) * (u α x.val.1 * x.val.2) = _
      rw [← mul_assoc, ← Circle.coe_mul, inv_mul_cancel, Circle.coe_one, one_mul]

public theorem continuous_height : Continuous (height : Plane u → LongRay) :=
  continuous_iSup_dom.2 fun _ ↦ continuous_coinduced_dom.2 <| by
    change Continuous fun q : Piece _ ↦ q.val.1.val
    fun_prop

public theorem continuousAt_coord (hu : Coherent u) {α : OmegaOne} {x : Plane u}
    (hx : height x < ofOmegaOne α) : ContinuousAt (coord α) x := by
  obtain ⟨q, rfl⟩ : x ∈ range (chart u α) := by rwa [range_chart]
  rw [← (isOpenEmbedding_chart hu α).continuousAt_iff]
  have h1 : coord α ∘ chart u α = fun q ↦ q.val.2.val := funext (coord_chart α)
  rw [h1]
  fun_prop

private theorem exists_height_lt₂ (x y : Plane u) :
    ∃ α, ⊥ < α ∧ height x < ofOmegaOne α ∧ height y < ofOmegaOne α := by
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne (max (height x) (height y))
  have h := hα.trans (strictMono_ofOmegaOne (lt_succ α))
  exact ⟨succ α, bot_lt_succ α, (le_max_left _ _).trans_lt h, (le_max_right _ _).trans_lt h⟩

public theorem t2Space (hu : Coherent u) : T2Space (Plane u) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨α, -, hx, hy⟩ := exists_height_lt₂ x y
  obtain ⟨q, rfl⟩ : x ∈ range (chart u α) := by rwa [range_chart]
  obtain ⟨r, rfl⟩ : y ∈ range (chart u α) := by rwa [range_chart]
  obtain ⟨U, V, hU, hV, hq, hr, hd⟩ := t2_separation fun h : q = r ↦ hxy (h ▸ rfl)
  have h := isOpenEmbedding_chart hu α
  exact ⟨_, _, h.isOpenMap _ hU, h.isOpenMap _ hV, mem_image_of_mem _ hq, mem_image_of_mem _ hr,
    (disjoint_image_iff h.injective).2 hd⟩

public theorem isOpen_piece (α : OmegaOne) :
    IsOpen (height ⁻¹' Iio (ofOmegaOne α) : Set (Plane u)) :=
  isOpen_Iio.preimage continuous_height

/-- The points below `α` form a plane. -/
public theorem nonempty_homeomorph (hu : Coherent u) {α : OmegaOne} (h : ⊥ < α) :
    Nonempty (↥(height ⁻¹' Iio (ofOmegaOne α) : Set (Plane u)) ≃ₜ ℂ) := by
  obtain ⟨e⟩ := nonempty_piece_homeomorph h
  rw [← range_chart]
  exact ⟨(Homeomorph.unitBall.trans
    (e.trans (isOpenEmbedding_chart hu α).isEmbedding.toHomeomorph)).symm⟩

public theorem exists_plane (hu : Coherent u) (x : Plane u) : ∃ U : Set (Plane u), IsOpen U ∧
    x ∈ U ∧ Nonempty (↥U ≃ₜ (Fin 2 → ℝ)) := by
  obtain ⟨α, h0, hα, -⟩ := exists_height_lt₂ x x
  obtain ⟨e⟩ := nonempty_homeomorph hu h0
  refine ⟨_, isOpen_piece α, hα, ⟨e.trans ?_⟩⟩
  exact Complex.equivRealProdCLM.toHomeomorph.trans Homeomorph.finTwoArrow.symm

public theorem isCompact_height_le (hu : Coherent u) (a : LongRay) :
    IsCompact {x : Plane u | height x ≤ a} := by
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne a
  have h1 : IsCompact {p : Dom α | p.val ≤ a} := by
    rw [Subtype.isCompact_iff]
    convert isCompact_Icc (a := (⊥ : LongRay)) (b := a) using 1
    ext p
    exact ⟨fun ⟨q, hq, h⟩ ↦ ⟨bot_le, h ▸ hq⟩, fun h ↦ ⟨⟨p, h.2.trans_lt hα⟩, h.2, rfl⟩⟩
  have : CompactSpace Disc := isCompact_iff_compactSpace.1 (isCompact_closedBall _ _)
  have h2 : IsCompact {q : Piece α | q.val.1.val ≤ a} := by
    rw [Subtype.isCompact_iff]
    have h3 : IsClosed {q : Dom α × Disc | ‖q.2.val‖ = rad q.1.val} :=
      isClosed_eq (by fun_prop) (continuous_rad.comp (by fun_prop))
    convert (h1.prod isCompact_univ).inter_right h3 using 1
    ext q
    exact ⟨fun ⟨r, hr, h⟩ ↦ h ▸ ⟨⟨hr, mem_univ _⟩, r.property⟩, fun h ↦ ⟨⟨q, h.2⟩, h.1.1, rfl⟩⟩
  convert h2.image (isOpenEmbedding_chart hu α).continuous using 1
  ext x
  constructor
  · intro hx
    obtain ⟨q, rfl⟩ : x ∈ range (chart u α) := by
      rw [range_chart]
      exact lt_of_le_of_lt hx hα
    exact ⟨q, hx, rfl⟩
  · rintro ⟨q, hq, rfl⟩
    exact hq

public theorem not_compactSpace : ¬ CompactSpace (Plane u) := fun _ ↦ by
  obtain ⟨a, ha⟩ := (isCompact_range (continuous_height (u := u))).bddAbove
  obtain ⟨p, hp⟩ := exists_gt a
  let x : Plane u := ⟨(p, (rad p : ℂ)), by
    rw [Complex.norm_real, Real.norm_of_nonneg (rad_nonneg p)]⟩
  exact not_le.2 hp (ha (mem_range_self x))

/-- The closures of the countable sets are compact. -/
public theorem isCompact_closure (hu : Coherent u) {C : Set (Plane u)} (hC : C.Countable) :
    IsCompact (closure C) := by
  have := t2Space hu
  obtain ⟨a, ha⟩ := LongRay.bddAbove_of_countable (hC.image height)
  have h := isCompact_height_le hu a
  exact h.of_isClosed_subset isClosed_closure
    (closure_minimal (fun x hx ↦ ha (mem_image_of_mem _ hx)) h.isClosed)

public theorem pathConnectedSpace (hu : Coherent u) : PathConnectedSpace (Plane u) := by
  refine ⟨⟨⟨(⊥, 0), by rw [norm_zero, rad_eq_zero.2 rfl]⟩⟩, fun x y ↦ ?_⟩
  obtain ⟨α, h0, hx, hy⟩ := exists_height_lt₂ x y
  obtain ⟨e⟩ := nonempty_homeomorph hu h0
  have h := (PathConnectedSpace.joined (e ⟨x, hx⟩) (e ⟨y, hy⟩)).map
    (continuous_subtypeVal.comp e.symm.continuous)
  simpa using h

/-- Each map from a compact space is homotopic to a constant map. -/
public theorem exists_homotopy (hu : Coherent u) {S : Type*} [TopologicalSpace S] [CompactSpace S]
    {f : S → Plane u} (hf : Continuous f) : ∃ (H : S × Icc (0 : ℝ) 1 → Plane u) (c : Plane u),
      Continuous H ∧ (∀ s, H (s, ⟨0, left_mem_Icc.mpr zero_le_one⟩) = f s) ∧
      ∀ s, H (s, ⟨1, right_mem_Icc.mpr zero_le_one⟩) = c := by
  obtain ⟨a, ha⟩ := (isCompact_range (continuous_height.comp hf)).bddAbove
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne a
  have hfα : ∀ s, height (f s) < ofOmegaOne α := fun s ↦ (ha (mem_range_self s)).trans_lt hα
  obtain ⟨e⟩ := nonempty_homeomorph hu (α := succ α) (bot_lt_succ α)
  have hfα' : ∀ s, height (f s) < ofOmegaOne (succ α) := fun s ↦
    (hfα s).trans (strictMono_ofOmegaOne (lt_succ α))
  refine ⟨fun q ↦ (e.symm (((1 - q.2.val : ℝ) : ℂ) * e ⟨f q.1, hfα' q.1⟩)).val,
    (e.symm 0).val, ?_, fun s ↦ ?_, fun s ↦ ?_⟩
  · have h1 := e.continuous
    have h2 := e.symm.continuous
    fun_prop
  · simp
  · simp

end TopologyByExample.OpenProblems.Resolved.TwistedPlane
