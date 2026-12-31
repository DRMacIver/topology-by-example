/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedArc.Chart
public import TopologyByExample.Theorems.OrderedArc.Motion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The active part of a moving chart along an arc

Count only those points near which the chart is changing
at the given time. A compact set of stationary points at
one time remains stationary for a common open interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.OrderedArc

open scoped unitInterval
open Panel TorusTrick

variable {X : Type} {F : I → E → X}

/-- Points where the chart does not depend on time within a
neighbourhood in the product of time and position. -/
def rest (F : I → E → X) : Set (I × E) :=
  ⋃ a : I, interior {p : I × E | F p.1 p.2 = F a p.2}

theorem rest_open (F : I → E → X) : IsOpen (rest F) := isOpen_iUnion fun _ ↦ isOpen_interior

theorem mem_rest_iff {t : I} {x : E} :
    (t, x) ∈ rest F ↔ (t, x) ∈ interior {p : I × E | F p.1 p.2 = F t p.2} := by
  refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.mpr ⟨t, h⟩⟩
  obtain ⟨a, ha⟩ := mem_iUnion.mp h
  obtain ⟨U, hu, V, hv, he⟩ := mem_nhds_prod_iff.mp (mem_interior_iff_mem_nhds.mp ha)
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_of_superset (prod_mem_nhds hu hv)
  rintro ⟨u, y⟩ hy
  have ht : F t y = F a y :=
    he (show (t, y) ∈ U ×ˢ V from ⟨mem_of_mem_nhds hu, hy.2⟩)
  exact (show F u y = F a y from he hy).trans ht.symm

/-- The closed time-position trace of active axis parameters. -/
def tracks (F : I → E → X) : Set (I × X) :=
  (fun p : I × ℝ ↦ (p.1, F p.1 (axis p.2))) ''
    ((univ ×ˢ Icc (0 : ℝ) 1) \ (fun p : I × ℝ ↦ (p.1, axis p.2)) ⁻¹' rest F)

theorem mem_tracks {t : I} {x : X} :
    (t, x) ∈ tracks F ↔ ∃ s ∈ Icc (0 : ℝ) 1, (t, axis s) ∉ rest F ∧ F t (axis s) = x := by
  constructor
  · rintro ⟨⟨u, s⟩, ⟨⟨_, hs⟩, hh⟩, he⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    exact ⟨s, hs, hh, rfl⟩
  rintro ⟨s, hs, hh, rfl⟩
  exact ⟨(t, s), ⟨⟨trivial, hs⟩, hh⟩, rfl⟩

theorem compact_tracks [TopologicalSpace X] (hc : Continuous fun p : I × E ↦ F p.1 p.2) :
    IsCompact (tracks F) := by
  have h : Continuous fun p : I × ℝ ↦ (p.1, axis p.2) :=
    continuous_fst.prodMk (continuous_axis.comp continuous_snd)
  exact ((isCompact_univ.prod isCompact_Icc).diff ((rest_open F).preimage h)).image
    (continuous_fst.prodMk (hc.comp h))

/-- A common time neighbourhood and a common open set in the chart
for a compact family of stationary points. -/
theorem stationary_tube {K : Set E} {t : I} (hk : IsCompact K)
    (h : ∀ x ∈ K, (t, x) ∈ rest F) :
    ∃ U : Set I, ∃ W : Set E, IsOpen U ∧ t ∈ U ∧ IsOpen W ∧ K ⊆ W ∧
      ∀ u ∈ U, ∀ x ∈ W, F u x = F t x := by
  have ha : {t} ×ˢ K ⊆ interior {p : I × E | F p.1 p.2 = F t p.2} := by
    rintro ⟨u, x⟩ ⟨hu, hx⟩
    change u = t at hu
    subst u
    exact mem_rest_iff.mp (h x hx)
  obtain ⟨U, W, hu, hw, hU, hW, he⟩ :=
    generalized_tube_lemma isCompact_singleton hk isOpen_interior ha
  exact ⟨U, W, hu, hU rfl, hw, hW, fun u hu' x hx ↦
    interior_subset (he (show (u, x) ∈ U ×ˢ W from ⟨hu', hx⟩))⟩

assert_standard_axioms stationary_tube

end TopologyByExample.FixedPointIndex.OrderedArc
