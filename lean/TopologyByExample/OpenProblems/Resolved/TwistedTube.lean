/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Directions
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic
import TopologyByExample.Theorems.OrderIntervals

/-!
# A twisted long plane

In the twisted product of the long ray and the disc, take the circle of radius `ρ p` over the point
`p`, where `ρ` vanishes at the first point and is one from some point on. The result is a connected
surface which is not compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample.LongRay

namespace TopologyByExample.OpenProblems.Resolved.TwistedTube

open Directions Twist

/-- The point from which on the radius is one. -/
noncomputable def edge : LongRay := ofOmegaOne (Order.succ ⊥)

theorem bot_eq_ofOmegaOne : (⊥ : LongRay) = ofOmegaOne ⊥ := rfl

theorem bot_lt_ofOmegaOne {α : OmegaOne} (h : ⊥ < α) : (⊥ : LongRay) < ofOmegaOne α := by
  rw [bot_eq_ofOmegaOne]
  exact strictMono_ofOmegaOne h

theorem bot_lt_edge : (⊥ : LongRay) < edge := bot_lt_ofOmegaOne (Order.lt_succ ⊥)

theorem exists_radius : ∃ ρ : LongRay → ℝ, Continuous ρ ∧ (∀ p, 0 ≤ ρ p) ∧ (∀ p, ρ p ≤ 1) ∧
    (∀ p, ρ p = 0 ↔ p = ⊥) ∧ ∀ p, edge ≤ p → ρ p = 1 := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense ⊥ edge
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense bot_lt_edge hD hd
  have hle : (⊥ : LongRay) ≤ edge := bot_lt_edge.le
  have h0 : e ⟨⊥, left_mem_Icc.2 hle⟩ = ⟨0, by simp⟩ := by
    refine le_antisymm ?_ (Subtype.mk_le_mk.2 (e _).property.1)
    rw [← e.le_symm_apply]
    exact Subtype.mk_le_mk.2 bot_le
  have h1 : e ⟨edge, right_mem_Icc.2 hle⟩ = ⟨1, by simp⟩ := by
    refine le_antisymm (Subtype.mk_le_mk.2 (e _).property.2) ?_
    rw [← e.symm_apply_le]
    exact Subtype.mk_le_mk.2 (e.symm _).property.2
  refine ⟨fun p ↦ (e (projIcc ⊥ edge hle p)).val, by
    have := e.continuous
    fun_prop, fun p ↦ (e _).property.1, fun p ↦ (e _).property.2, fun p ↦ ⟨fun h ↦ ?_, ?_⟩,
    fun p hp ↦ ?_⟩
  · have h2 : e (projIcc ⊥ edge hle p) = e ⟨⊥, left_mem_Icc.2 hle⟩ := h0 ▸ Subtype.ext h
    have h3 := (projIcc_eq_left bot_lt_edge).1 (e.injective h2)
    exact le_bot_iff.1 h3
  · rintro rfl
    change (e (projIcc ⊥ edge hle ⊥)).val = 0
    rw [projIcc_of_le_left hle le_rfl, h0]
  · change (e (projIcc ⊥ edge hle p)).val = 1
    rw [projIcc_of_right_le hle hp, h1]

/-- The radius of the circle over a point. -/
noncomputable def rad : LongRay → ℝ := exists_radius.choose

theorem continuous_rad : Continuous rad := exists_radius.choose_spec.1

theorem rad_nonneg (p : LongRay) : 0 ≤ rad p := exists_radius.choose_spec.2.1 p

theorem rad_le_one (p : LongRay) : rad p ≤ 1 := exists_radius.choose_spec.2.2.1 p

theorem rad_eq_zero {p : LongRay} : rad p = 0 ↔ p = ⊥ := exists_radius.choose_spec.2.2.2.1 p

theorem rad_eq_one {p : LongRay} (h : edge ≤ p) : rad p = 1 := exists_radius.choose_spec.2.2.2.2 p h

