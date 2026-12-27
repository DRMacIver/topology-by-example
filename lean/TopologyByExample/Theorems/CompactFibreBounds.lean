/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Topology.Compactness.Compact

/-!
# Uniform conditions near compact fibres

Upgrade a condition valid in a neighbourhood of every point in
one compact fibre to one valid throughout all nearby fibres. A
second version gives a common metric radius for a condition along
the diagonal of the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Metric Set TopologicalSpace Topology

namespace TopologyByExample

variable {P X : Type*} [TopologicalSpace P] [MetricSpace X] {a : P}
  {K : P → NonemptyCompacts X}

/-- A property holding around every point of a compact fibre holds
throughout nearby fibres of a continuous family. -/
theorem eventually_forall_mem_compact_fibre (hk : ContinuousAt K a) {Q : P → X → Prop}
    (h : ∀ x ∈ K a, ∀ᶠ z : P × X in 𝓝 (a, x), Q z.1 z.2) :
    ∀ᶠ b in 𝓝 a, ∀ x ∈ K b, Q b x := by
  let S := {z : P × X | Q z.1 z.2}
  have hs : {a} ×ˢ (K a : Set X) ⊆ interior S := by
    rintro ⟨b, y⟩ ⟨hb, hy⟩
    obtain rfl : b = a := hb
    exact mem_interior_iff_mem_nhds.mpr (h y hy)
  obtain ⟨U, V, hu, hv, ha, hs', hh⟩ :=
    generalized_tube_lemma isCompact_singleton (K a).isCompact isOpen_interior hs
  have ho := NonemptyCompacts.isOpen_subsets_of_isOpen hv
  filter_upwards [hu.mem_nhds (ha rfl), hk.preimage_mem_nhds (ho.mem_nhds hs')]
    with b hb hb' x hx
  exact interior_subset (hh (show (b, x) ∈ U ×ˢ V from ⟨hb, hb' hx⟩))

/-- A condition valid near the diagonal of one compact fibre holds
at a uniform positive scale along the nearby fibres. -/
theorem exists_radius_eventually_forall_mem_compact_fibre (hk : ContinuousAt K a)
    {Q : P → X → X → Prop}
    (h : ∀ x ∈ K a, ∀ᶠ z : P × X × X in 𝓝 (a, x, x), Q z.1 z.2.1 z.2.2) :
    ∃ r > 0, ∀ᶠ b in 𝓝 a, ∀ x ∈ K b, ∀ y, dist y x ≤ r → Q b x y := by
  have he : ∀ᶠ t : P × ℝ in 𝓝 (a, 0), ∀ x ∈ K t.1, ∀ y, dist y x ≤ t.2 → Q t.1 x y := by
    refine eventually_forall_mem_compact_fibre (K := fun t : P × ℝ ↦ K t.1)
      (hk.comp continuous_fst.continuousAt) ?_
    intro x hx
    obtain ⟨U, hu, V, hv, hh⟩ := mem_nhds_prod_iff.mp (h x hx)
    obtain ⟨S, hs, T, ht, ht'⟩ := mem_nhds_prod_iff.mp hv
    obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp ht
    have hl : Continuous (fun p : (P × ℝ) × X ↦ p.1.2 + dist p.2 x) :=
      continuous_fst.snd.add (continuous_snd.dist continuous_const)
    filter_upwards [(continuous_fst.fst.tendsto ((a, (0 : ℝ)), x)) hu,
      (continuous_snd.tendsto ((a, (0 : ℝ)), x)) hs,
      (hl.tendsto ((a, 0), x)) (gt_mem_nhds (by simpa using hε :
        (0 : ℝ) + dist x x < ε))] with p hp hp' hε' y hy
    have hlt : dist y x < ε :=
      (dist_triangle y p.2 x).trans_lt ((add_le_add_left hy _).trans_lt hε')
    exact hh (show (p.1.1, p.2, y) ∈ U ×ˢ V from ⟨hp, ht' ⟨hp', hb (mem_ball.mpr hlt)⟩⟩)
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp he
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp hv
  obtain ⟨s, hs, hsr⟩ := exists_between hr
  have hv' : s ∈ V := hb (by simpa [mem_ball, Real.dist_eq, abs_of_pos hs] using hsr)
  exact ⟨s, hs, mem_of_superset hu fun b hb' ↦ hsub (show (b, s) ∈ U ×ˢ V from ⟨hb', hv'⟩)⟩

/-- Hausdorff distance controls the distance from a given point to
the other compact set. -/
theorem exists_mem_dist_lt_of_dist_nonemptyCompacts_lt {A B : NonemptyCompacts X}
    {x : X} {r : ℝ} (hx : x ∈ A) (h : dist A B < r) : ∃ y ∈ B, dist y x < r := by
  rw [TopologicalSpace.NonemptyCompacts.dist_eq] at h
  obtain ⟨y, hy, hxy⟩ := exists_dist_lt_of_hausdorffDist_lt hx h
    (hausdorffEDist_ne_top_of_nonempty_of_bounded A.nonempty B.nonempty
      A.isCompact.isBounded B.isCompact.isBounded)
  exact ⟨y, hy, (dist_comm y x).trans_lt hxy⟩

end TopologyByExample
