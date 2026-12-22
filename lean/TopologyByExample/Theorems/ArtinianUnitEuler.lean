/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianUnit
public import TopologyByExample.Theorems.ProjectionEuler
public import TopologyByExample.Theorems.FiniteComponentHomology
import TopologyByExample.Slices.FiniteT0.BundlePart01
import TopologyByExample.Theorems.ArtinianCoversBase
import TopologyByExample.Theorems.AsphericalBettiNumbers
import TopologyByExample.Theorems.AveragedCones
import all TopologyByExample.Theorems.DispersionHomotopy
import all TopologyByExample.Theorems.FiniteComponentHomology
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.LeafBundle001
import all TopologyByExample.Theorems.PathComponentTorsion

/-!
# Euler characteristic zero in the presence of an H-space component

An aspherical space with finitely generated abelian fundamental groups
has Euler characteristic zero precisely when it has finitely many path
components and each fundamental group is infinite. The weakly contractible
component of an Artinian H-space therefore obstructs vanishing.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set CategoryTheory

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

namespace IndependentProjection

/-- A degreewise rational homology isomorphism suffices to transport Euler characteristic. -/
theorem HasEuler.of_equiv {z : ℤ} (h : HasEuler X z)
    (e : ∀ n, SingularHomology ℚ Y n ≃ₗ[ℚ] SingularHomology ℚ X n) : HasEuler Y z := by
  obtain ⟨N, hn, hf, hz⟩ := h
  refine ⟨N, fun n hi ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hn n hi
    exact (e n).toEquiv.subsingleton
  · have := hf n
    exact Module.Finite.equiv (e n).symm
  · exact (Finset.sum_congr rfl (fun n _ ↦ by rw [(e n).finrank_eq])).trans hz

/-- Splitting off a path component preserves Euler characteristic even if it is not open. -/
theorem HasEuler.split {z : ℤ} (h : HasEuler X z) (x : X) :
    ∃ a b, HasEuler (pathComponent x) a ∧ HasEuler ((pathComponent x)ᶜ : Set X) b ∧ a + b = z :=
  sum_hasEuler_iff.mp (h.of_equiv fun n ↦ (BiconnectedSpace.sumIso x ℚ n).toLinearEquiv)

/-- An empty space has Euler characteristic zero. -/
theorem hasEuler_of_empty [IsEmpty X] : HasEuler X 0 := by
  refine ⟨0, fun n _ ↦ CWComplexes.isEmpty_singularHomology_subsingleton ℚ n,
    fun n ↦ ?_, by rw [Finset.range_zero, Finset.sum_empty]⟩
  have := CWComplexes.isEmpty_singularHomology_subsingleton (X := X) ℚ n
  exact Module.Finite.of_surjective (0 : ℚ →ₗ[ℚ] SingularHomology ℚ X n)
    (fun _ ↦ ⟨0, Subsingleton.elim _ _⟩)

open FiniteComponentRange

