/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Quaternion
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Quotient.Basic
public import Mathlib.Topology.Covering.Quotient
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# CW-complex manifold landmarks, Hurewicz exclusions, `S³`, and `ℝP³`

This file provides:

1. **Five general Hurewicz and homology exclusion theorems** in `TopologyByExample.CWComplexes`:
   * `rationallyAcyclic_torsionFreeHomology_acyclic`
   * `cw_connected_abelianFundamentalGroup_trivialFirstHomology_not_subsingleton_simplyConnected`
   * `cw_connected_abPi1_fgH_not_subsingleton_fgPi1`
   * `cw_connected_abPi1_tfH_not_subsingleton_tfPi1`
   * `cw_connected_finiteFundamentalGroup_torsionFreeHomology_not_subsingleton_trivialFirstHomology`
2. **New landmark spaces** in `TopologyByExample`:
   * `ThreeSphere` (`S³`), defined as the unit sphere in the quaternions `Quaternion ℝ`, giving
     compact Hausdorff topological group structure and a homeomorphism to `EuclSphere 3`.
   * `RealProjectiveThreeSpace` (`ℝP³`), defined as the quotient group
     `ThreeSphere ⧸ antipodalSubgroup`, giving compact Hausdorff topological group structure and a
     2-sheeted quotient covering map `ThreeSphere → RealProjectiveThreeSpace`.
3. **Complete CW-complex and algebraic-topology study properties** in
   `TopologyByExample.CWManifolds` for `Unit`, `unitInterval`, `Set.Ico (0 : ℝ) 1`, `ℝ`, `ℝ × ℝ`,
   `ClosedHalfPlane`, `Circle`, `Circle × Circle`, `Sphere`, `ThreeSphere`,
   `RealProjectiveThreeSpace`, and `RealProjectivePlane`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory Limits AlgebraicTopology Metric
open Convexity
open scoped unitInterval HSpaces LinearAlgebra.Projectivization

universe u v

namespace TopologyByExample.CWManifolds

open CWComplexes

/-- The circle `S¹` has covering dimension at most `1`. -/
theorem circle_coveringDimLe_one : CoveringDimLe Circle 1 :=
  PolishSpaces.circle_dimAtMostOne.out

/-- The circle `S¹` has dimension at most `1` (`DimAtMostOneSpace Circle`). -/
theorem circle_dimAtMostOne : DimAtMostOneSpace Circle :=
  PolishSpaces.circle_dimAtMostOne

/-! #### 8: `Circle × Circle` (`Torus`) -/

section TorusLandmarks

/-- The 2-torus `S¹ × S¹` is a CW complex. -/
theorem torus_cwComplexSpace : CWComplexSpace (Circle × Circle) := by
  have : CWComplexSpace Circle := circle_cwComplexSpace
  exact prod_cwComplex_of_locallyCompact_left

/-- The 2-torus `S¹ × S¹` does not have covering dimension at most `1` (it contains an embedded
closed square `[0, 1]²`). -/
theorem torus_not_coveringDimLe_one : ¬CoveringDimLe (Circle × Circle) 1 := by
  intro hdim
  let f : (Fin 2 → I) → Circle × Circle := fun p ↦ (Circle.exp (p 0 : ℝ), Circle.exp (p 1 : ℝ))
  have hf_cont : Continuous f :=
    (Circle.exp.continuous.comp (continuous_subtypeVal.comp (continuous_apply (0 : Fin 2)))).prodMk
      (Circle.exp.continuous.comp (continuous_subtypeVal.comp (continuous_apply (1 : Fin 2))))
  have hexp_inj : ∀ a b : I, Circle.exp (a : ℝ) = Circle.exp (b : ℝ) → a = b := by
    intro a b hab
    apply Subtype.ext
    have hpi : 2 * Real.pi > 1 := by linarith [Real.pi_gt_three]
    have hdiff := Circle.exp_eq_exp.mp hab
    obtain ⟨k, hk⟩ := hdiff
    have ha0 := a.property.1; have ha1 := a.property.2
    have hb0 := b.property.1; have hb1 := b.property.2
    have hk0 : k = 0 := by
      by_contra hne
      have hk_abs : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hne
      have hpos : 0 < 2 * Real.pi := by linarith [Real.pi_gt_three]
      have hmul : 2 * Real.pi ≤ |(k : ℝ) * (2 * Real.pi)| := by
        rw [abs_mul, abs_of_pos hpos]
        nlinarith
      have hba : |(a : ℝ) - (b : ℝ)| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
      rw [show (a : ℝ) - (b : ℝ) = (k : ℝ) * (2 * Real.pi) by linarith] at hba
      linarith
    rw [hk0] at hk; exact by simpa using hk
  have hf_inj : Function.Injective f := fun p q hpq ↦ by
    rcases Prod.mk.inj hpq with ⟨h0, h1⟩
    funext i; fin_cases i
    · exact hexp_inj (p 0) (q 0) h0
    · exact hexp_inj (p 1) (q 1) h1
  have hf_emb : IsClosedEmbedding f := hf_cont.isClosedEmbedding hf_inj
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval 1
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hf_emb hdim)

/-- The 2-torus `S¹ × S¹` does not have dimension at most `1` (`¬DimAtMostOneSpace`). -/
theorem torus_not_dimAtMostOne : ¬DimAtMostOneSpace (Circle × Circle) :=
  fun h ↦ torus_not_coveringDimLe_one h.out

/-- The 2-torus `S¹ × S¹` does not have trivial first homology (`H₁(T²; ℤ) ≅ ℤ²`). -/
theorem torus_not_trivialFirstHomology : ¬TrivialFirstHomologySpace (Circle × Circle) := by
  intro hT
  have : Subsingleton (SingularHomology ℤ (Circle × Circle) 1) := hT.out
  have hsub : Subsingleton (ℤ × ℤ) := (singularHomologyTorusEquiv ℤ).2.1.symm.toEquiv.subsingleton
  exact Prod.mk.inj (Subsingleton.elim ((0 : ℤ), (0 : ℤ)) (1, 0)) |>.1 |> zero_ne_one

/-- The 2-torus `S¹ × S¹` is not acyclic. -/
theorem torus_not_acyclic : ¬AcyclicSpace (Circle × Circle) :=
  fun _ ↦ torus_not_trivialFirstHomology acyclic_trivialFirstHomology

/-- The 2-torus `S¹ × S¹` is not rationally acyclic (`H₁(T²; ℚ) ≅ ℚ²`). -/
theorem torus_not_rationallyAcyclic : ¬RationallyAcyclicSpace (Circle × Circle) := by
  intro hR
  have : Subsingleton (SingularHomology ℚ (Circle × Circle) 1) := hR.vanish 1 le_rfl
  have hsub : Subsingleton (ℚ × ℚ) := (singularHomologyTorusEquiv ℚ).2.1.symm.toEquiv.subsingleton
  exact Prod.mk.inj (Subsingleton.elim ((0 : ℚ), (0 : ℚ)) (1, 0)) |>.1 |> zero_ne_one

