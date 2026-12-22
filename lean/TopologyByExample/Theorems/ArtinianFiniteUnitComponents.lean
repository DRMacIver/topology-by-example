/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianUnitEuler
public import TopologyByExample.Theorems.ArtinianDimensionEuler
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.AsphericalBettiNumbers
import TopologyByExample.Theorems.ArtinianCoversBase
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.StabilizerEvaluation
import TopologyByExample.Theorems.DisconnectedStabilizers
import all TopologyByExample.Theorems.PathComponentTorsion
import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Tactic.TypeStar

/-!
# A trivial stabilizer and a fixed-point-free symmetry

In a space with open path components, a point with trivial stabilizer and
its image under a fixed-point-free symmetry meet all path components.
These components are homeomorphic. This extends several conclusions about
connected Artinian spaces to the disconnected case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

namespace PointStabilizers

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty clopen set missing a point of trivial stabilizer contains
its preimage under every fixed-point-free homeomorphism. -/
theorem clopen_preimage {p : X} (hp : Function.Injective (fun e : X ≃ₜ X ↦ e p))
    {f : X ≃ₜ X} (hf : ∀ x, f x ≠ x) {U : Set X} (hu : IsClopen U) (hn : U.Nonempty)
    (hy : p ∉ U) : f.symm p ∈ U := by
  have hd (z : X) (hz : z ∈ U) : f z ∉ U := fun h ↦ hf z
    ((clopen_injOn hp hu hy hz h (Quotient.sound ⟨f, rfl⟩)).symm)
  by_contra h
  have he : clopenSwap f U hu hd = Homeomorph.refl X :=
    hp (clopenSwap_apply_of_not_mem _ _ _ _ hy h)
  obtain ⟨y, h⟩ := hn
  exact hf y ((clopenSwap_apply_of_mem _ _ _ _ h).symm.trans (DFunLike.congr_fun he y))

variable (ho : LocalHomotopy.OpenPathComponents X)
include ho

private theorem clopen (x : X) : IsClopen (pathComponent x) := by
  refine ⟨isOpen_compl_iff.mp ?_, LocalHomotopy.paths_iff.mp ho x⟩
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ Filter.mem_of_superset
    ((LocalHomotopy.paths_iff.mp ho y).mem_nhds (mem_pathComponent_self _)) ?_
  intro z hz hzx
  exact hy ((pathComponent_congr hzx) ▸ mem_pathComponent_of_mem hz)

