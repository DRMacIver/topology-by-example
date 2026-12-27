/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Interpolation
public import TopologyByExample.Theorems.PathAmenability.Paths
public import TopologyByExample.Theorems.PathAmenability.Transport
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Amenability of continuous paths in special orthogonal groups

Use the identity component of the full orthogonal group, in arbitrary finite dimension.
This is a case of Corollary 6 of Pestov, *An amenability-like property of finite energy
path and loop groups*. The proof here works directly with finite walks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.PathAmenability

open unitInterval

variable {K : Type} [Group K]

section Metric

variable [MetricSpace K] [IsTopologicalGroup K]

/-- Every arc starting in the identity component stays in it. -/
theorem SmallArcs.component (ha : SmallArcs K) :
    SmallArcs (Subgroup.connectedComponentOfOne K) := by
  intro d hd
  obtain ⟨r, hr, hp⟩ := ha _ hd
  refine ⟨r, hr, fun x y hxy ↦ ?_⟩
  obtain ⟨p, L, hl, h0, h1, h⟩ := hp x y hxy
  have hc : Set.range p ⊆ connectedComponent (1 : K) := by
    rw [connectedComponent_eq (show x.val ∈ connectedComponent 1 from x.property)]
    exact (isPreconnected_range hl.continuous).subset_connectedComponent ⟨0, h0⟩
  exact ⟨fun t ↦ ⟨p t, hc ⟨t, rfl⟩⟩, L, hl.subtype_mk _, Subtype.ext h0, Subtype.ext h1, h⟩

/-- In a compact group with a bi-invariant metric and small arcs, continuous paths
in the identity component admit an invariant mean. -/
theorem SmallArcs.amenable_component [CompactSpace K] (ha : SmallArcs K)
    (hl : ∀ a b c : K, dist (a * b) (a * c) = dist b c)
    (hr : ∀ a b c : K, dist (a * c) (b * c) = dist a b) :
    ∃ M : Average C(I, (Subgroup.connectedComponentOfOne K)), M.Invariant := by
  let H := Subgroup.connectedComponentOfOne K
  have : CompactSpace H := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  have : IsIsometricSMul H H :=
    ⟨fun a ↦ Isometry.of_dist_eq fun b c ↦ hl a.val b.val c.val⟩
  have : IsIsometricSMul Hᵐᵒᵖ H :=
    ⟨fun a ↦ Isometry.of_dist_eq fun b c ↦ hr b.val c.val a.unop.val⟩
  exact ha.component.amenable

end Metric

variable [TopologicalSpace K] [IsTopologicalGroup K]
  {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- Continuous paths in the identity component of the orthogonal group of a
finite-dimensional real inner product space admit an invariant mean. -/
theorem orthogonal_paths (e : K ≃ₜ Orthogonal E) (h1 : ∀ x, (e 1).val x = x)
    (hm : ∀ a b x, (e (a * b)).val x = (e a).val ((e b).val x)) :
    ∃ M : Average C(I, (Subgroup.connectedComponentOfOne K)), M.Invariant := by
  let o : K ≃ₜ operators E := e.trans operatorHomeomorph.symm
  let _ := o.isEmbedding.comapMetricSpace o
  have : CompactSpace K := o.symm.compactSpace
  let P : Model K E := {
    op a := (o a).val
    one := h1
    mul := hm
    orth a := (o a).property
    onto T hT := ⟨o.symm ⟨T, hT⟩, congrArg Subtype.val (o.apply_symm_apply _)⟩
    iso := Isometry.of_dist_eq fun _ _ ↦ rfl }
  exact P.smallArcs.amenable_component P.dist_left P.dist_right

end TopologyByExample.PathAmenability