/-- The 2-torus `S¹ × S¹` has torsion-free integral homology. -/
theorem torus_torsionFreeHomology : TorsionFreeHomologySpace (Circle × Circle) := by
  refine ⟨fun n ↦ ?_⟩
  match n with
  | 0 => exact torsionFree_of_linearEquiv_int (singularHomologyTorusEquiv ℤ).1
  | 1 => exact torsionFree_of_linearEquiv_int_prod (singularHomologyTorusEquiv ℤ).2.1
  | 2 => exact torsionFree_of_linearEquiv_int (singularHomologyTorusEquiv ℤ).2.2.1
  | k + 3 =>
    exact torsionFree_of_subsingleton ((singularHomologyTorusEquiv ℤ).2.2.2 (k + 3) (by omega))

/-- The 2-torus `S¹ × S¹` has finitely generated integral homology. -/
theorem torus_finitelyGeneratedHomology : FinitelyGeneratedHomologySpace (Circle × Circle) := by
  refine ⟨⟨3, fun n hn ↦ (singularHomologyTorusEquiv ℤ).2.2.2 n hn⟩, fun n ↦ ?_⟩
  match n with
  | 0 => exact Module.Finite.equiv (singularHomologyTorusEquiv ℤ).1.symm
  | 1 => exact Module.Finite.equiv (singularHomologyTorusEquiv ℤ).2.1.symm
  | 2 => exact Module.Finite.equiv (singularHomologyTorusEquiv ℤ).2.2.1.symm
  | k + 3 =>
    exact @module_finite_of_subsingleton ℤ _ _ _ _
      ((singularHomologyTorusEquiv ℤ).2.2.2 (k + 3) (by omega))

/-- The 2-torus `S¹ × S¹` has Euler characteristic zero (`χ(T²) = 1 - 2 + 1 = 0`). -/
theorem torus_eulerCharacteristicZero : EulerCharacteristicZeroSpace (Circle × Circle) := by
  refine ⟨3, fun n hn ↦ (singularHomologyTorusEquiv ℚ).2.2.2 n hn, fun n ↦ ?_, ?_⟩
  · match n with
    | 0 => exact Module.Finite.equiv (singularHomologyTorusEquiv ℚ).1.symm
    | 1 => exact Module.Finite.equiv (singularHomologyTorusEquiv ℚ).2.1.symm
    | 2 => exact Module.Finite.equiv (singularHomologyTorusEquiv ℚ).2.2.1.symm
    | k + 3 =>
      exact @module_finite_of_subsingleton ℚ _ _ _ _
        ((singularHomologyTorusEquiv ℚ).2.2.2 (k + 3) (by omega))
  · have h0 : Module.finrank ℚ (SingularHomology ℚ (Circle × Circle) 0) = 1 := by
      rw [(singularHomologyTorusEquiv ℚ).1.finrank_eq, Module.finrank_self]
    have h1 : Module.finrank ℚ (SingularHomology ℚ (Circle × Circle) 1) = 2 := by
      rw [(singularHomologyTorusEquiv ℚ).2.1.finrank_eq, Module.finrank_prod, Module.finrank_self]
    have h2 : Module.finrank ℚ (SingularHomology ℚ (Circle × Circle) 2) = 1 := by
      rw [(singularHomologyTorusEquiv ℚ).2.2.1.finrank_eq, Module.finrank_self]
    simp [Finset.sum_range_succ, h0, h1, h2]

end TorusLandmarks

/-! #### 9: `Sphere` (`S² = Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1`) -/

section SphereLandmarks

/-- The 2-sphere `S²` is a CW complex. -/
theorem sphere_cwComplexSpace : CWComplexSpace (EuclSphere 2) :=
  euclSphere_cwComplexSpace 2 (by omega)

/-- The 2-sphere `S²` is simply connected. -/
theorem sphere_simplyConnected : SimplyConnectedSpace (EuclSphere 2) :=
  euclSphere_simplyConnected 0

/-- The 2-sphere `S²` is not contractible. -/
theorem sphere_not_contractible : ¬ContractibleSpace (EuclSphere 2) :=
  PolishSpaces.sphere_not_contractible

/-- The 2-sphere `S²` is not aspherical. -/
theorem sphere_not_aspherical : ¬AsphericalSpace (EuclSphere 2) :=
  euclSphere_not_aspherical 2 le_rfl

/-- The 2-sphere `S²` is not rationally acyclic (`H₂(S²; ℚ) ≅ ℚ`). -/
theorem sphere_not_rationallyAcyclic : ¬RationallyAcyclicSpace (EuclSphere 2) := by
  intro hR
  have : Subsingleton (SingularHomology ℚ (EuclSphere 2) 2) := hR.vanish 2 (by omega)
  have hsub : Subsingleton ℚ := (singularHomologySphereEquiv ℚ).2.2.1.symm.toEquiv.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℚ) 1)

/-- The 2-sphere `S²` is not acyclic. -/
theorem sphere_not_acyclic : ¬AcyclicSpace (EuclSphere 2) :=
  fun _ ↦ sphere_not_rationallyAcyclic acyclic_rationallyAcyclic

/-- The 2-sphere `S²` has trivial first homology (`H₁(S²; ℤ) = 0`). -/
theorem sphere_trivialFirstHomology : TrivialFirstHomologySpace (EuclSphere 2) :=
  ⟨(singularHomologySphereEquiv ℤ).2.1⟩

/-- The 2-sphere `S²` has torsion-free integral homology. -/
theorem sphere_torsionFreeHomology : TorsionFreeHomologySpace (EuclSphere 2) := by
  refine ⟨fun n ↦ ?_⟩
  match n with
  | 0 => exact torsionFree_of_linearEquiv_int (singularHomologySphereEquiv ℤ).1
  | 1 => exact torsionFree_of_subsingleton (singularHomologySphereEquiv ℤ).2.1
  | 2 => exact torsionFree_of_linearEquiv_int (singularHomologySphereEquiv ℤ).2.2.1
  | k + 3 =>
    exact torsionFree_of_subsingleton ((singularHomologySphereEquiv ℤ).2.2.2 (k + 3) (by omega))

