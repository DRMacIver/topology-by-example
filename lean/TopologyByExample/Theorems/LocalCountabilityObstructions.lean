/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Theorems.LocalProperties

/-!
# Obstructions to local countability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

/-- The Baire property forces an isolated point in any nonempty countable open set. -/
theorem isolated_of_baire_locallyCountable {X : Type*} [TopologicalSpace X] [T1Space X]
    [BaireSpace X] [h : LocallyCountableSpace X] [Nonempty X] : HasIsolatedPoint X := by
  by_contra hn
  have hp : PerfectSpace X := by_contra fun h ↦ hn (hasIsolatedPoint_iff_not_perfectSpace.mpr h)
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨s, hs, hc⟩ := h.out x
  have := hc.to_subtype
  have hd : Dense (⋂ y : s, ({y.val} : Set X)ᶜ) :=
    dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton) fun y ↦ dense_compl_singleton y.val
  obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty (interior s) isOpen_interior
    ⟨x, mem_interior_iff_mem_nhds.mpr hs⟩
  exact (mem_iInter.mp hy' ⟨y, interior_subset hy⟩) rfl

namespace PostOfficeMetric

/-- Each neighbourhood of the origin contains a nondegenerate real interval. -/
theorem not_locallyCountable : ¬LocallyCountableSpace PostOfficeMetric := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (toPO 0)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp hs
  apply hr.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply (hc.image (fun x ↦ (toPO.symm x).re)).mono
  intro t ht
  refine ⟨toPO t, hb ?_, by simp⟩
  rw [Metric.mem_ball, dist_zero, Complex.norm_real, Real.norm_eq_abs, abs_of_pos ht.1]
  exact ht.2

end PostOfficeMetric

namespace MysiorPlane

/-- A vertical interval witnesses failure of local countability. -/
theorem not_locallyCountable : ¬LocallyCountableSpace MysiorPlane := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (axis 0)
  obtain ⟨r, hr, hb⟩ := (hasBasis_axis 0).mem_iff.mp hs
  apply hr.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply (hc.image vertical).mono
  intro t ht
  exact ⟨(0,t), hb (.inl ⟨rfl, (abs_of_pos ht.1).trans_lt ht.2⟩), rfl⟩

end MysiorPlane

end TopologyByExample