private def Nonnegative (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ z, HasEuler X z → 0 ≤ z

private theorem nonnegative_of_components (h : ∀ x : X, Nonnegative (pathComponent x)) :
    Nonnegative X := by
  intro z hz
  have hfin := hz.choose_spec.2.1
  suffices Nonnegative X from this z hz
  refine of_components Nonnegative (fun _ _ _ _ he ↦ (he.unique hasEuler_of_empty).ge) ?_ ?_
    (finite_of_finiteH0 ℚ (hfin 0)) h
  · intro Y Z _ _ e hy a ha
    exact hy a (ha.of_equiv (Homeomorph.singularHomologyEquiv ℚ e))
  · intro Y _ y hl hr a ha
    obtain ⟨b, c, hb, hc, rfl⟩ := ha.split y
    exact add_nonneg (hl b hb) (hr c hc)

private theorem zero_of_components (hf : Finite (ZerothHomotopy X))
    (h : ∀ x : X, HasEuler (pathComponent x) 0) : HasEuler X 0 := by
  refine of_components (fun Y _ ↦ HasEuler Y 0) (fun _ _ _ ↦ hasEuler_of_empty) ?_ ?_ hf h
  · intro Y Z _ _ e hy
    exact hy.of_equiv (Homeomorph.singularHomologyEquiv ℚ e.symm)
  · intro Y _ y hl hr
    have hs := hl.sum hr
    rw [add_zero] at hs
    exact hs.of_equiv (fun n ↦ (BiconnectedSpace.sumIso y ℚ n).toLinearEquiv.symm)

private theorem nonnegative_component [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] (x : X) : Nonnegative (pathComponent x) := by
  have := asphericalSpace_pathComponent x
  have := abelianFundamentalGroupSpace_pathComponent x
  have := fgFundamentalGroupSpace_pathComponent x
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  intro z hz
  by_cases hf : FiniteFundamentalGroupSpace (pathComponent x)
  · have he : HasEuler (pathComponent x) 1 := by
      refine ⟨1, ?_, hz.choose_spec.2.1, ?_⟩
      · rintro (_ | n) hn
        · exact (Nat.not_succ_le_zero _ hn).elim
        exact AveragedCones.vanishing n
      · rw [Finset.sum_range_one, pow_zero, one_mul,
          (CWComplexes.pathConnectedSingularHomologyZeroEquiv
            (X := pathComponent x) ℚ).finrank_eq, Module.finrank_self, Nat.cast_one]
    exact (hz.unique he).symm ▸ zero_le_one
  exact (hz.unique (hasEuler_zero_iff.mpr (AveragedCones.euler_zero hf))).ge

/-- In an aspherical space with finitely generated abelian fundamental groups, vanishing
Euler characteristic requires every fundamental group to be infinite. -/
theorem infinite_of_euler_zero [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] (h : EulerCharacteristicZeroSpace X) (x : X) :
    ¬Finite (FundamentalGroup X x) := by
  intro hf
  obtain ⟨a, b, ha, hb, he⟩ := (hasEuler_zero_iff.mpr h).split x
  have hcomp : Nonnegative ((pathComponent x)ᶜ : Set X) := by
    apply nonnegative_of_components
    intro y z hz
    exact nonnegative_component y.val z
      (hz.of_equiv (Homeomorph.singularHomologyEquiv ℚ (component_compl y)))
  have h₁ := nonnegative_component x a ha
  have h₂ := hcomp b hb
  have hz : a = 0 := by omega
  have : Nonempty (pathComponent x) := ⟨⟨x, mem_pathComponent_self x⟩⟩
  have := asphericalSpace_pathComponent x
  have : FiniteFundamentalGroupSpace (pathComponent x) :=
    ⟨fun y ↦ Finite.of_injective _ (pathComponentEquiv x y).injective⟩
  exact AveragedCones.not_euler (hasEuler_zero_iff.mp (hz ▸ ha))

/-- Componentwise characterization of vanishing without any openness assumption. -/
theorem euler_zero_iff_components [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] :
    EulerCharacteristicZeroSpace X ↔
      Finite (ZerothHomotopy X) ∧ ∀ x : X, ¬Finite (FundamentalGroup X x) := by
  refine ⟨fun h ↦ ⟨finite_of_finiteH0 ℚ (h.out.choose_spec.2.1 0),
    infinite_of_euler_zero h⟩, fun ⟨hf, hi⟩ ↦ ?_⟩
  apply hasEuler_zero_iff.mp
  apply zero_of_components hf
  intro x
  have := asphericalSpace_pathComponent x
  have := abelianFundamentalGroupSpace_pathComponent x
  have := fgFundamentalGroupSpace_pathComponent x
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  apply hasEuler_zero_iff.mpr
  apply AveragedCones.euler_zero
  intro h
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have := h.out y
  exact hi x (Finite.of_injective _ (pathComponentEquiv x y).symm.injective)

end IndependentProjection

namespace ArtinianSpace

variable [ArtinianSpace X] [h : AdmitsHSpaceStructure X]

/-- An Artinian H-space has a weakly contractible path component. -/
theorem exists_weak_pathComponent : ∃ x : X, LocalHomotopy.WeakContractible (pathComponent x) := by
  have := alexandrov (X := X)
  obtain ⟨x, hx⟩ := FiniteT0.admitsHSpaceStructure_iff_pathComponent.mp h
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  have : ArtinianSpace (pathComponent x) := of_isInducing Topology.IsInducing.subtypeVal
  exact ⟨x, weak_of_unit⟩

/-- Aspherical Artinian H-spaces with abelian fundamental groups have nonzero
Euler characteristic, even when disconnected. -/
theorem not_euler_of_unit [AsphericalSpace X] [AbelianFundamentalGroupSpace X] :
    ¬EulerCharacteristicZeroSpace X := by
  intro he
  obtain ⟨x, hx⟩ := exists_weak_pathComponent (X := X)
  have := LocalHomotopy.simplyConnected_of_weak hx
  have := fgFundamentalGroup (X := X)
  apply IndependentProjection.infinite_of_euler_zero he x
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have := CWComplexes.simplyConnected_finiteFundamentalGroup.out y
  exact Finite.of_injective _ (pathComponentEquiv x y).symm.injective

end ArtinianSpace

end TopologyByExample