/-- The 2-sphere `S²` has finitely generated integral homology. -/
theorem sphere_finitelyGeneratedHomology : FinitelyGeneratedHomologySpace (EuclSphere 2) := by
  refine ⟨⟨3, fun n hn ↦ (singularHomologySphereEquiv ℤ).2.2.2 n hn⟩, fun n ↦ ?_⟩
  match n with
  | 0 => exact Module.Finite.equiv (singularHomologySphereEquiv ℤ).1.symm
  | 1 => exact @module_finite_of_subsingleton ℤ _ _ _ _ (singularHomologySphereEquiv ℤ).2.1
  | 2 => exact Module.Finite.equiv (singularHomologySphereEquiv ℤ).2.2.1.symm
  | k + 3 =>
    exact @module_finite_of_subsingleton ℤ _ _ _ _
      ((singularHomologySphereEquiv ℤ).2.2.2 (k + 3) (by omega))

/-- The 2-sphere `S²` does not have Euler characteristic zero (`χ(S²) = 2 ≠ 0`). -/
theorem sphere_not_eulerCharacteristicZero : ¬EulerCharacteristicZeroSpace (EuclSphere 2) := by
  intro hE
  obtain ⟨N, hvan, _, hsum⟩ := hE
  have hN3 : 3 ≤ N := by
    by_contra hlt
    have hle : N ≤ 2 := by omega
    have : Subsingleton (SingularHomology ℚ (EuclSphere 2) 2) := hvan 2 hle
    have hsub : Subsingleton ℚ := (singularHomologySphereEquiv ℚ).2.2.1.symm.toEquiv.subsingleton
    exact zero_ne_one (Subsingleton.elim (0 : ℚ) 1)
  have h0 : Module.finrank ℚ (SingularHomology ℚ (EuclSphere 2) 0) = 1 := by
    rw [(singularHomologySphereEquiv ℚ).1.finrank_eq, Module.finrank_self]
  have h1 : Module.finrank ℚ (SingularHomology ℚ (EuclSphere 2) 1) = 0 := by
    have : Subsingleton (SingularHomology ℚ (EuclSphere 2) 1) := (singularHomologySphereEquiv ℚ).2.1
    exact Module.finrank_zero_of_subsingleton
  have h2 : Module.finrank ℚ (SingularHomology ℚ (EuclSphere 2) 2) = 1 := by
    rw [(singularHomologySphereEquiv ℚ).2.2.1.finrank_eq, Module.finrank_self]
  have hzero_ge3 : ∀ n, 3 ≤ n → Module.finrank ℚ (SingularHomology ℚ (EuclSphere 2) n) = 0 :=
    fun n hn ↦ by
      have : Subsingleton (SingularHomology ℚ (EuclSphere 2) n) :=
        (singularHomologySphereEquiv ℚ).2.2.2 n hn
      exact Module.finrank_zero_of_subsingleton
  have hsplit : ∑ n ∈ Finset.range N,
      (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ (EuclSphere 2) n) : ℤ) =
      ∑ n ∈ Finset.range 3,
      (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ (EuclSphere 2) n) : ℤ) := by
    symm
    apply Finset.sum_subset (Finset.range_mono hN3)
    intro n _ hn3
    rw [Finset.mem_range, not_lt] at hn3
    simp [hzero_ge3 n hn3]
  rw [hsplit] at hsum
  simp [Finset.sum_range_succ, h0, h1, h2] at hsum

/-- The 2-sphere `S²` does not have covering dimension at most `1`. -/
theorem sphere_not_coveringDimLe_one : ¬CoveringDimLe (EuclSphere 2) 1 :=
  euclSphere_not_coveringDimLe_one 2 le_rfl

/-- The 2-sphere `S²` does not have dimension at most `1` (`¬DimAtMostOneSpace`). -/
theorem sphere_not_dimAtMostOne : ¬DimAtMostOneSpace (EuclSphere 2) :=
  fun h ↦ sphere_not_coveringDimLe_one h.out

/-- The 2-sphere `S²` does not have the fixed point property. -/
theorem sphere_not_fixedPointProperty : ¬FixedPointProperty (EuclSphere 2) :=
  PolishSpaces.sphere_not_fixedPointProperty

/-- The 2-sphere `S²` does not have the homeomorphism fixed point property. -/
theorem sphere_not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty (EuclSphere 2) :=
  HomeoGroups.sphere_not_hfpp

end SphereLandmarks

/-! #### 10: `ThreeSphere` (`S³`) — all 28 study properties -/

section ThreeSphereLandmarks

/-- The 3-sphere `S³` is a CW complex. -/
theorem threeSphere_cwComplexSpace : CWComplexSpace ThreeSphere := by
  have : CWComplexSpace (EuclSphere 3) := euclSphere_cwComplexSpace 3 (by omega)
  exact cwComplexSpace_of_homeomorph threeSphereHomeomorphEuclSphere3.symm

/-- The 3-sphere `S³` is compact. -/
theorem threeSphere_compactSpace : CompactSpace ThreeSphere := inferInstance

/-- The 3-sphere `S³` is locally compact. -/
theorem threeSphere_locallyCompactSpace : LocallyCompactSpace ThreeSphere := by
  have : CWComplexSpace ThreeSphere := threeSphere_cwComplexSpace
  exact cw_compact_locallyCompact

/-- The 3-sphere `S³` is separable. -/
theorem threeSphere_separableSpace : SeparableSpace ThreeSphere := by
  have : CWComplexSpace ThreeSphere := threeSphere_cwComplexSpace
  exact cw_compact_separable

/-- The 3-sphere `S³` is path-connected. -/
theorem threeSphere_pathConnectedSpace : PathConnectedSpace ThreeSphere := by
  have : PathConnectedSpace (EuclSphere 3) := euclSphere_pathConnected 2
  exact pathConnectedSpace_of_homotopyEquiv threeSphereHomeomorphEuclSphere3.toHomotopyEquiv

/-- The 3-sphere `S³` is connected. -/
theorem threeSphere_connectedSpace : ConnectedSpace ThreeSphere :=
  threeSphere_pathConnectedSpace.connectedSpace

/-- The 3-sphere `S³` is preconnected. -/
theorem threeSphere_preconnectedSpace : PreconnectedSpace ThreeSphere :=
  threeSphere_connectedSpace.toPreconnectedSpace

/-- The 3-sphere `S³` is nontrivial (`1 ≠ -1`). -/
theorem threeSphere_nontrivial : Nontrivial ThreeSphere :=
  ⟨⟨1, -1, fun h ↦ by
    have := congrArg (fun q : ThreeSphere ↦ q.val.re) h
    norm_num at this⟩⟩

/-- The 3-sphere `S³` is not a subsingleton. -/
theorem threeSphere_not_subsingleton : ¬Subsingleton ThreeSphere :=
  have := threeSphere_nontrivial; not_subsingleton ThreeSphere

