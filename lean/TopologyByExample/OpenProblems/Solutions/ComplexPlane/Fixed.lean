/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Topology
public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.AttachHom
public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Cell
public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.CellCW
public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Degree
public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Polynomial
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.FixedPoint

/-!
# Fixed points on the complex projective plane

The projective line is the two-sphere at infinity in the cell decomposition.
Multiplication of two linear forms extends its inclusion on both coordinate axes.
The resulting trace identity gives the Lefschetz number 1 + d + d², which is
positive for every rational value of d.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

open CWComplexes

/-- The projective line maps homeomorphically onto the line at infinity. -/
def lineEquiv : Line ≃ₜ A := by
  have := plane_t2
  have := line_compact
  exact (incl.continuous.isClosedEmbedding incl_injective).isEmbedding.toHomeomorph

/-- The complex projective plane is a CW complex. -/
theorem plane_cw : CWComplexSpace Plane := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  exact sphere_attach_cw g a

/-- Its two positive-dimensional homology generators lie in degrees two and four.
The generator in degree two comes from the coordinate inclusion. -/
theorem plane_homology :
    Function.Bijective (singularHomologyMap ℚ incl 2) ∧
      Module.finrank ℚ (SingularHomology ℚ Plane 2) = 1 ∧
      Module.finrank ℚ (SingularHomology ℚ Plane 4) = 1 ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology ℚ Plane n) := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  obtain ⟨hi, h⟩ := attach_homology a g
  refine ⟨?_, h⟩
  have he : incl = (mvInclUToX A).comp lineEquiv.toContinuousMap := by
    ext x
    rfl
  rw [he, singularHomologyMap_comp]
  exact hi.comp (homotopyEquivSingularHomologyEquiv ℚ lineEquiv.toHomotopyEquiv 2).bijective

/-- The projective line represents a nonzero rational homology class. -/
theorem plane_not_acyclic : ¬ RationallyAcyclicSpace Plane := by
  intro h
  have := h.vanish 2 (by decide)
  have he := plane_homology.2.1
  rw [Module.finrank_zero_of_subsingleton] at he
  contradiction

private theorem trace_zero_degree {X : Type} [TopologicalSpace X] [PathConnectedSpace X]
    (f : C(X, X)) : tr f 0 = 1 := by
  let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
  have : Module.Finite ℚ (SingularHomology ℚ X 0) := Module.Finite.equiv e.symm
  have h₀ : (singularHomologyMap ℚ f 0).hom = LinearMap.id :=
    LinearMap.ext fun x ↦ e.injective (singularHomologyZeroAug_naturality ℚ f x)
  rw [tr, h₀, LinearMap.trace_id, e.finrank_eq, Module.finrank_self, Nat.cast_one]

private theorem trace_vanish {X : Type} [TopologicalSpace X] (f : C(X, X)) (n : ℕ)
    (h : Subsingleton (SingularHomology ℚ X n)) : tr f n = 0 := by
  have hz : (singularHomologyMap ℚ f n).hom = 0 := LinearMap.ext fun _ ↦ Subsingleton.elim _ _
  rw [tr, hz, map_zero]

/-- The Lefschetz number of a self-map of the complex projective plane. -/
theorem plane_number (f : C(Plane, Plane)) :
    Lefschetz.number f = 1 + tr f 2 + (tr f 2) ^ 2 := by
  have := plane_path
  obtain ⟨e⟩ := line_sphere
  have := euclSphere_pathConnected 1
  have := pathConnectedSpace_of_homotopyEquiv e.toHomotopyEquiv
  have := singularHomology_euclSphere_subsingleton ℚ 2 (by decide) 1 (by decide) (by decide)
  have h₁ : Subsingleton (SingularHomology ℚ Line 1) :=
    (homotopyEquivSingularHomologyEquiv ℚ e.toHomotopyEquiv 1).toEquiv.subsingleton
  obtain ⟨hi, h₂, h₄, hv⟩ := plane_homology
  obtain ⟨μ, o, hl, hr⟩ := polynomial
  have hs := trace_square h₁ h₂ h₄ incl hi.2 μ o hl hr f
  rw [Lefschetz.number_eq_sum f 4 (fun n hn ↦ hv n (by omega) (by omega) (by omega))]
  change (∑ n ∈ Finset.range (4 + 1), (-1 : ℚ) ^ n * tr f n) = _
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_one, trace_zero_degree,
    trace_vanish f 1 (hv 1 (by decide) (by decide) (by decide)),
    trace_vanish f 3 (hv 3 (by decide) (by decide) (by decide)), hs]
  ring

/-- Every continuous self-map of the complex projective plane has a fixed point. -/
theorem plane_fixedPoint : FixedPointProperty Plane := by
  have := plane_compact
  have := plane_cw
  refine ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ ?_⟩
  rw [plane_number]
  exact ne_of_gt (by nlinarith [sq_nonneg (2 * tr (X := Plane) ⟨f, hf⟩ 2 + 1)])

end TopologyByExample.ComplexPlane
