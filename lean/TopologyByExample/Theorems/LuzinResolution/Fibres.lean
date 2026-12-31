/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Lifts
public import TopologyByExample.Theorems.SparseTwin017

/-!
# Connected preimages of axis intervals

The projection is closed and every fibre is the continuous image
of an interval. We use this to lift connected subsets of the axis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- The free coordinate identifies every exceptional fibre with an
interval. -/
theorem interval_fibre (x : E) (hx : |(x : ℝ)| ≤ 1) :
    Nonempty (↥{p : Space E | Over p x} ≃ₜ Icc (-1 : ℝ) 1) := by
  let K := {p : Space E | Over p x}
  have hc : IsClosed K := (isClosed_eq continuous_t continuous_const).inter
    (isClosed_eq continuous_v continuous_const)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc.isCompact
  let f (p : K) : Icc (-1 : ℝ) 1 := ⟨z x p.val, abs_le.mp (abs_z _ _)⟩
  have hf : Continuous f := ((continuous_z x).comp continuous_subtypeVal).subtype_mk _
  have hi : Injective f := by
    intro p q he
    have hp : Over p.val x := p.property
    have hb := hp.base_eq (show Over q.val x from q.property)
    refine Subtype.ext (point_eq hb fun y ↦ ?_)
    by_cases hy : Over p.val y
    · rw [hy.unique hp]
      exact congrArg Subtype.val he
    exact determined hb hy
  have hs : Surjective f := by
    intro c
    obtain ⟨p, hp⟩ := exists_over x hx
    obtain ⟨q, hq, hz⟩ := hp.exists_value c.val (abs_le.mpr c.property)
    exact ⟨⟨q, hq⟩, Subtype.ext hz⟩
  exact ⟨hf.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hi, hs⟩)⟩

/-- The projection has connected fibres. -/
theorem connected_fibres (E : Set ℝ) : HasConnectedFibers (base (E := E)) := by
  intro b
  by_cases h : ∃ p : Space E, base p = b ∧ ∃ x, Over p x
  · obtain ⟨p, rfl, x, hx⟩ := h
    have he : base ⁻¹' {base p} = {q : Space E | Over q x} := by
      ext q
      refine ⟨fun h' ↦ ?_, fun hq ↦ Over.base_eq hq hx⟩
      change base q = base p at h'
      exact ⟨(congrArg Prod.fst h').trans hx.1,
        (congrArg (fun b ↦ b.2.2) h').trans hx.2⟩
    obtain ⟨e⟩ := interval_fibre x (hx.1 ▸ abs_t p)
    have : PreconnectedSpace (Icc (-1 : ℝ) 1) :=
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
    rw [he, isPreconnected_iff_preconnectedSpace]
    constructor
    simpa only [e.symm.surjective.range_eq] using isPreconnected_range e.symm.continuous
  suffices hs : (base (E := E) ⁻¹' {b}).Subsingleton from hs.isPreconnected
  intro p hp q hq
  have he := (show base p = b from hp).trans (show base q = b from hq).symm
  exact point_eq he fun x ↦ determined he fun hx ↦ h ⟨p, hp, x, hx⟩

/-- The part of the resolution over a set on the axis. -/
def axis (E J : Set ℝ) : Set (Space E) :=
  base ⁻¹' ((fun x : ℝ ↦ (x, (0 : ℝ), (0 : ℝ))) '' J)

/-- Axis membership needs just the position and zero height. -/
theorem mem_axis {J : Set ℝ} {p : Space E} :
    p ∈ axis E J ↔ t p ∈ J ∧ v p = 0 := by
  constructor
  · rintro ⟨x, hx, he⟩
    exact ⟨(show x = t p from congrArg Prod.fst he) ▸ hx,
      (show (0 : ℝ) = v p from congrArg (fun b ↦ b.2.2) he).symm⟩
  rintro ⟨h, hv⟩
  have hu : u p = 0 := abs_eq_zero.mp (le_antisymm ((abs_u p).trans_eq hv) (abs_nonneg _))
  exact ⟨t p, h, Prod.ext rfl (Prod.ext hu.symm hv.symm)⟩

/-- The inverse image of any interval on the axis is connected. -/
theorem connected_axis (E : Set ℝ) {J : Set ℝ} (hj : IsPreconnected J)
    (hb : J ⊆ Icc (-1 : ℝ) 1) : IsPreconnected (axis E J) := by
  have hc : Continuous fun x : ℝ ↦ (x, (0 : ℝ), (0 : ℝ)) :=
    continuous_id.prodMk continuous_const
  refine isPreconnected_preimage_of_connectedFibers continuous_base.isClosedMap
    (connected_fibres E) (hj.image _ hc.continuousOn) ?_
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨up E (x, 0, 0) ⟨abs_le.mpr (hb hx), by simp⟩, rfl⟩

end TopologyByExample.LuzinResolution