/-- The 3-sphere `S³` admits a topological group structure (unit quaternions `SU(2)`). -/
theorem threeSphere_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure ThreeSphere :=
  topologicalGroup_admitsTopologicalGroupStructure ThreeSphere

/-- The 3-sphere `S³` is homogeneous. -/
theorem threeSphere_homogeneous : HomogeneousSpace ThreeSphere :=
  topologicalGroup_homogeneous ThreeSphere

/-- The 3-sphere `S³` is finite-dimensional. -/
theorem threeSphere_finiteDimensional : FiniteDimensionalSpace ThreeSphere := by
  have : CWComplexSpace ThreeSphere := threeSphere_cwComplexSpace
  exact cw_compact_finiteDimensional

/-- The 3-sphere `S³` is strongly locally homogeneous. -/
theorem threeSphere_stronglyLocallyHomogeneous : StronglyLocallyHomogeneousSpace ThreeSphere := by
  have : CWComplexSpace ThreeSphere := threeSphere_cwComplexSpace
  have : FiniteDimensionalSpace ThreeSphere := threeSphere_finiteDimensional
  have : HomogeneousSpace ThreeSphere := threeSphere_homogeneous
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The compact-open topology turns `Homeo(S³)` into a topological group. -/
theorem threeSphere_compactOpenHomeoGroup : CompactOpenHomeoGroup ThreeSphere := by
  have : CWComplexSpace ThreeSphere := threeSphere_cwComplexSpace
  have : LocallyCompactSpace ThreeSphere := threeSphere_locallyCompactSpace
  exact cw_locallyCompact_compactOpenHomeoGroup

/-- The 3-sphere `S³` has finitely many homeomorphism orbits. -/
theorem threeSphere_finitelyManyOrbits : FinitelyManyOrbitsSpace ThreeSphere := by
  have : HomogeneousSpace ThreeSphere := threeSphere_homogeneous
  exact homogeneous_finitelyManyOrbits ThreeSphere

/-- The 3-sphere `S³` is not rigid. -/
theorem threeSphere_not_rigid : ¬RigidSpace ThreeSphere := by
  have : Nontrivial ThreeSphere := threeSphere_nontrivial
  exact topologicalGroup_not_rigid ThreeSphere

/-- The 3-sphere `S³` does not have the fixed point property. -/
theorem threeSphere_not_fixedPointProperty : ¬FixedPointProperty ThreeSphere := by
  have : Nontrivial ThreeSphere := threeSphere_nontrivial
  exact topologicalGroup_not_fixedPointProperty ThreeSphere

/-- The 3-sphere `S³` does not have the homeomorphism fixed point property. -/
theorem threeSphere_not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty ThreeSphere := by
  have : Nontrivial ThreeSphere := threeSphere_nontrivial
  exact topologicalGroup_not_homeomorphismFixedPointProperty ThreeSphere

/-- The 3-sphere `S³` admits an H-space structure. -/
theorem threeSphere_admitsHSpaceStructure : AdmitsHSpaceStructure ThreeSphere := by
  have : AdmitsTopologicalGroupStructure ThreeSphere := threeSphere_admitsTopologicalGroupStructure
  exact admitsTopologicalGroupStructure_admitsHSpaceStructure

/-- The 3-sphere `S³` is simply connected. -/
theorem threeSphere_simplyConnected : SimplyConnectedSpace ThreeSphere := by
  have : SimplyConnectedSpace (EuclSphere 3) := euclSphere_simplyConnected 1
  exact (TopologyByExample.Homeomorph.simplyConnectedSpace_iff
    threeSphereHomeomorphEuclSphere3).mpr this

/-- The 3-sphere `S³` has abelian fundamental group. -/
theorem threeSphere_abelianFundamentalGroup : AbelianFundamentalGroupSpace ThreeSphere := by
  have : SimplyConnectedSpace ThreeSphere := threeSphere_simplyConnected
  exact simplyConnected_abelianFundamentalGroup

/-- The 3-sphere `S³` has finite fundamental group. -/
theorem threeSphere_finiteFundamentalGroup : FiniteFundamentalGroupSpace ThreeSphere := by
  have : SimplyConnectedSpace ThreeSphere := threeSphere_simplyConnected
  exact simplyConnected_finiteFundamentalGroup

/-- The 3-sphere `S³` has finitely generated fundamental group. -/
theorem threeSphere_finitelyGeneratedFundamentalGroup :
    FinitelyGeneratedFundamentalGroupSpace ThreeSphere := by
  have : SimplyConnectedSpace ThreeSphere := threeSphere_simplyConnected
  exact simplyConnected_finitelyGeneratedFundamentalGroup

/-- The 3-sphere `S³` has torsion-free fundamental group. -/
theorem threeSphere_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace ThreeSphere := by
  have : SimplyConnectedSpace ThreeSphere := threeSphere_simplyConnected
  exact simplyConnected_torsionFreeFundamentalGroup

/-- The 3-sphere `S³` is not rationally acyclic (`H₃(S³; ℚ) ≅ ℚ`). -/
theorem threeSphere_not_rationallyAcyclic : ¬RationallyAcyclicSpace ThreeSphere := by
  intro hR
  have hE : RationallyAcyclicSpace (EuclSphere 3) :=
    rationallyAcyclicSpace_of_homeomorph threeSphereHomeomorphEuclSphere3
  have : Subsingleton (SingularHomology ℚ (EuclSphere 3) 3) := hE.vanish 3 (by omega)
  have hsub : Subsingleton ℚ := (singularHomologySphere3Equiv ℚ).2.2.2.1.symm.toEquiv.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℚ) 1)

/-- The 3-sphere `S³` is not acyclic. -/
theorem threeSphere_not_acyclic : ¬AcyclicSpace ThreeSphere :=
  fun _ ↦ threeSphere_not_rationallyAcyclic acyclic_rationallyAcyclic

/-- The 3-sphere `S³` is not contractible. -/
theorem threeSphere_not_contractible : ¬ContractibleSpace ThreeSphere :=
  fun _ ↦ threeSphere_not_acyclic contractible_acyclic

/-- The 3-sphere `S³` is not aspherical. -/
theorem threeSphere_not_aspherical : ¬AsphericalSpace ThreeSphere :=
  fun _ ↦ euclSphere_not_aspherical 3 (by omega)
    (asphericalSpace_of_homeomorph threeSphereHomeomorphEuclSphere3)

/-- The 3-sphere `S³` has trivial first homology (`H₁(S³; ℤ) = 0`). -/
theorem threeSphere_trivialFirstHomology : TrivialFirstHomologySpace ThreeSphere := by
  have : TrivialFirstHomologySpace (EuclSphere 3) := ⟨(singularHomologySphere3Equiv ℤ).2.1⟩
  exact trivialFirstHomologySpace_of_homeomorph threeSphereHomeomorphEuclSphere3.symm

