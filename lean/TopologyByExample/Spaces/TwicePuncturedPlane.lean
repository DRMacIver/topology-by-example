/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.TwoPunctureHomotopy
public import TopologyByExample.Theorems.PlaneTopology.ComplexSubspaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.InteriorEmbeddings
import TopologyByExample.Theorems.PuncturedPlane
import TopologyByExample.Theorems.SparseTwin031

/-!
# The twice-punctured plane

Removing zero and minus one gives a connected plane domain. The strong deformation
to tangent circles computes its groups and distinguishes it from a punctured plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample

/-- The complex plane with zero and minus one removed. -/
abbrev TwicePuncturedPlane := TwoPunctures.Space

namespace TwicePuncturedPlane

/-- The region contains one. -/
theorem nonempty : Nonempty TwicePuncturedPlane := ⟨TwoPunctures.base⟩

/-- The deformation retract is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace TwicePuncturedPlane :=
  TwoPunctures.pathConnectedSpace

/-- The inherited topology is that of an open surface. -/
theorem manifold : LocalModels.Manifold false TwicePuncturedPlane :=
  LocalModels.manifold_of_isOpen_complex TwoPunctures.isOpen_region

/-- The inclusion gives a Euclidean embedding. -/
theorem embeds : EuclideanEmbeddable TwicePuncturedPlane := EuclideanEmbeddable.complex_subspace

/-- Open squares obstruct dimension at most one. -/
theorem not_dimAtMostOneSpace : ¬ DimAtMostOneSpace TwicePuncturedPlane :=
  not_dimAtMostOneSpace_of_nonempty_interior (by
    rw [TwoPunctures.isOpen_region.interior_eq]
    exact ⟨_, TwoPunctures.base.property⟩)

/-- The region contains the entire positive real ray. -/
theorem not_compactSpace : ¬ CompactSpace TwicePuncturedPlane := by
  intro h
  have hc : IsCompact TwoPunctures.region := isCompact_iff_compactSpace.mpr h
  obtain ⟨b, hb⟩ := isBounded_iff_forall_norm_le.mp hc.isBounded
  let t := |b| + 1
  have ht : 0 < t := by unfold t; positivity
  have hh := hb (t : ℂ) (TwoPunctures.mem_of_re_pos ht)
  rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos ht] at hh
  unfold t at hh
  linarith [le_abs_self b]

/-- The plane's local homeomorphisms supported in small sets restrict to the region. -/
theorem stronglyLocallyHomogeneousSpace : StronglyLocallyHomogeneousSpace TwicePuncturedPlane := by
  have := (Homeomorph.stronglyLocallyHomogeneousSpace_iff
    Complex.equivRealProdCLM.toHomeomorph).mpr HomeoGroups.plane_slh
  exact HomeoGroups.slh_open TwoPunctures.isOpen_region

open CWComplexes

/-- The two petals give free generators at every base point. -/
def fundamentalGroupEquiv (x : TwicePuncturedPlane) :
    FundamentalGroup TwicePuncturedPlane x ≃* FreeGroup Bool :=
  (homotopyEquivFundamentalGroupMulEquiv TwoPunctures.homotopyEquiv x).trans
    (Bouquet.fundamentalGroupMulEquivAt _)

/-- The integral first homology is free abelian of rank two. -/
def firstHomologyEquiv : SingularHomology ℤ TwicePuncturedPlane 1 ≃ₗ[ℤ] (Bool →₀ ℤ) :=
  (homotopyEquivSingularHomologyEquiv ℤ TwoPunctures.homotopyEquiv 1).trans
    Bouquet.singularHomologyOneIntEquiv

/-- The first Betti number is two. -/
theorem firstBetti : Module.finrank ℚ (SingularHomology ℚ TwicePuncturedPlane 1) = 2 :=
  (homotopyEquivSingularHomologyEquiv ℚ TwoPunctures.homotopyEquiv 1).finrank_eq.trans
    Bouquet.finrank_singularHomology_rat_one_figureEight

/-- The higher homology groups vanish with any commutative coefficients. -/
theorem higherHomology (R : Type) [CommRing R] {n : ℕ} (hn : 2 ≤ n) :
    Subsingleton (SingularHomology R TwicePuncturedPlane n) := by
  have := Bouquet.singularHomology_ge_two_subsingleton (ι := Bool) R hn
  exact (homotopyEquivSingularHomologyEquiv R TwoPunctures.homotopyEquiv n).toEquiv.subsingleton

/-- The two generators do not commute. -/
theorem not_abelianFundamentalGroupSpace : ¬ AbelianFundamentalGroupSpace TwicePuncturedPlane :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv TwoPunctures.homotopyEquiv).mp h)

/-- The fundamental group has a finite generating set. -/
theorem finitelyGeneratedFundamentalGroupSpace :
    FinitelyGeneratedFundamentalGroupSpace TwicePuncturedPlane := by
  refine ⟨fun x ↦ ?_⟩
  have := FigureEight.finitelyGeneratedFundamentalGroupSpace.out (TwoPunctures.homotopyEquiv x)
  let f := (homotopyEquivFundamentalGroupMulEquiv TwoPunctures.homotopyEquiv x).symm
  exact Group.fg_of_surjective (f := f.toMonoidHom) f.surjective

/-- The fundamental group has no torsion. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace TwicePuncturedPlane :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv TwoPunctures.homotopyEquiv).mpr
    FigureEight.torsionFreeFundamentalGroupSpace

/-- There are no higher homotopy groups. -/
theorem asphericalSpace : AsphericalSpace TwicePuncturedPlane :=
  (asphericalSpace_iff_of_homotopyEquiv TwoPunctures.homotopyEquiv).mpr FigureEight.asphericalSpace

/-- Homology is finitely generated and bounded. -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace TwicePuncturedPlane :=
  (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv TwoPunctures.homotopyEquiv).mpr
    FigureEight.finitelyGeneratedHomologySpace

/-- All integral homology groups are torsion-free. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace TwicePuncturedPlane :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv TwoPunctures.homotopyEquiv).mpr
    FigureEight.torsionFreeHomologySpace

/-- The Euler characteristic is nonzero. -/
theorem not_eulerCharacteristicZeroSpace : ¬ EulerCharacteristicZeroSpace TwicePuncturedPlane :=
  fun h ↦ FigureEight.not_eulerCharacteristicZeroSpace
    ((eulerCharacteristicZeroSpace_iff_of_homotopyEquiv TwoPunctures.homotopyEquiv).mp h)

end TwicePuncturedPlane

end TopologyByExample
