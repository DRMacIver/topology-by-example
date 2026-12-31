/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Field.Lemmas
public import Mathlib.Topology.Order.AtTopBotIxx
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Bornology.BoundedOperation
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Order.Compact

/-!
# Turning a closed planar ray into a compact arc

Translate an omitted point to zero and invert. The escaping end
of the ray tends to zero, so adjoining zero gives a compact arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open Bornology

private abbrev J := Ioc (0 : ℝ) 1

private def arc (r : J → ℂ) (y : ℂ) (t : ℝ) : ℂ :=
  if h : t ∈ J then (r ⟨t, h⟩ - y)⁻¹ else 0

private theorem arc_zero (r : J → ℂ) (y : ℂ) : arc r y 0 = 0 :=
  dite_eq_right (by simp [J])

private theorem arc_pos (r : J → ℂ) (y : ℂ) (t : J) :
    arc r y t.val = (r t - y)⁻¹ :=
  dite_eq_left t.property

private theorem arc_continuous {r : J → ℂ} (hr : IsClosedEmbedding r)
    {y : ℂ} (hy : y ∉ range r) : ContinuousOn (arc r y) unitInterval := by
  have hi : ContinuousOn (arc r y) J := by
    rw [continuousOn_iff_continuous_domRestrict]
    have he : J.domRestrict (arc r y) = fun t ↦ (r t - y)⁻¹ := funext (arc_pos r y)
    rw [he]
    exact (hr.continuous.sub continuous_const).inv₀
      (fun t he ↦ hy ⟨t, sub_eq_zero.mp he⟩)
  intro t ht
  rcases ht.1.eq_or_lt with ht' | ht'
  · subst t
    change ContinuousWithinAt _ (Icc (0 : ℝ) 1) 0
    rw [← insert_left_Ioc zero_le_one]
    apply ContinuousWithinAt.insert
    rw [ContinuousWithinAt, arc_zero, nhdsWithin_Ioc_eq_nhdsGT zero_lt_one,
      ← tendsto_comp_coe_Ioo_atBot zero_lt_one]
    let i (t : Ioo (0 : ℝ) 1) : J := ⟨t.val, t.property.1, t.property.2.le⟩
    have ht : Tendsto i atBot atBot := by
      refine tendsto_atBot.2 fun v ↦ ?_
      obtain ⟨s, hs, hsv⟩ := exists_between v.property.1
      let z : Ioo (0 : ℝ) 1 := ⟨s, hs, hsv.trans_le v.property.2⟩
      exact (eventually_le_atBot z).mono fun t h ↦ (show t.val ≤ s from h).trans hsv.le
    have he : Tendsto (r ∘ i) atBot (cobounded ℂ) := by
      rw [Metric.cobounded_eq_cocompact]
      exact hr.tendsto_cocompact.comp (ht.mono_right atBot_le_cocompact)
    exact (tendsto_inv₀_cobounded.comp ((tendsto_sub_const_cobounded y).comp he)).congr
      (fun t ↦ (arc_pos r y (i t)).symm)
  refine (hi t ⟨ht', ht.2⟩).mono_of_mem_nhdsWithin ?_
  exact mem_of_superset (inter_mem_nhdsWithin unitInterval (lt_mem_nhds ht'))
    fun _ h ↦ ⟨h.2, h.1.2⟩

/-- Inverting about an omitted point carries a closed embedded ray to
an arc with one endpoint removed. -/
theorem compactified_arc {r : Ioc (0 : ℝ) 1 → ℂ} (hr : IsClosedEmbedding r)
    {y : ℂ} (hy : y ∉ range r) :
    IsCompact (insert 0 (range fun t ↦ (r t - y)⁻¹)) ∧
    ContractibleSpace (insert 0 (range fun t ↦ (r t - y)⁻¹) : Set ℂ) := by
  let f (t : unitInterval) := arc r y t.val
  have hc : Continuous f := continuousOn_iff_continuous_domRestrict.mp (arc_continuous hr hy)
  have h0 (t : J) : (r t - y)⁻¹ ≠ 0 :=
    inv_ne_zero (sub_ne_zero.mpr fun e ↦ hy ⟨t,e⟩)
  have hi : Injective f := by
    rintro ⟨t,ht⟩ ⟨s,hs⟩ h
    change arc r y t = arc r y s at h
    apply Subtype.ext
    change t = s
    rcases ht.1.eq_or_lt with rfl | ht'
    · rw [arc_zero] at h
      exact hs.1.eq_or_lt.resolve_right fun h' ↦ h0 ⟨s,h',hs.2⟩
        ((arc_pos r y ⟨s,h',hs.2⟩).symm.trans h.symm)
    let u : J := ⟨t,ht',ht.2⟩
    rw [show arc r y t = _ from arc_pos r y u] at h
    rcases hs.1.eq_or_lt with rfl | hs'
    · exact (h0 u (h.trans (arc_zero _ _))).elim
    let v : J := ⟨s,hs',hs.2⟩
    exact congrArg Subtype.val (hr.injective
      (sub_left_inj.mp (inv_inj.mp (h.trans (arc_pos r y v)))))
  have he : range f = insert 0 (range fun t ↦ (r t - y)⁻¹) := by
    ext z
    constructor
    · rintro ⟨⟨t,ht⟩, rfl⟩
      rcases ht.1.eq_or_lt with rfl | ht'
      · exact Or.inl (arc_zero _ _)
      exact Or.inr ⟨⟨t,ht',ht.2⟩, (arc_pos r y ⟨t,ht',ht.2⟩).symm⟩
    rintro (rfl | ⟨t,rfl⟩)
    · exact ⟨0, arc_zero _ _⟩
    exact ⟨⟨t.val,t.property.1.le,t.property.2⟩, arc_pos r y t⟩
  rw [← he]
  exact ⟨isCompact_range hc, (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph
    |>.contractibleSpace_iff.mp ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)⟩

end TopologyByExample.ChartWGroup