/-- The 3-sphere `S³` has torsion-free integral homology. -/
theorem threeSphere_torsionFreeHomology : TorsionFreeHomologySpace ThreeSphere := by
  have hE : TorsionFreeHomologySpace (EuclSphere 3) := by
    refine ⟨fun n ↦ ?_⟩
    match n with
    | 0 => exact torsionFree_of_linearEquiv_int (singularHomologySphere3Equiv ℤ).1
    | 1 => exact torsionFree_of_subsingleton (singularHomologySphere3Equiv ℤ).2.1
    | 2 => exact torsionFree_of_subsingleton (singularHomologySphere3Equiv ℤ).2.2.1
    | 3 => exact torsionFree_of_linearEquiv_int (singularHomologySphere3Equiv ℤ).2.2.2.1
    | k + 4 =>
      exact torsionFree_of_subsingleton
        ((singularHomologySphere3Equiv ℤ).2.2.2.2 (k + 4) (by omega))
  exact torsionFreeHomologySpace_of_homeomorph threeSphereHomeomorphEuclSphere3.symm

/-- The 3-sphere `S³` has finitely generated integral homology. -/
theorem threeSphere_finitelyGeneratedHomology : FinitelyGeneratedHomologySpace ThreeSphere := by
  have hE : FinitelyGeneratedHomologySpace (EuclSphere 3) := by
    refine ⟨⟨4, fun n hn ↦ (singularHomologySphere3Equiv ℤ).2.2.2.2 n hn⟩, fun n ↦ ?_⟩
    match n with
    | 0 => exact Module.Finite.equiv (singularHomologySphere3Equiv ℤ).1.symm
    | 1 => exact @module_finite_of_subsingleton ℤ _ _ _ _ (singularHomologySphere3Equiv ℤ).2.1
    | 2 => exact @module_finite_of_subsingleton ℤ _ _ _ _ (singularHomologySphere3Equiv ℤ).2.2.1
    | 3 => exact Module.Finite.equiv (singularHomologySphere3Equiv ℤ).2.2.2.1.symm
    | k + 4 =>
      exact @module_finite_of_subsingleton ℤ _ _ _ _
        ((singularHomologySphere3Equiv ℤ).2.2.2.2 (k + 4) (by omega))
  exact finitelyGeneratedHomologySpace_of_homeomorph threeSphereHomeomorphEuclSphere3.symm

/-- The 3-sphere `S³` has Euler characteristic zero (`χ(S³) = 1 - 1 = 0`). -/
theorem threeSphere_eulerCharacteristicZero : EulerCharacteristicZeroSpace ThreeSphere := by
  have hE : EulerCharacteristicZeroSpace (EuclSphere 3) := by
    refine ⟨4, fun n hn ↦ (singularHomologySphere3Equiv ℚ).2.2.2.2 n hn, fun n ↦ ?_, ?_⟩
    · match n with
      | 0 => exact Module.Finite.equiv (singularHomologySphere3Equiv ℚ).1.symm
      | 1 => exact @module_finite_of_subsingleton ℚ _ _ _ _ (singularHomologySphere3Equiv ℚ).2.1
      | 2 => exact @module_finite_of_subsingleton ℚ _ _ _ _ (singularHomologySphere3Equiv ℚ).2.2.1
      | 3 => exact Module.Finite.equiv (singularHomologySphere3Equiv ℚ).2.2.2.1.symm
      | k + 4 =>
        exact @module_finite_of_subsingleton ℚ _ _ _ _
          ((singularHomologySphere3Equiv ℚ).2.2.2.2 (k + 4) (by omega))
    · have h0 : Module.finrank ℚ (SingularHomology ℚ (EuclSphere 3) 0) = 1 := by
        rw [(singularHomologySphere3Equiv ℚ).1.finrank_eq, Module.finrank_self]
      have h1 : Module.finrank ℚ (SingularHomology ℚ (EuclSphere 3) 1) = 0 := by
        have : Subsingleton (SingularHomology ℚ (EuclSphere 3) 1) :=
          (singularHomologySphere3Equiv ℚ).2.1
        exact Module.finrank_zero_of_subsingleton
      have h2 : Module.finrank ℚ (SingularHomology ℚ (EuclSphere 3) 2) = 0 := by
        have : Subsingleton (SingularHomology ℚ (EuclSphere 3) 2) :=
          (singularHomologySphere3Equiv ℚ).2.2.1
        exact Module.finrank_zero_of_subsingleton
      have h3 : Module.finrank ℚ (SingularHomology ℚ (EuclSphere 3) 3) = 1 := by
        rw [(singularHomologySphere3Equiv ℚ).2.2.2.1.finrank_eq, Module.finrank_self]
      simp [Finset.sum_range_succ, h0, h1, h2, h3]
  exact eulerCharacteristicZeroSpace_of_homeomorph threeSphereHomeomorphEuclSphere3.symm

/-- The 3-sphere `S³` does not have covering dimension at most `1`. -/
theorem threeSphere_not_coveringDimLe_one : ¬CoveringDimLe ThreeSphere 1 := by
  intro h
  exact euclSphere_not_coveringDimLe_one 3 (by omega)
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding
      threeSphereHomeomorphEuclSphere3.symm.isClosedEmbedding h)

/-- The 3-sphere `S³` does not have dimension at most `1` (`¬DimAtMostOneSpace`). -/
theorem threeSphere_not_dimAtMostOne : ¬DimAtMostOneSpace ThreeSphere :=
  fun h ↦ threeSphere_not_coveringDimLe_one h.out

end ThreeSphereLandmarks

/-! #### 11: `RealProjectiveThreeSpace` (`ℝP³`) — all 28 study properties -/

section RealProjectiveThreeSpaceLandmarks

/-- `ℝP³` is a CW complex (one cell in each dimension `0, 1, 2, 3`). -/
theorem realProjectiveThreeSpace_cwComplexSpace : CWComplexSpace RealProjectiveThreeSpace :=
  cwComplexSpace_of_antipodalQuotient (n := 3) qRP3 continuous_qRP3 surjective_qRP3
    (fun x y ↦ by rw [qRP3_eq_iff, Subtype.ext_iff])

/-- `ℝP³` is compact. -/
theorem realProjectiveThreeSpace_compactSpace : CompactSpace RealProjectiveThreeSpace :=
  inferInstance

/-- `ℝP³` is locally compact. -/
theorem realProjectiveThreeSpace_locallyCompactSpace :
    LocallyCompactSpace RealProjectiveThreeSpace := by
  have : CWComplexSpace RealProjectiveThreeSpace := realProjectiveThreeSpace_cwComplexSpace
  exact cw_compact_locallyCompact