theorem exists_dom_homeomorph {α : OmegaOne} (h : ⊥ < α) :
    ∃ E : Dom α ≃ₜ Ico (0 : ℝ) 1, ∀ p, (E p).val = 0 ↔ p.val = ⊥ := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense ⊥ (ofOmegaOne α)
  have hlt := bot_lt_ofOmegaOne h
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense hlt hD hd
  have h0 : e ⟨⊥, left_mem_Icc.2 hlt.le⟩ = ⟨0, by simp⟩ := by
    refine le_antisymm ?_ (Subtype.mk_le_mk.2 (e _).property.1)
    rw [← e.le_symm_apply]
    exact Subtype.mk_le_mk.2 bot_le
  have h1 : e ⟨_, right_mem_Icc.2 hlt.le⟩ = ⟨1, by simp⟩ := by
    refine le_antisymm (Subtype.mk_le_mk.2 (e _).property.2) ?_
    rw [← e.symm_apply_le]
    exact Subtype.mk_le_mk.2 (e.symm _).property.2
  let E : Dom α ≃ₜ Ico (0 : ℝ) 1 :=
    { toFun p := ⟨(e ⟨p.val, bot_le, le_of_lt p.property⟩).val, (e _).property.1, by
        have h2 : e ⟨p.val, bot_le, le_of_lt p.property⟩ < e ⟨_, right_mem_Icc.2 hlt.le⟩ :=
          e.lt_iff_lt.2 (Subtype.mk_lt_mk.2 p.property)
        rw [h1] at h2
        exact h2⟩
      invFun t := ⟨(e.symm ⟨t.val, t.property.1, t.property.2.le⟩).val, by
        have h2 : e.symm ⟨t.val, t.property.1, t.property.2.le⟩ <
            e.symm (e ⟨_, right_mem_Icc.2 hlt.le⟩) := by
          rw [h1]
          exact e.symm.lt_iff_lt.2 (Subtype.mk_lt_mk.2 t.property.2)
        rw [e.symm_apply_apply] at h2
        exact h2⟩
      left_inv p := by simp
      right_inv t := by simp
      continuous_toFun := by
        have := e.continuous
        fun_prop
      continuous_invFun := by
        have := e.symm.continuous
        fun_prop }
  refine ⟨E, fun p ↦ ⟨fun h2 ↦ ?_, fun h2 ↦ ?_⟩⟩
  · have h3 : e ⟨p.val, bot_le, le_of_lt p.property⟩ = e ⟨⊥, left_mem_Icc.2 hlt.le⟩ :=
      h0 ▸ Subtype.ext h2
    exact congrArg Subtype.val (e.injective h3)
  · have h3 : e ⟨p.val, bot_le, le_of_lt p.property⟩ = ⟨0, by simp⟩ := by
      rw [← h0]
      exact congrArg e (Subtype.ext h2)
    exact congrArg Subtype.val h3

