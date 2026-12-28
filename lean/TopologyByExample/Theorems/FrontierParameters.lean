/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Basic
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Separation.Hausdorff

/-!
# A Gδ condition for fibres lying on frontiers

Let a compact relation select points in a family of subsets of a
metric space. If membership of any fixed point in the varying sets
is closed in the parameter, then all selected points lie on the
frontier for a Gδ set of parameters. No continuous selection is
needed, and the number of points selected may vary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Metric Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [PseudoMetricSpace Y]
    {S : Set (X × Y)} {K : X → Set Y}

/-- Parameters with a selected point at the centre of a ball in the
fibre, of a prescribed radius, form a closed set. -/
theorem isClosed_setOf_exists_ball_subset_fibre (hs : IsCompact S)
    (hk : ∀ y, IsClosed {x | y ∈ K x}) (r : ℝ) :
    IsClosed {x | ∃ y, (x, y) ∈ S ∧ ball y r ⊆ K x} := by
  let T (z : Y) : Set (X × Y) :=
    {p | r ≤ dist z p.2} ∪ Prod.fst ⁻¹' {x | z ∈ K x}
  have ht (z : Y) : IsClosed (T z) :=
    (isClosed_le continuous_const (continuous_const.dist continuous_snd)).union
      ((hk z).preimage continuous_fst)
  have he : {x | ∃ y, (x, y) ∈ S ∧ ball y r ⊆ K x} =
      Prod.fst '' (S ∩ ⋂ z, T z) := by
    ext x
    constructor
    · rintro ⟨y, hy, hb⟩
      exact ⟨(x, y), ⟨hy, mem_iInter.mpr fun z ↦ or_iff_not_imp_left.mpr
        fun h ↦ hb (mem_ball.mpr (lt_of_not_ge h))⟩, rfl⟩
    · rintro ⟨⟨x, y⟩, ⟨hy, hb⟩, rfl⟩
      exact ⟨y, hy, fun z hz ↦ (mem_iInter.mp hb z).resolve_left (mem_ball.mp hz).not_ge⟩
  rw [he]
  exact ((hs.inter_right (isClosed_iInter ht)).image continuous_fst).isClosed

/-- Avoiding the interior of every fibre at all the points of a compact
relation is a Gδ condition on the parameter. -/
theorem isGδ_setOf_forall_notMem_interior (hs : IsCompact S)
    (hk : ∀ y, IsClosed {x | y ∈ K x}) :
    IsGδ {x | ∀ y, (x, y) ∈ S → y ∉ interior (K x)} := by
  have he : {x | ∀ y, (x, y) ∈ S → y ∉ interior (K x)} =
      ⋂ n : ℕ, {x | ∃ y, (x, y) ∈ S ∧ ball y (1 / (n + 1 : ℝ)) ⊆ K x}ᶜ := by
    ext x
    refine ⟨fun h ↦ mem_iInter.mpr fun n h' ↦ ?_, fun h y hy hi ↦ ?_⟩
    · obtain ⟨y, hy, hb⟩ := h'
      exact h y hy (mem_interior_iff_mem_nhds.mpr (mem_of_superset
        (ball_mem_nhds _ (by positivity)) hb))
    · obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hi)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      exact mem_iInter.mp h n ⟨y, hy, (ball_subset_ball hn.le).trans hb⟩
  rw [he]
  exact IsGδ.iInter_of_isOpen fun _ ↦
    (isClosed_setOf_exists_ball_subset_fibre hs hk _).isOpen_compl

/-- For a compact family of marked points in varying sets, it is a Gδ
condition that every marked point lies on the frontier of its set. -/
theorem isGδ_setOf_forall_mem_frontier (hs : IsCompact S)
    (hk : ∀ y, IsClosed {x | y ∈ K x}) (hsub : ∀ x y, (x, y) ∈ S → y ∈ K x) :
    IsGδ {x | ∀ y, (x, y) ∈ S → y ∈ frontier (K x)} := by
  have he : {x | ∀ y, (x, y) ∈ S → y ∈ frontier (K x)} =
      {x | ∀ y, (x, y) ∈ S → y ∉ interior (K x)} :=
    Set.ext fun x ↦ ⟨fun h y hy ↦ (h y hy).2,
      fun h y hy ↦ ⟨subset_closure (hsub _ _ hy), h y hy⟩⟩
  rw [he]
  exact isGδ_setOf_forall_notMem_interior hs hk

end TopologyByExample