/-- `ℝP³` is separable. -/
theorem realProjectiveThreeSpace_separableSpace : SeparableSpace RealProjectiveThreeSpace := by
  have : CWComplexSpace RealProjectiveThreeSpace := realProjectiveThreeSpace_cwComplexSpace
  exact cw_compact_separable

/-- `ℝP³` is path-connected. -/
theorem realProjectiveThreeSpace_pathConnectedSpace :
    PathConnectedSpace RealProjectiveThreeSpace := by
  have : PathConnectedSpace ThreeSphere := threeSphere_pathConnectedSpace
  exact QuotientGroup.mk_surjective.pathConnectedSpace continuous_quotient_mk'

/-- `ℝP³` is connected. -/
theorem realProjectiveThreeSpace_connectedSpace : ConnectedSpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pathConnectedSpace.connectedSpace

/-- `ℝP³` is preconnected. -/
theorem realProjectiveThreeSpace_preconnectedSpace : PreconnectedSpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_connectedSpace.toPreconnectedSpace

/-- `ℝP³` is nontrivial (the quaternion `i` is neither `1` nor `-1`). -/
theorem realProjectiveThreeSpace_nontrivial : Nontrivial RealProjectiveThreeSpace := by
  let qi : ThreeSphere := ⟨⟨0, 1, 0, 0⟩, by
    rw [mem_sphere_zero_iff_norm,
      ← LinearIsometryEquiv.norm_map Quaternion.linearIsometryEquivTuple]
    have hval :
        Quaternion.linearIsometryEquivTuple (⟨0, 1, 0, 0⟩ : Quaternion ℝ) = !₂[0, 1, 0, 0] :=
      rfl
    have hsq : ‖Quaternion.linearIsometryEquivTuple (⟨0, 1, 0, 0⟩ : Quaternion ℝ)‖ ^ 2 = 1 := by
      rw [hval, PiLp.norm_sq_eq_of_L2, Fin.sum_univ_four]
      simp
    nlinarith [norm_nonneg (Quaternion.linearIsometryEquivTuple (⟨0, 1, 0, 0⟩ : Quaternion ℝ))]⟩
  refine ⟨⟨threeSphereToRP3 1, threeSphereToRP3 qi, fun h ↦ ?_⟩⟩
  rcases (threeSphereToRP3_eq_iff 1 qi).mp h with h1 | h2
  · have := congrArg (fun q : ThreeSphere ↦ q.val.re) h1; norm_num [qi] at this
  · have := congrArg (fun q : Quaternion ℝ ↦ q.re) h2; norm_num [qi] at this

/-- `ℝP³` is not a subsingleton. -/
theorem realProjectiveThreeSpace_not_subsingleton : ¬Subsingleton RealProjectiveThreeSpace :=
  have := realProjectiveThreeSpace_nontrivial; not_subsingleton RealProjectiveThreeSpace

/-- `ℝP³` admits a topological group structure (`SO(3) ≅ S³ / {±1}`). -/
theorem realProjectiveThreeSpace_admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure RealProjectiveThreeSpace :=
  topologicalGroup_admitsTopologicalGroupStructure RealProjectiveThreeSpace

/-- `ℝP³` is homogeneous. -/
theorem realProjectiveThreeSpace_homogeneous : HomogeneousSpace RealProjectiveThreeSpace :=
  topologicalGroup_homogeneous RealProjectiveThreeSpace

/-- `ℝP³` is finite-dimensional. -/
theorem realProjectiveThreeSpace_finiteDimensional :
    FiniteDimensionalSpace RealProjectiveThreeSpace := by
  have : CWComplexSpace RealProjectiveThreeSpace := realProjectiveThreeSpace_cwComplexSpace
  exact cw_compact_finiteDimensional

/-- `ℝP³` is strongly locally homogeneous. -/
theorem realProjectiveThreeSpace_stronglyLocallyHomogeneous :
    StronglyLocallyHomogeneousSpace RealProjectiveThreeSpace := by
  have : CWComplexSpace RealProjectiveThreeSpace := realProjectiveThreeSpace_cwComplexSpace
  have : FiniteDimensionalSpace RealProjectiveThreeSpace :=
    realProjectiveThreeSpace_finiteDimensional
  have : HomogeneousSpace RealProjectiveThreeSpace := realProjectiveThreeSpace_homogeneous
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The compact-open topology turns `Homeo(ℝP³)` into a topological group. -/
theorem realProjectiveThreeSpace_compactOpenHomeoGroup :
    CompactOpenHomeoGroup RealProjectiveThreeSpace := by
  have : CWComplexSpace RealProjectiveThreeSpace := realProjectiveThreeSpace_cwComplexSpace
  have : LocallyCompactSpace RealProjectiveThreeSpace :=
    realProjectiveThreeSpace_locallyCompactSpace
  exact cw_locallyCompact_compactOpenHomeoGroup

/-- `ℝP³` has finitely many homeomorphism orbits. -/
theorem realProjectiveThreeSpace_finitelyManyOrbits :
    FinitelyManyOrbitsSpace RealProjectiveThreeSpace := by
  have : HomogeneousSpace RealProjectiveThreeSpace := realProjectiveThreeSpace_homogeneous
  exact homogeneous_finitelyManyOrbits RealProjectiveThreeSpace

/-- `ℝP³` is not rigid. -/
theorem realProjectiveThreeSpace_not_rigid : ¬RigidSpace RealProjectiveThreeSpace := by
  have : Nontrivial RealProjectiveThreeSpace := realProjectiveThreeSpace_nontrivial
  exact topologicalGroup_not_rigid RealProjectiveThreeSpace

/-- `ℝP³` does not have the fixed point property. -/
theorem realProjectiveThreeSpace_not_fixedPointProperty :
    ¬FixedPointProperty RealProjectiveThreeSpace := by
  have : Nontrivial RealProjectiveThreeSpace := realProjectiveThreeSpace_nontrivial
  exact topologicalGroup_not_fixedPointProperty RealProjectiveThreeSpace

/-- `ℝP³` does not have the homeomorphism fixed point property. -/
theorem realProjectiveThreeSpace_not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty RealProjectiveThreeSpace := by
  have : Nontrivial RealProjectiveThreeSpace := realProjectiveThreeSpace_nontrivial
  exact topologicalGroup_not_homeomorphismFixedPointProperty RealProjectiveThreeSpace

/-- `ℝP³` admits an H-space structure. -/
theorem realProjectiveThreeSpace_admitsHSpaceStructure :
    AdmitsHSpaceStructure RealProjectiveThreeSpace := by
  have : AdmitsTopologicalGroupStructure RealProjectiveThreeSpace :=
    realProjectiveThreeSpace_admitsTopologicalGroupStructure
  exact admitsTopologicalGroupStructure_admitsHSpaceStructure