/-- The surface: the circle of radius `rad p` over each point `p`. -/
def Tube : Type := {x : Twist Disc // ‖x.2.val‖ = rad x.1}

/-- The topology of a subspace. -/
noncomputable instance : TopologicalSpace Tube := inferInstanceAs (TopologicalSpace (Subtype _))

instance : T2Space Tube := inferInstanceAs (T2Space (Subtype _))

/-- The projection to the long ray. -/
def height (x : Tube) : LongRay := x.val.1

theorem continuous_val : Continuous (Subtype.val : Tube → Twist Disc) := continuous_subtypeVal

theorem isEmbedding_val : IsEmbedding (Subtype.val : Tube → Twist Disc) := .subtypeVal

theorem continuous_height : Continuous height := continuous_pos.comp continuous_val

theorem norm_chart {α : OmegaOne} (q : Dom α × Disc) :
    ‖(chart α q).2.val‖ = ‖q.2.val‖ := by
  change ‖(ScaledSpace.act _ q.2 : Disc).val‖ = _
  rw [coe_act (inv_pos.2 (weight_pos _ _)), norm_turn (inv_pos.2 (weight_pos _ _))]

theorem isClosed_tube : IsClosed {x : Twist Disc | ‖x.2.val‖ = rad x.1} := by
  rw [← isOpen_compl_iff, Twist.isOpen_iff]
  intro α
  have h : chart α ⁻¹' {x : Twist Disc | ‖x.2.val‖ = rad x.1}ᶜ =
      {q : Dom α × Disc | ‖q.2.val‖ = rad q.1.val}ᶜ := by
    ext q
    change ¬(‖(chart α q).2.val‖ = rad q.1.val) ↔ _
    rw [norm_chart]
    rfl
  rw [h, isOpen_compl_iff]
  exact isClosed_eq (by fun_prop) (continuous_rad.comp (by fun_prop))

/-- The part of a chart which belongs to the surface. -/
abbrev Piece (α : OmegaOne) : Type := {q : Dom α × Disc // ‖q.2.val‖ = rad q.1.val}

/-- The inclusion of a piece. -/
noncomputable def incl (α : OmegaOne) (q : Piece α) : Tube :=
  ⟨chart α q.val, (norm_chart q.val).trans q.property⟩

theorem isEmbedding_incl (α : OmegaOne) : IsEmbedding (incl α) := by
  have h : IsEmbedding (Subtype.val ∘ incl α) :=
    (isOpenEmbedding_chart (Φ := Disc) α).isEmbedding.comp .subtypeVal
  exact .of_comp (continuous_induced_rng.2 h.continuous) continuous_val h

theorem range_incl (α : OmegaOne) : range (incl α) = height ⁻¹' Iio (ofOmegaOne α) := by
  ext x
  constructor
  · rintro ⟨q, rfl⟩
    exact q.val.1.property
  · intro hx
    obtain ⟨q, hq⟩ := mem_range_chart (α := α) (x := x.val) hx
    refine ⟨⟨q, ?_⟩, Subtype.ext hq⟩
    have h1 := x.property
    rw [← hq, norm_chart] at h1
    exact h1

theorem nonempty_piece_homeomorph {α : OmegaOne} (h : ⊥ < α) :
    Nonempty (Metric.ball (0 : ℂ) 1 ≃ₜ Piece α) := by
  obtain ⟨E, hE⟩ := exists_dom_homeomorph h
  let P : Metric.ball (0 : ℂ) 1 → Dom α := fun z ↦
    E.symm ⟨‖z.val‖, norm_nonneg _, mem_ball_zero_iff.1 z.property⟩
  have hP : Continuous P := by
    have := E.symm.continuous
    fun_prop
  have hP0 (z) (hz : z.val = 0) : rad (P z).val = 0 := by
    rw [rad_eq_zero, ← hE, E.apply_symm_apply]
    exact norm_eq_zero.2 hz
  have hP1 (z) (hz : z.val ≠ 0) : 0 < rad (P z).val := by
    refine (rad_nonneg _).lt_of_ne' fun h0 ↦ hz ?_
    rwa [rad_eq_zero, ← hE, E.apply_symm_apply, norm_eq_zero] at h0
  have hn (z) : ‖radial (rad (P z).val) z.val‖ = rad (P z).val := norm_radial (rad_nonneg _) (hP0 z)
  have hq0 (q : Piece α) (hq : q.val.2.val = 0) : (E q.val.1).val = 0 := by
    rw [hE, ← rad_eq_zero, ← q.property, hq, norm_zero]
  have hm (q : Piece α) : ‖radial (E q.val.1).val q.val.2.val‖ = (E q.val.1).val :=
    norm_radial (E _).property.1 (hq0 q)
  exact ⟨{
    toFun z := ⟨(P z, ⟨radial (rad (P z).val) z.val, by
      rw [mem_closedBall_zero_iff, hn]
      exact rad_le_one _⟩), hn z⟩
    invFun q := ⟨radial (E q.val.1).val q.val.2.val, by
      rw [mem_ball_zero_iff, hm]
      exact (E _).property.2⟩
    left_inv z := by
      refine Subtype.ext ?_
      change radial (E (P z)).val (radial (rad (P z).val) z.val) = z.val
      have h1 : (E (P z)).val = ‖z.val‖ := by rw [E.apply_symm_apply]
      by_cases hz : z.val = 0
      · simp [radial, hz]
      · rw [h1, radial_radial (hP1 z hz), radial_norm]
    right_inv q := by
      have h1 : P ⟨radial (E q.val.1).val q.val.2.val, by
          rw [mem_ball_zero_iff, hm]
          exact (E _).property.2⟩ = q.val.1 := by
        refine Eq.trans ?_ (E.symm_apply_apply q.val.1)
        exact congrArg E.symm (Subtype.ext (hm q))
      refine Subtype.ext (Prod.ext h1 (Subtype.ext ?_))
      change radial (rad (P _).val) (radial (E q.val.1).val q.val.2.val) = q.val.2.val
      rw [h1, ← q.property]
      by_cases hq : q.val.2.val = 0
      · simp [radial, hq]
      · rw [radial_radial, radial_norm]
        refine (E _).property.1.lt_of_ne' fun h2 ↦ hq ?_
        rwa [hE, ← rad_eq_zero, ← q.property, norm_eq_zero] at h2
    continuous_toFun := by
      refine .subtype_mk (hP.prodMk (.subtype_mk (continuous_radial ?_ continuous_subtypeVal
        (fun _ ↦ rad_nonneg _) hP0) _)) _
      exact continuous_rad.comp (continuous_subtypeVal.comp hP)
    continuous_invFun := by
      refine .subtype_mk (continuous_radial ?_ (by fun_prop) (fun q ↦ (E _).property.1) hq0) _
      have := E.continuous
      fun_prop }⟩

theorem nonempty_plane_homeomorph {α : OmegaOne} (h : ⊥ < α) :
    Nonempty (↥(height ⁻¹' Iio (ofOmegaOne α)) ≃ₜ ℂ) := by
  obtain ⟨e⟩ := nonempty_piece_homeomorph h
  rw [← range_incl]
  exact ⟨(Homeomorph.unitBall.trans (e.trans (isEmbedding_incl α).toHomeomorph)).symm⟩

/-- The point over the first point of the long ray. -/
noncomputable def origin : Tube := ⟨(⊥, ⟨0, by simp⟩), by simp [rad_eq_zero.2 rfl]⟩

theorem exists_height_lt (x : Tube) : ∃ α, ⊥ < α ∧ height x < ofOmegaOne α := by
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne (height x)
  refine ⟨Order.succ α, Order.bot_lt_succ α, hα.trans (strictMono_ofOmegaOne (Order.lt_succ α))⟩

theorem isOpen_piece (α : OmegaOne) : IsOpen (height ⁻¹' Iio (ofOmegaOne α)) :=
  isOpen_Iio.preimage continuous_height

instance : ConnectedSpace Tube := by
  have : PreconnectedSpace Tube := by
    refine ⟨isPreconnected_of_forall origin fun x _ ↦ ?_⟩
    obtain ⟨α, h0, hα⟩ := exists_height_lt x
    obtain ⟨e⟩ := nonempty_plane_homeomorph h0
    have : PreconnectedSpace ↥(height ⁻¹' Iio (ofOmegaOne α)) :=
      e.symm.surjective.denseRange.preconnectedSpace e.symm.continuous
    exact ⟨_, subset_univ _, bot_lt_ofOmegaOne h0, hα, isPreconnected_iff_preconnectedSpace.2 this⟩
  exact ⟨⟨origin⟩⟩

theorem exists_plane (x : Tube) : ∃ U : Set Tube, IsOpen U ∧ x ∈ U ∧
    Nonempty (↥U ≃ₜ (Fin 2 → ℝ)) := by
  obtain ⟨α, h0, hα⟩ := exists_height_lt x
  obtain ⟨e⟩ := nonempty_plane_homeomorph h0
  refine ⟨_, isOpen_piece α, hα, ⟨e.trans ?_⟩⟩
  exact Complex.equivRealProdCLM.toHomeomorph.trans Homeomorph.finTwoArrow.symm

theorem isCompact_height_le (a : LongRay) : IsCompact {x : Tube | height x ≤ a} := by
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne a
  refine isEmbedding_val.isCompact_iff.2 ?_
  convert (isCompact_box (Φ := Disc) hα 0).inter_right isClosed_tube using 1
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨⟨hy, by rw [size_eq, mul_zero]⟩, y.property⟩
  · rintro ⟨hx, h⟩
    exact ⟨⟨x, h⟩, hx.1, rfl⟩

/-- The point of the surface over `p` in the positive or negative direction. -/
noncomputable def pt (p : LongRay) (hp : edge ≤ p) (v : ℂ) (hv : ‖v‖ = 1) : Tube :=
  ⟨mk p ⟨v, by simp [hv]⟩, by
    change ‖v‖ = rad p
    rw [hv, rad_eq_one hp]⟩

theorem not_compactSpace : ¬CompactSpace Tube := fun _ ↦ by
  obtain ⟨a, ha⟩ := (isCompact_range continuous_height).bddAbove
  obtain ⟨p, hp⟩ := exists_gt (max a edge)
  have h := ha (mem_range_self (pt p ((le_max_right _ _).trans hp.le) 1 (by simp)))
  exact (((le_max_left _ _).trans_lt hp).trans_le h).false

end TopologyByExample.OpenProblems.Resolved.TwistedTube
