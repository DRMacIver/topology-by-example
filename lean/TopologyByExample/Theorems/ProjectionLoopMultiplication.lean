/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionLoopEnds
public import TopologyByExample.Theorems.LeafBundle021

/-!
# No multiplication on the compactified long line

A unit on the line would give an H-space structure on the line. A unit
at infinity would make the product of a far-right tail and a far-left
tail avoid a fixed ordinary point. The unit laws force the image of that
connected rectangle to meet both sides of the point, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter
open scoped OnePoint unitInterval

namespace TopologyByExample.IndependentProjection.LoopEnds

local instance : PathConnectedSpace LongLine := PathPreconnectedSpace.pathConnectedSpace

local instance : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
  ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))

private theorem lift_map {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y]
    {f : Y → Space} (hf : Continuous f) (a : Y)
    (ha : f a ∈ range (OnePoint.some : LongLine → Space)) :
    ∃ g : C(Y, LongLine), ∀ y, (g y : Space) = f y := by
  choose g hg using fun y ↦ stays ((PathConnectedSpace.joined a y).map hf) ha
  have hc : Continuous g :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.continuous_iff.mpr
      (show Continuous (OnePoint.some ∘ g) by
        rw [show OnePoint.some ∘ g = f from funext hg]; exact hf)
  exact ⟨⟨g, hc⟩, hg⟩

private theorem lift_unit {f : C(Space, Space)}
    (H : f.Homotopy (ContinuousMap.id Space)) :
    ∃ g : C(LongLine, LongLine), (∀ x, (g x : Space) = f x) ∧
      g.Homotopic (ContinuousMap.id LongLine) := by
  have hf : Continuous fun p : I × LongLine ↦ H (p.1, p.2) :=
    H.continuous.comp (continuous_fst.prodMk (OnePoint.continuous_coe.comp continuous_snd))
  obtain ⟨G, hG⟩ := lift_map hf (1, default) ⟨_, (H.apply_one _).symm⟩
  refine ⟨⟨fun x ↦ G (0, x), G.continuous.comp (continuous_const.prodMk continuous_id)⟩,
    fun x ↦ (hG (0, x)).trans (H.apply_zero _), ⟨⟨G, fun x ↦ rfl, fun x ↦ ?_⟩⟩⟩
  exact OnePoint.coe_injective ((hG (1, x)).trans (H.apply_one _))

