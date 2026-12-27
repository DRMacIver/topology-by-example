/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlaneTripleHomotopy
public import TopologyByExample.Theorems.RealVectorSubspaces
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Theorems.EulerCorrection
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Ordered triples in the plane

This is a connected open six-manifold. Factoring off translation and positive
dilation gives the product of the twice-punctured plane and a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

/-- The space of ordered triples of distinct points of the complex plane. -/
abbrev OrderedPlaneTriples := PlaneTriples.Space

namespace OrderedPlaneTriples

open CWComplexes PlaneTriples

/-- An explicit configuration exists. -/
theorem nonempty : Nonempty OrderedPlaneTriples :=
  ⟨coordinates.symm ((TwoPunctures.base, 1), (0, 0))⟩

/-- The configuration space is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace OrderedPlaneTriples := by
  have := TwoPunctures.pathConnectedSpace
  exact coordinates.symm.surjective.pathConnectedSpace coordinates.symm.continuous

/-- This is a manifold without boundary, since the diagonals are closed. -/
theorem manifold : LocalModels.Manifold false OrderedPlaneTriples :=
  LocalModels.manifold_of_isOpen_normed isOpen_region

/-- The six real coordinates give a Euclidean embedding. -/
theorem embeds : EuclideanEmbeddable OrderedPlaneTriples :=
  EuclideanEmbeddable.subspace_of_finiteDimensional

/-- Translation gives an unbounded coordinate. -/
theorem not_compactSpace : ¬ CompactSpace OrderedPlaneTriples := by
  intro h
  have hs : Function.Surjective (fun x ↦ (coordinates x).2.2) :=
    fun z ↦ ⟨coordinates.symm ((TwoPunctures.base, 1), (0, z)), by simp⟩
  have hc := isCompact_range coordinates.continuous.snd.snd
  rw [hs.range_eq] at hc
  exact noncompact_univ ℂ hc

/-- The pure braid group on three points is nonabelian. -/
theorem not_abelianFundamentalGroupSpace : ¬ AbelianFundamentalGroupSpace OrderedPlaneTriples := by
  have := TwicePuncturedPlane.nonempty
  intro h
  have hp := (abelianFundamentalGroupSpace_iff_of_homotopyEquiv homotopyEquiv).mp h
  exact TwicePuncturedPlane.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp hp).1

/-- The fundamental group is finitely generated. -/
theorem finitelyGeneratedFundamentalGroupSpace :
    FinitelyGeneratedFundamentalGroupSpace OrderedPlaneTriples := by
  have := TwicePuncturedPlane.nonempty
  have hf : FinitelyGeneratedFundamentalGroupSpace (TwoPunctures.Space × Circle) :=
    prod_finitelyGeneratedFundamentalGroup_iff.mpr
      ⟨TwicePuncturedPlane.finitelyGeneratedFundamentalGroupSpace,
        CWManifolds.circle_finitelyGeneratedFundamentalGroup⟩
  refine ⟨fun x ↦ ?_⟩
  have := hf.out (homotopyEquiv x)
  let f := (homotopyEquivFundamentalGroupMulEquiv homotopyEquiv x).symm
  exact Group.fg_of_surjective (f := f.toMonoidHom) f.surjective

/-- Neither factor of the pure braid group has torsion. -/
theorem torsionFreeFundamentalGroupSpace :
    TorsionFreeFundamentalGroupSpace OrderedPlaneTriples := by
  have := TwicePuncturedPlane.nonempty
  exact (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv homotopyEquiv).mpr
    (prod_torsionFreeFundamentalGroup_iff.mpr ⟨TwicePuncturedPlane.torsionFreeFundamentalGroupSpace,
      CWManifolds.circle_torsionFreeFundamentalGroup⟩)

/-- This configuration space is aspherical. -/
theorem asphericalSpace : AsphericalSpace OrderedPlaneTriples := by
  have := TwicePuncturedPlane.nonempty
  exact (asphericalSpace_iff_of_homotopyEquiv homotopyEquiv).mpr
    (prod_aspherical_iff.mpr ⟨TwicePuncturedPlane.asphericalSpace, CWManifolds.circle_aspherical⟩)

/-- All integral homology groups are torsion-free. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace OrderedPlaneTriples := by
  have := TwoPunctures.pathConnectedSpace
  have := TwicePuncturedPlane.torsionFreeHomologySpace
  exact (torsionFreeHomologySpace_iff_of_homotopyEquiv circleFirst).mpr
    (circleProd_torsionFreeHomology _)

/-- All integral homology groups are finitely generated, in bounded degrees. -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace OrderedPlaneTriples := by
  have := TwoPunctures.pathConnectedSpace
  have := TwicePuncturedPlane.finitelyGeneratedHomologySpace
  exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv circleFirst).mpr
    (circleProd_finitelyGeneratedHomology _)

/-- The circle product gives Euler characteristic zero. -/
theorem eulerCharacteristicZeroSpace : EulerCharacteristicZeroSpace OrderedPlaneTriples := by
  have := TwoPunctures.pathConnectedSpace
  have hf := IndependentProjection.finiteRationalHomology_of_fg
    TwicePuncturedPlane.finitelyGeneratedHomologySpace
  exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv circleFirst).mpr
    (circleProd_eulerCharacteristicZero _ (N := 2)
      (fun _ hn ↦ TwicePuncturedPlane.higherHomology ℚ hn) hf.2)

/-- The first and second Betti numbers are three and two. -/
theorem betti :
    Module.finrank ℚ (SingularHomology ℚ OrderedPlaneTriples 1) = 3 ∧
    Module.finrank ℚ (SingularHomology ℚ OrderedPlaneTriples 2) = 2 := by
  have := TwoPunctures.pathConnectedSpace
  have hf := IndependentProjection.finiteRationalHomology_of_fg
    TwicePuncturedPlane.finitelyGeneratedHomologySpace
  have hfin (n : ℕ) : Module.Finite ℚ (SingularHomology ℚ TwoPunctures.Space n) := hf.2 n
  have := TwicePuncturedPlane.higherHomology ℚ (show 2 ≤ 2 from le_rfl)
  constructor
  · rw [(homology ℚ 0).finrank_eq, Module.finrank_prod, TwicePuncturedPlane.firstBetti,
      (pathConnectedSingularHomologyZeroEquiv ℚ).finrank_eq, Module.finrank_self]
  rw [(homology ℚ 1).finrank_eq, Module.finrank_prod, TwicePuncturedPlane.firstBetti,
    Module.finrank_zero_of_subsingleton, zero_add]

/-- All higher homology vanishes. -/
theorem higherHomology (R : Type) [CommRing R] {n : ℕ} (hn : 3 ≤ n) :
    Subsingleton (SingularHomology R OrderedPlaneTriples n) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  have := TwicePuncturedPlane.higherHomology R (show 2 ≤ n + 1 by omega)
  have := TwicePuncturedPlane.higherHomology R (show 2 ≤ n by omega)
  exact (homology R n).toEquiv.subsingleton

end OrderedPlaneTriples

end TopologyByExample
