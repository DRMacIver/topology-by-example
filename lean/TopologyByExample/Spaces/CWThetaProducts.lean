/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Theorems.PuncturedLoops

/-!
# Finite graph products containing an open half-strip

An open copy of a half-strip contains a closed square and exhibits both interior
and boundary points. Apply these two obstructions to the cylinder on the theta graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.CWComplexes

open TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- A Hausdorff space containing an open half-strip has dimension greater than one and
cannot be homogeneous. -/
theorem halfStrip_obstructions {X : Type*} [TopologicalSpace X] [T2Space X]
    {f : Ioo (0 : ℝ) 1 × Ico (0 : ℝ) 1 → X} (hf : IsOpenEmbedding f) :
    ¬DimAtMostOneSpace X ∧ ¬HomogeneousSpace X := by
  constructor
  · intro hdim
    let a : I → Ioo (0 : ℝ) 1 := fun t ↦
      ⟨(t.val + 1) / 3, by linarith [t.property.1], by linarith [t.property.2]⟩
    let b : I → Ico (0 : ℝ) 1 := fun t ↦ ⟨(a t).val, (a t).property.1.le, (a t).property.2⟩
    have ha : Continuous a :=
      ((continuous_subtypeVal.add continuous_const).div_const _).subtype_mk _
    have hb : Continuous b := (continuous_subtypeVal.comp ha).subtype_mk _
    have hai : Injective a := by
      intro t u h
      have he : (t.val + 1) / 3 = (u.val + 1) / 3 := congrArg Subtype.val h
      exact Subtype.ext (by linarith)
    have hbi : Injective b :=
      fun _ _ h ↦ hai (Subtype.ext (congrArg (Subtype.val : Ico (0 : ℝ) 1 → ℝ) h))
    have hsq : IsClosedEmbedding (f ∘ Prod.map a b) :=
      (hf.continuous.comp (ha.prodMap hb)).isClosedEmbedding
        (hf.injective.comp (hai.prodMap hbi))
    exact PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
      (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding hsq)
  · intro hhom
    let x : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let y : Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let z : Ico (0 : ℝ) 1 := ⟨0, le_rfl, zero_lt_one⟩
    have hi : IsOpenEmbedding
        (Prod.map (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (id : Ico (0 : ℝ) 1 → _)) :=
      isOpen_Ioo.isOpenEmbedding_subtypeVal.prodMap IsOpenEmbedding.id
    have hlocal (q : Ico (0 : ℝ) 1) :
        HasNullHomotopicPuncturedLoops X (f (x, q)) ↔
          HasNullHomotopicPuncturedLoops (ℝ × Ico (0 : ℝ) 1) (x.val, q) :=
      (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding hf (x, q)).symm.trans
        (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding hi (x, q))
    obtain ⟨e, he⟩ := hhom.out (f (x, z)) (f (x, y))
    have h := hasNullHomotopicPuncturedLoops_of_homeomorph e
      ((hlocal z).mpr (closedHalfPlane_boundary_loops x.val))
    rw [he] at h
    exact closedHalfPlane_interior_not_loops x.val y (by norm_num [y]) ((hlocal y).mp h)

namespace FinGraph

variable {G : FinGraph} {e : G.E}

/-- A closed edge with distinct endpoints is an embedded interval. -/
theorem isEmbedding_edge (hne : G.src e ≠ G.tgt e) : IsEmbedding (G.edge e) := by
  refine ((continuous_edge e).isClosedEmbedding ?_).isEmbedding
  intro t u h
  rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩ <;>
    rcases unitInterval_cases u with rfl | rfl | ⟨hu, hu'⟩ <;>
    simp_all only [edge_zero, edge_one, Space.vtx.injEq, Ne.symm hne,
      edge_of_mem_Ioo, Space.edgePt.injEq, true_and, Subtype.mk.injEq]
  all_goals first | exact Subtype.ext h | cases h

/-- An open edge with distinct endpoints is an open copy of the open unit interval. -/
theorem isOpenEmbedding_edgePt (hne : G.src e ≠ G.tgt e) :
    IsOpenEmbedding (Space.edgePt (G := G) e) := by
  have he : Space.edgePt (G := G) e = G.edge e ∘ Set.inclusion Ioo_subset_Icc_self :=
    funext fun r ↦
      (edge_of_mem_Ioo e (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
        r.property.1 r.property.2).symm
  refine ⟨by rw [he]; exact (isEmbedding_edge hne).comp (.inclusion _), ?_⟩
  convert isOpen_openEdge e using 1
  ext x
  simp [openEdge, eq_comm]

end FinGraph

private theorem theta_interval_obstructions :
    ¬DimAtMostOneSpace (ThetaGraph × I) ∧ ¬HomogeneousSpace (ThetaGraph × I) := by
  have h : IsOpenEmbedding (Set.inclusion (Ico_subset_Icc_self : Ico (0 : ℝ) 1 ⊆ Icc 0 1)) := by
    apply IsOpenEmbedding.inclusion
    have he : (Subtype.val : I → ℝ) ⁻¹' Ico (0 : ℝ) 1 =
        (Subtype.val : I → ℝ) ⁻¹' Iio 1 := by
      ext t
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨t.property.1, h⟩⟩
    rw [he]
    exact isOpen_Iio.preimage continuous_subtypeVal
  exact halfStrip_obstructions
    ((FinGraph.isOpenEmbedding_edgePt (G := theta) (e := 0) (by decide)).prodMap h)

/-- The cylinder over the theta graph contains a closed square. -/
theorem theta_interval_not_dimAtMostOne : ¬DimAtMostOneSpace (ThetaGraph × I) :=
  theta_interval_obstructions.1

/-- Boundary and interior points of an open half-strip lie in distinct orbits. -/
theorem theta_interval_not_homogeneous : ¬HomogeneousSpace (ThetaGraph × I) :=
  theta_interval_obstructions.2

end TopologyByExample.CWComplexes
