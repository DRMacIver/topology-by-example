/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Fixed
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Whitehead
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Euler
public import TopologyByExample.Theorems.CWCompact1D

/-!
# Further properties of the complex projective plane

The same open cover used in the homology calculation proves simple connectivity.
The identity has Lefschetz number three. Together with the Euler characteristic
obstruction this rules out an H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

open CWComplexes

/-- Attaching a four-cell to a two-sphere leaves the space simply connected. -/
theorem simplyConnected_attach {Y : Type} [TopologicalSpace Y] [T2Space Y] {S : Set Y}
    (a : CellAttach Y S 4) (e : S ≃ₜ EuclSphere 2) : SimplyConnectedSpace Y := by
  let U : Set Y := {a.center}ᶜ
  let V : Set Y := Sᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have hv : IsOpen V := a.isClosed_A.isOpen_compl
  have hc : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x = a.center
    · exact Or.inr (h.symm ▸ a.center_mem_compl)
    · exact Or.inl h
  let eu := a.puncturedHomotopyEquiv.trans e.toHomotopyEquiv
  let ei : ContinuousMap.HomotopyEquiv (U ∩ V : Set Y) (EuclSphere 3) :=
    a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere 3).trans (piSphereHomeomorphEuclSphere 3).toHomotopyEquiv)
  have := euclSphere_pathConnected 2
  have := pathConnectedSpace_of_homotopyEquiv ei
  have : SimplyConnectedSpace U :=
    eu.simplyConnectedSpace_iff.mpr CWManifolds.sphere_simplyConnected
  have : ContractibleSpace V := a.openCell_contractible
  have : SimplyConnectedSpace V := contractible_simplyConnected
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover hu hv hc

/-- The projective plane is simply connected. -/
theorem plane_simplyConnected : SimplyConnectedSpace Plane := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  exact simplyConnected_attach a g

/-- The integral homology of the projective plane is torsion-free in every degree. -/
theorem plane_torsionFreeHomology : TorsionFreeHomologySpace Plane := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  exact attach_integral a g

private theorem tr_id {Y : Type} [TopologicalSpace Y] (n : ℕ)
    [Module.Finite ℚ (SingularHomology ℚ Y n)] :
    tr (ContinuousMap.id Y) n = (Module.finrank ℚ (SingularHomology ℚ Y n) : ℚ) := by
  rw [tr, singularHomologyMap_id]
  exact LinearMap.trace_id _ _

/-- If the Euler characteristic vanishes, the identity has Lefschetz number zero. -/
theorem number_id_of_euler_zero {Y : Type} [TopologicalSpace Y]
    (h : EulerCharacteristicZeroSpace Y) : Lefschetz.number (ContinuousMap.id Y) = 0 := by
  obtain ⟨N, hN, hf, hs⟩ := h.out
  change ∑ᶠ n : ℕ, (-1 : ℚ) ^ n * tr (ContinuousMap.id Y) n = 0
  rw [finsum_eq_sum_of_support_subset _ (s := Finset.range N) ?_]
  · simp_rw [tr_id]
    exact_mod_cast hs
  · intro n hn
    apply Finset.mem_range.mpr
    by_contra! hle
    have := hN n hle
    exact hn (by simp [tr_id, Module.finrank_zero_of_subsingleton])

/-- The Euler characteristic, computed as the Lefschetz number of the identity, is three. -/
theorem plane_number_id : Lefschetz.number (ContinuousMap.id Plane) = 3 := by
  have h := plane_homology.2.1
  have := Module.finite_of_finrank_pos (show 0 < Module.finrank ℚ
    (SingularHomology ℚ Plane 2) by omega)
  rw [plane_number, tr_id, h]
  norm_num

theorem plane_not_euler_zero : ¬ EulerCharacteristicZeroSpace Plane := by
  intro h
  have he := number_id_of_euler_zero h
  rw [plane_number_id] at he
  norm_num at he

theorem plane_not_integrally_acyclic : ¬ AcyclicSpace Plane :=
  fun _ ↦ plane_not_acyclic acyclic_rationallyAcyclic

theorem plane_not_contractible : ¬ ContractibleSpace Plane :=
  fun _ ↦ plane_not_acyclic contractible_rationallyAcyclic

theorem plane_not_hSpace : ¬ AdmitsHSpaceStructure Plane := by
  have := plane_cw
  have := plane_compact
  have := plane_path
  intro h
  exact plane_not_euler_zero
    (OpenProblems.Solutions.HSpaceObstruction.euler_zero_of_nonacyclic plane_not_integrally_acyclic)

theorem plane_not_aspherical : ¬ AsphericalSpace Plane := by
  have := plane_cw
  have := plane_compact
  have := plane_simplyConnected
  exact fun _ ↦ plane_not_contractible AsphericalCW.contractible

theorem plane_not_dimAtMostOne : ¬ DimAtMostOneSpace Plane := by
  have := plane_cw
  have := plane_compact
  have := plane_path
  exact fun _ ↦ plane_not_aspherical cw_compact_connected_dimAtMostOne_aspherical

end TopologyByExample.ComplexPlane