/-- The fundamental group of `ℝP³` at every basepoint is isomorphic to `ℤ/2ℤ`. -/
theorem realProjectiveThreeSpace_fundamentalGroupMulEquiv (x : RealProjectiveThreeSpace) :
    Nonempty (FundamentalGroup RealProjectiveThreeSpace x ≃* Multiplicative (ZMod 2)) := by
  have : SimplyConnectedSpace ThreeSphere := threeSphere_simplyConnected
  obtain ⟨e, he⟩ := QuotientGroup.mk_surjective x
  let eOp : (antipodalSubgroup.op)ᵐᵒᵖ ≃* antipodalSubgroup :=
    { toFun := fun g ↦ ⟨(MulOpposite.unop g).val.unop, (MulOpposite.unop g).property⟩
      invFun := fun g ↦ MulOpposite.op ⟨MulOpposite.op g.val, g.property⟩
      left_inv := fun g ↦ by cases g; rfl
      right_inv := fun g ↦ rfl
      map_mul' := fun _ _ ↦ rfl }
  exact ⟨(isQuotientCoveringMap_threeSphereToRP3.fundamentalGroupEquiv
    (x := x) ⟨e, he⟩).trans (eOp.trans antipodalSubgroupMulEquiv)⟩

private lemma realProjectiveThreeSpace_pi1_bundle :
    ¬SimplyConnectedSpace RealProjectiveThreeSpace ∧
    AbelianFundamentalGroupSpace RealProjectiveThreeSpace ∧
    FiniteFundamentalGroupSpace RealProjectiveThreeSpace ∧
    FinitelyGeneratedFundamentalGroupSpace RealProjectiveThreeSpace ∧
    ¬TorsionFreeFundamentalGroupSpace RealProjectiveThreeSpace ∧
    ¬TrivialFirstHomologySpace RealProjectiveThreeSpace ∧
    ¬TorsionFreeHomologySpace RealProjectiveThreeSpace ∧
    ¬AcyclicSpace RealProjectiveThreeSpace :=
  have : PathConnectedSpace RealProjectiveThreeSpace := realProjectiveThreeSpace_pathConnectedSpace
  pi1_zmod2_properties realProjectiveThreeSpace_fundamentalGroupMulEquiv

/-- `ℝP³` is not simply connected. -/
theorem realProjectiveThreeSpace_not_simplyConnected :
    ¬SimplyConnectedSpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pi1_bundle.1

/-- `ℝP³` has abelian fundamental group (`π₁(ℝP³) ≅ ℤ/2ℤ`). -/
theorem realProjectiveThreeSpace_abelianFundamentalGroup :
    AbelianFundamentalGroupSpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pi1_bundle.2.1

/-- `ℝP³` has finite fundamental group (`π₁(ℝP³) ≅ ℤ/2ℤ`). -/
theorem realProjectiveThreeSpace_finiteFundamentalGroup :
    FiniteFundamentalGroupSpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pi1_bundle.2.2.1

/-- `ℝP³` has finitely generated fundamental group (`π₁(ℝP³) ≅ ℤ/2ℤ`). -/
theorem realProjectiveThreeSpace_finitelyGeneratedFundamentalGroup :
    FinitelyGeneratedFundamentalGroupSpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pi1_bundle.2.2.2.1

/-- `ℝP³` does not have torsion-free fundamental group (`π₁(ℝP³) ≅ ℤ/2ℤ`). -/
theorem realProjectiveThreeSpace_not_torsionFreeFundamentalGroup :
    ¬TorsionFreeFundamentalGroupSpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pi1_bundle.2.2.2.2.1

/-- `ℝP³` does not have trivial first homology (`H₁(ℝP³; ℤ) ≅ ℤ/2ℤ`). -/
theorem realProjectiveThreeSpace_not_trivialFirstHomology :
    ¬TrivialFirstHomologySpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pi1_bundle.2.2.2.2.2.1

/-- `ℝP³` does not have torsion-free integral homology (`H₁(ℝP³; ℤ) ≅ ℤ/2ℤ`). -/
theorem realProjectiveThreeSpace_not_torsionFreeHomology :
    ¬TorsionFreeHomologySpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pi1_bundle.2.2.2.2.2.2.1

/-- `ℝP³` is not acyclic. -/
theorem realProjectiveThreeSpace_not_acyclic : ¬AcyclicSpace RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_pi1_bundle.2.2.2.2.2.2.2

/-- `ℝP³` is not contractible. -/
theorem realProjectiveThreeSpace_not_contractible : ¬ContractibleSpace RealProjectiveThreeSpace :=
  fun _ ↦ realProjectiveThreeSpace_not_simplyConnected contractible_simplyConnected

/-- `ℝP³` is not aspherical (covered by `S³`, which is not aspherical). -/
theorem realProjectiveThreeSpace_not_aspherical : ¬AsphericalSpace RealProjectiveThreeSpace :=
  fun _ ↦ threeSphere_not_aspherical
    (aspherical_of_isCoveringMap_aspherical isCoveringMap_threeSphereToRP3)

/-- `ℝP³` does not have covering dimension at most `1`. -/
theorem realProjectiveThreeSpace_not_coveringDimLe_one :
    ¬CoveringDimLe RealProjectiveThreeSpace 1 :=
  not_coveringDimLe_one_of_antipodalQuotient (n := 3) (by omega) qRP3 continuous_qRP3
    surjective_qRP3 (fun x y ↦ by rw [qRP3_eq_iff, Subtype.ext_iff])

/-- `ℝP³` does not have dimension at most `1` (`¬DimAtMostOneSpace`). -/
theorem realProjectiveThreeSpace_not_dimAtMostOne :
    ¬DimAtMostOneSpace RealProjectiveThreeSpace :=
  fun h ↦ realProjectiveThreeSpace_not_coveringDimLe_one h.out

end RealProjectiveThreeSpaceLandmarks

/-! #### 12: `RealProjectivePlane` (`ℝP²`) -/

section RealProjectivePlaneLandmarks

/-- `ℝP²` is a CW complex (one 0-cell, one 1-cell, one 2-cell). -/
theorem realProjectivePlane_cwComplexSpace : CWComplexSpace RealProjectivePlane :=
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  cwComplexSpace_of_antipodalQuotient (n := 2) RealProjectivePlane.ofSphere
    RealProjectivePlane.continuous_ofSphere RealProjectivePlane.surjective_ofSphere
    RealProjectivePlane.ofSphere_eq_iff

/-- The fundamental group of `ℝP²` at every basepoint is isomorphic to `ℤ/2ℤ`. -/
theorem realProjectivePlane_fundamentalGroupMulEquiv (x : RealProjectivePlane) :
    Nonempty (FundamentalGroup RealProjectivePlane x ≃* Multiplicative (ZMod 2)) := by
  let : MulAction (Multiplicative (ZMod 2)) (EuclSphere 2) := antipodalAction 2
  have : SimplyConnectedSpace (EuclSphere 2) := sphere_simplyConnected
  obtain ⟨e, he⟩ := RealProjectivePlane.surjective_ofSphere x
  exact ⟨(@IsQuotientCoveringMap.fundamentalGroupEquiv (EuclSphere 2) RealProjectivePlane _ _
    RealProjectivePlane.ofSphere (Multiplicative (ZMod 2)) _ (antipodalAction 2)
    isQuotientCoveringMap_ofSphere x ⟨e, he⟩ this).trans MulOpposite.opMulEquiv.symm⟩

private lemma realProjectivePlane_pi1_bundle :
    ¬SimplyConnectedSpace RealProjectivePlane ∧
    AbelianFundamentalGroupSpace RealProjectivePlane ∧
    FiniteFundamentalGroupSpace RealProjectivePlane ∧
    FinitelyGeneratedFundamentalGroupSpace RealProjectivePlane ∧
    ¬TorsionFreeFundamentalGroupSpace RealProjectivePlane ∧
    ¬TrivialFirstHomologySpace RealProjectivePlane ∧
    ¬TorsionFreeHomologySpace RealProjectivePlane ∧
    ¬AcyclicSpace RealProjectivePlane :=
  have : PathConnectedSpace RealProjectivePlane :=
    ⟨RealProjectivePlane.nonempty, RealProjectivePlane.pathPreconnectedSpace.joined⟩
  pi1_zmod2_properties realProjectivePlane_fundamentalGroupMulEquiv

/-- `ℝP²` is not simply connected. -/
theorem realProjectivePlane_not_simplyConnected : ¬SimplyConnectedSpace RealProjectivePlane :=
  realProjectivePlane_pi1_bundle.1

/-- `ℝP²` has abelian fundamental group (`π₁(ℝP²) ≅ ℤ/2ℤ`). -/
theorem realProjectivePlane_abelianFundamentalGroup :
    AbelianFundamentalGroupSpace RealProjectivePlane :=
  realProjectivePlane_pi1_bundle.2.1

/-- `ℝP²` has finite fundamental group (`π₁(ℝP²) ≅ ℤ/2ℤ`). -/
theorem realProjectivePlane_finiteFundamentalGroup :
    FiniteFundamentalGroupSpace RealProjectivePlane :=
  realProjectivePlane_pi1_bundle.2.2.1

/-- `ℝP²` has finitely generated fundamental group (`π₁(ℝP²) ≅ ℤ/2ℤ`). -/
theorem realProjectivePlane_finitelyGeneratedFundamentalGroup :
    FinitelyGeneratedFundamentalGroupSpace RealProjectivePlane :=
  realProjectivePlane_pi1_bundle.2.2.2.1

/-- `ℝP²` does not have torsion-free fundamental group (`π₁(ℝP²) ≅ ℤ/2ℤ`). -/
theorem realProjectivePlane_not_torsionFreeFundamentalGroup :
    ¬TorsionFreeFundamentalGroupSpace RealProjectivePlane :=
  realProjectivePlane_pi1_bundle.2.2.2.2.1

/-- `ℝP²` does not have trivial first homology (`H₁(ℝP²; ℤ) ≅ ℤ/2ℤ`). -/
theorem realProjectivePlane_not_trivialFirstHomology :
    ¬TrivialFirstHomologySpace RealProjectivePlane :=
  realProjectivePlane_pi1_bundle.2.2.2.2.2.1

/-- `ℝP²` does not have torsion-free integral homology (`H₁(ℝP²; ℤ) ≅ ℤ/2ℤ`). -/
theorem realProjectivePlane_not_torsionFreeHomology :
    ¬TorsionFreeHomologySpace RealProjectivePlane :=
  realProjectivePlane_pi1_bundle.2.2.2.2.2.2.1

/-- `ℝP²` is not acyclic. -/
theorem realProjectivePlane_not_acyclic : ¬AcyclicSpace RealProjectivePlane :=
  realProjectivePlane_pi1_bundle.2.2.2.2.2.2.2

/-- `ℝP²` is not aspherical (covered by `S²`, which is not aspherical). -/
theorem realProjectivePlane_not_aspherical : ¬AsphericalSpace RealProjectivePlane :=
  fun _ ↦ sphere_not_aspherical
    (aspherical_of_isCoveringMap_aspherical isCoveringMap_ofSphere)

/-- `ℝP²` does not have Euler characteristic zero (`χ(ℝP²) = 1 ≠ 0`, since `ℝP²` is rationally
acyclic). -/
theorem realProjectivePlane_not_eulerCharacteristicZero :
    ¬EulerCharacteristicZeroSpace RealProjectivePlane := by
  have : RationallyAcyclicSpace RealProjectivePlane := realProjectivePlane_rationallyAcyclic
  exact rationallyAcyclic_not_eulerCharacteristicZero

/-- `ℝP²` does not have covering dimension at most `1`. -/
theorem realProjectivePlane_not_coveringDimLe_one : ¬CoveringDimLe RealProjectivePlane 1 :=
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  not_coveringDimLe_one_of_antipodalQuotient (n := 2) le_rfl RealProjectivePlane.ofSphere
    RealProjectivePlane.continuous_ofSphere RealProjectivePlane.surjective_ofSphere
    RealProjectivePlane.ofSphere_eq_iff

/-- `ℝP²` does not have dimension at most `1` (`¬DimAtMostOneSpace`). -/
theorem realProjectivePlane_not_dimAtMostOne : ¬DimAtMostOneSpace RealProjectivePlane :=
  fun h ↦ realProjectivePlane_not_coveringDimLe_one h.out

/-- `ℝP²` is homogeneous. -/
theorem realProjectivePlane_homogeneous : HomogeneousSpace RealProjectivePlane :=
  PolishSpaces.realProjectivePlane_homogeneous

/-- `ℝP²` is strongly locally homogeneous. -/
theorem realProjectivePlane_stronglyLocallyHomogeneous :
    StronglyLocallyHomogeneousSpace RealProjectivePlane := by
  have : CWComplexSpace RealProjectivePlane := realProjectivePlane_cwComplexSpace
  have : FiniteDimensionalSpace RealProjectivePlane :=
    PolishSpaces.realProjectivePlane_finiteDimensional
  have : HomogeneousSpace RealProjectivePlane := realProjectivePlane_homogeneous
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

end RealProjectivePlaneLandmarks


end TopologyByExample.CWManifolds