private theorem lift_relative {f : C(Space, Space)} {g : C(LongLine, LongLine)}
    {p : Space} {e : LongLine} (he : (e : Space) = p)
    (H : f.HomotopyRel (ContinuousMap.id Space) {p})
    (hg : ∀ x, (g x : Space) = f x) :
    Nonempty (g.HomotopyRel (ContinuousMap.id LongLine) {e}) := by
  have hf : Continuous fun z : I × LongLine ↦ H (z.1, z.2) :=
    H.continuous.comp (continuous_fst.prodMk (OnePoint.continuous_coe.comp continuous_snd))
  obtain ⟨G, hG⟩ := lift_map hf (1, e) ⟨_, (H.apply_one _).symm⟩
  refine ⟨{ toContinuousMap := G
            map_zero_left := fun x ↦ OnePoint.coe_injective
              ((hG (0, x)).trans ((H.apply_zero _).trans (hg x).symm))
            map_one_left := fun x ↦ OnePoint.coe_injective ((hG (1, x)).trans (H.apply_one _))
            prop' := fun t x hx ↦ ?_ }⟩
  exact OnePoint.coe_injective ((hG (t, x)).trans
    ((H.prop' t x ((show x = e from hx) ▸ he)).trans (hg x).symm))

private theorem lift_product (H : HSpace Space) :
    ∃ m : C(LongLine × LongLine, LongLine), ∀ x y, (m (x, y) : Space) = H.hmul (x, y) := by
  let a : LongLine := default
  obtain ⟨l, hl, -⟩ := lift_unit H.eHmul.toHomotopy
  have hc : Continuous (fun z : Space ↦ H.hmul (z, a)) :=
    H.hmul.continuous.comp (continuous_id.prodMk continuous_const)
  have ha : H.hmul (H.e, a) ∈ range (OnePoint.some : LongLine → Space) := ⟨_, hl a⟩
  obtain ⟨_, hy, y, rfl⟩ := OnePoint.denseRange_coe.inter_open_nonempty _
    (OnePoint.isOpen_range_coe.preimage hc) ⟨H.e, ha⟩
  have hf : Continuous (fun z : LongLine × LongLine ↦ H.hmul (z.1, z.2)) :=
    H.hmul.continuous.comp (OnePoint.continuous_coe.prodMap OnePoint.continuous_coe)
  obtain ⟨m, hm⟩ := lift_map hf (y, a) hy
  exact ⟨m, fun x y ↦ hm (x, y)⟩

private theorem unit_infty (H : HSpace Space) (m : C(LongLine × LongLine, LongLine))
    (hm : ∀ x y, (m (x, y) : Space) = H.hmul (x, y)) : H.e = ∞ := by
  by_contra h
  obtain ⟨e, he⟩ : H.e ∈ range (OnePoint.some : LongLine → Space) := by
    cases he : H.e using OnePoint.rec with
    | infty => exact (h he).elim
    | coe x => exact ⟨x, rfl⟩
  let l := m.comp ((ContinuousMap.const LongLine e).prodMk (ContinuousMap.id LongLine))
  let r := m.comp ((ContinuousMap.id LongLine).prodMk (ContinuousMap.const LongLine e))
  obtain ⟨L⟩ := lift_relative (g := l) he H.eHmul fun x ↦ by
    change (m (e, x) : Space) = H.hmul (H.e, x)
    rw [hm, he]
  obtain ⟨R⟩ := lift_relative (g := r) he H.hmulE fun x ↦ by
    change (m (x, e) : Space) = H.hmul (x, H.e)
    rw [hm, he]
  exact LongLineMultiplication.not_hspace ⟨⟨{
    hmul := m
    e := e
    hmul_e_e := OnePoint.coe_injective (by rw [hm, he, H.hmul_e_e])
    eHmul := L
    hmulE := R }⟩⟩

/-- Neither path component contains a possible homotopy unit. -/
theorem not_hspace : ¬ AdmitsHSpaceStructure Space := by
  rintro ⟨⟨H⟩⟩
  obtain ⟨m, hm⟩ := lift_product H
  have he := unit_infty H m hm
  obtain ⟨l, hl, hl'⟩ := lift_unit H.eHmul.toHomotopy
  obtain ⟨r, hr, hr'⟩ := lift_unit H.hmulE.toHomotopy
  change ∀ y : LongLine, (l y : Space) = H.hmul (H.e, y) at hl
  change ∀ x : LongLine, (r x : Space) = H.hmul (x, H.e) at hr
  rw [he] at hl hr
  let z : LongLine := default
  have h0 : H.hmul (∞, ∞) ≠ (z : Space) := by
    rw [← he, H.hmul_e_e, he]
    exact (OnePoint.coe_ne_infty _).symm
  have ht : Tendsto (OnePoint.some : LongLine → Space) atTop (𝓝 ∞) := tendsto_end
  have hb : Tendsto (OnePoint.some : LongLine → Space) atBot (𝓝 ∞) :=
    tendsto_end (Y := LongLineᵒᵈ)
  have hpair := ht.prodMap hb
  rw [← nhds_prod_eq] at hpair
  have hp := (H.hmul.continuous.tendsto _).comp hpair
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_prod_iff.mp
    (hp (isOpen_compl_singleton.mem_nhds h0))
  obtain ⟨a, ha⟩ := mem_atTop_sets.mp hu
  obtain ⟨b, hB⟩ := mem_atBot_sets.mp hv
  obtain ⟨d, hd⟩ := exists_lt z
  obtain ⟨c, hc⟩ := exists_gt z
  obtain ⟨x, hx, hxr⟩ := LongLineMultiplication.unbounded
    (fun _ hc ↦ (LongLine.bddAbove_bddBelow_of_countable hc).1) hr' a c
  obtain ⟨y, hy, hyl⟩ : ∃ y : LongLine, y ≤ b ∧ l y ≤ d :=
    LongLineMultiplication.unbounded (A := LongLineᵒᵈ)
      (fun _ hc ↦ (LongLine.bddAbove_bddBelow_of_countable hc).2) (f := l) hl' b d
  have hright : Tendsto (fun u : LongLine ↦ m (x, u)) atBot (𝓝 (r x)) := by
    apply OnePoint.isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr
    rw [hr]
    exact ((H.hmul.continuous.tendsto _).comp
      (tendsto_const_nhds.prodMk_nhds hb)).congr (fun u ↦ (hm x u).symm)
  have hleft : Tendsto (fun u : LongLine ↦ m (u, y)) atTop (𝓝 (l y)) := by
    apply OnePoint.isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr
    rw [hl]
    exact ((H.hmul.continuous.tendsto _).comp
      (ht.prodMk_nhds tendsto_const_nhds)).congr (fun u ↦ (hm u y).symm)
  have hs : IsPreconnected (Ici a ×ˢ Iic b) := isPreconnected_Ici.prod isPreconnected_Iic
  obtain ⟨u, hu, hu'⟩ := ((eventually_le_atBot b).and
    (hright.eventually (lt_mem_nhds (hc.trans_le hxr)))).exists
  obtain ⟨v, hv, hv'⟩ := ((eventually_ge_atTop a).and
    (hleft.eventually (gt_mem_nhds (lt_of_le_of_lt hyl hd)))).exists
  obtain ⟨u, hu, heq⟩ := hs.intermediate_value (show (v, y) ∈ Ici a ×ˢ Iic b from ⟨hv, hy⟩)
    (show (x, u) ∈ Ici a ×ˢ Iic b from ⟨hx, hu⟩) m.continuous.continuousOn
    (show z ∈ Icc (m (v, y)) (m (x, u)) from ⟨(show m (v, y) < z from hv').le,
      (show z < m (x, u) from hu').le⟩)
  apply hsub (show u ∈ U ×ˢ V from ⟨ha _ hu.1, hB _ hu.2⟩)
  exact (hm _ _).symm.trans (congrArg OnePoint.some heq)

end TopologyByExample.IndependentProjection.LoopEnds