variable (hs : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
  (hf : ¬ HomeomorphismFixedPointProperty X)
include hs hf

/-- There are at most two path components, both in the same orbit. -/
theorem pathComponent_cover : ∃ (p : X) (e : X ≃ₜ X), ∀ y : X,
    pathComponent y = pathComponent p ∨ pathComponent y = pathComponent (e p) := by
  obtain ⟨p, hp⟩ := exists_injective_eval hs
  have hn : ¬ ∀ f : X ≃ₜ X, ∃ x : X, f x = x := fun h ↦ hf ⟨h⟩
  push Not at hn
  obtain ⟨f, h⟩ := hn
  refine ⟨p, f.symm, fun y ↦ ?_⟩
  by_cases hy : p ∈ pathComponent y
  · exact Or.inl (pathComponent_congr hy).symm
  have he := clopen_preimage hp h (clopen ho y) (pathComponent.nonempty _) hy
  exact Or.inr (pathComponent_congr he).symm

/-- All path components are homeomorphic. -/
theorem pathComponent_homeomorph (x y : X) :
    Nonempty (pathComponent x ≃ₜ pathComponent y) := by
  obtain ⟨p, e, h⟩ := pathComponent_cover ho hs hf
  have k (z : X) : Nonempty (pathComponent p ≃ₜ pathComponent z) := by
    rcases h z with hz | hz
    · exact ⟨Homeomorph.setCongr hz.symm⟩
    exact ⟨(e.image _).trans (Homeomorph.setCongr ((e.image_pathComponent _).trans hz.symm))⟩
  exact ⟨(k x).some.symm.trans (k y).some⟩

/-- Euler characteristic vanishes exactly when it vanishes on a single
path component. In the disconnected case the space is a disjoint double. -/
theorem euler_pathComponent_iff (x : X) :
    EulerCharacteristicZeroSpace X ↔ EulerCharacteristicZeroSpace (pathComponent x) := by
  classical
  let U := pathComponent x
  by_cases hu : U = univ
  · exact Homeomorph.eulerCharacteristicZeroSpace_iff
      ((Homeomorph.Set.univ X).symm.trans (Homeomorph.setCongr hu.symm))
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hu
  have ne : pathComponent y ≠ U := fun h ↦ hy (h ▸ mem_pathComponent_self y)
  obtain ⟨p, e, h⟩ := pathComponent_cover ho hs hf
  have hv : pathComponent y = Uᶜ := by
    ext z
    constructor
    · exact fun hz h' ↦ ne ((pathComponent_congr hz).symm.trans (pathComponent_congr h'))
    intro hz
    have hn : pathComponent z ≠ U := fun h ↦ hz (h ▸ mem_pathComponent_self z)
    have eq : pathComponent z = pathComponent y := by
      unfold U at hn ne
      rcases h x with hx | hx <;> rcases h y with hy' | hy' <;> rcases h z with hz' | hz' <;>
        first | exact hz'.trans hy'.symm | exact (hn (hz'.trans hx.symm)).elim |
          exact (ne (hy'.trans hx.symm)).elim
    exact eq ▸ mem_pathComponent_self z
  have hU := clopen ho x
  let split : U ⊕ ↥(Uᶜ) ≃ₜ X := (Equiv.Set.sumCompl U).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hU.isOpen.isOpenMap_subtypeVal.sumElim hU.compl.isOpen.isOpenMap_subtypeVal)
  let k := (pathComponent_homeomorph ho hs hf x y).some.trans (Homeomorph.setCongr hv)
  let d : U ⊕ U ≃ₜ X := ((Homeomorph.refl _).sumCongr k).trans split
  exact (Homeomorph.eulerCharacteristicZeroSpace_iff d).symm.trans
    (IndependentProjection.euler_double_iff _)

/-- The connected abelian Euler formula also applies to this action
with no connectedness assumption. -/
theorem euler_of_abelian [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] (hi : ¬ FiniteFundamentalGroupSpace X) :
    EulerCharacteristicZeroSpace X := by
  obtain ⟨x, _⟩ := exists_injective_eval hs
  have := asphericalSpace_pathComponent x
  have := abelianFundamentalGroupSpace_pathComponent x
  have := fgFundamentalGroupSpace_pathComponent x
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  apply (euler_pathComponent_iff ho hs hf x).mpr
  apply AveragedCones.euler_zero
  intro hk
  apply hi
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨e⟩ := pathComponent_homeomorph ho hs hf x y
  have h := (Homeomorph.finiteFundamentalGroupSpace_iff e).mp hk
  let z : pathComponent y := ⟨y, mem_pathComponent_self y⟩
  have := h.out z
  exact Finite.of_injective _ (pathComponentEquiv y z).symm.injective

end PointStabilizers

namespace ArtinianSpace

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X]
  (hs : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
  (hf : ¬ HomeomorphismFixedPointProperty X)
include hs hf

/-- In dimension at most one, vanishing Euler characteristic and asphericity
force each of the isomorphic fundamental groups to be abelian. -/
theorem abelian_of_moving [DimAtMostOneSpace X] [AsphericalSpace X]
    [EulerCharacteristicZeroSpace X] : AbelianFundamentalGroupSpace X := by
  have := alexandrov (X := X)
  refine ⟨fun x a b ↦ ?_⟩
  have : ArtinianSpace (pathComponent x) := of_isInducing IsInducing.subtypeVal
  have : DimAtMostOneSpace (pathComponent x) :=
    PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
      (IsClopen.pathComponent x).isClosed.isClosedEmbedding_subtypeVal
  have := asphericalSpace_pathComponent x
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  have hχ := PointStabilizers.euler_pathComponent_iff LocalHomotopy.paths_of_local hs hf x
  have := hχ.mp inferInstance
  have h := abelian_of_aspherical_euler (X := pathComponent x)
  let z : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  let e := (pathComponentEquiv x z).symm
  apply e.injective
  rw [map_mul, map_mul, h.out z]

variable [AdmitsHSpaceStructure X]

/-- Every path component is homeomorphic to a weakly contractible one. -/
theorem weak_components_of_moving (x : X) :
    LocalHomotopy.WeakContractible (pathComponent x) := by
  have := alexandrov (X := X)
  obtain ⟨y, hy⟩ := exists_weak_pathComponent (X := X)
  obtain ⟨e⟩ := PointStabilizers.pathComponent_homeomorph
    LocalHomotopy.paths_of_local hs hf y x
  exact (LocalHomotopy.WeakContractible.congr e).mp hy

/-- A trivial stabilizer and a fixed-point-free symmetry force an
Artinian H-space to be aspherical. -/
theorem aspherical_of_moving : AsphericalSpace X :=
  LocalHomotopy.aspherical_of_weak_components (weak_components_of_moving hs hf)

/-- The fundamental groups of such an H-space are finite. -/
theorem finite_fundamental_of_moving : FiniteFundamentalGroupSpace X :=
  LocalHomotopy.finiteFundamentalGroup_of_weak_components (weak_components_of_moving hs hf)

end ArtinianSpace

end TopologyByExample
