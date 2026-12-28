/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeOfCopies
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.FiniteComponentHomology
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.ExtremallyDisconnectedComponents
import all TopologyByExample.Theorems.PathComponentTorsion
import all TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Spaces.UltraconnectedSupports

/-!
# Path components and homotopy in a wedge of copies

When every path in the first space is constant and the labels form a
path connected space, each fibre is a path component. In particular
the fundamental groups and integral homology of the labels can be
detected in the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology CategoryTheory

namespace TopologyByExample

open HighLeverage

/-- The inclusion of a path component induces an injection on integral homology. -/
theorem injective_component_homology {X : Type*} [TopologicalSpace X] (x : X) (n : ℕ) :
    Function.Injective (singularHomologyMap ℤ
      (⟨Subtype.val, continuous_subtypeVal⟩ : C(pathComponent x, X)) n) := by
  refine (injective_iff_map_eq_zero _).mpr ?_
  intro y hi
  let K := concreteSingularChainComplex ℤ (pathComponent x)
  let e := singularHomologyIsoConcrete ℤ (pathComponent x) n
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective (K.homologyπ n)).mp inferInstance (e.hom y)
  obtain ⟨b, hb⟩ := (CompactReturns.zero_iff ℤ (pathComponentIncl x) n y z hz).mp hi
  have he := CompactReturns.zero_iff ℤ (ContinuousMap.id (pathComponent x)) n y z hz
  rw [singularHomologyMap_id, ModuleCat.id_apply] at he
  refine he.mpr ⟨chainProj x (n + 1) b, ?_⟩
  rw [← LinearMap.comp_apply, concreteBoundary_comp_chainProj, LinearMap.comp_apply, hb,
    concreteMapChain_id]
  exact LinearMap.congr_fun (chainProj_comp_chainIncl x n) _

/-- A path component inherits torsion-free integral homology. -/
theorem torsionFreeHomologySpace_pathComponent {X : Type*} [TopologicalSpace X]
    [h : TorsionFreeHomologySpace X] (x : X) : TorsionFreeHomologySpace (pathComponent x) := by
  constructor
  intro n y k hk hy
  apply injective_component_homology x n
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hy, map_zero])

/-- A path component inherits finite generation of total integral homology. -/
theorem fgHomologySpace_pathComponent {X : Type*} [TopologicalSpace X]
    [h : FinitelyGeneratedHomologySpace X] (x : X) :
    FinitelyGeneratedHomologySpace (pathComponent x) := by
  constructor
  · obtain ⟨N, hN⟩ := h.bounded
    exact ⟨N, fun n hn ↦ by
      have := hN n hn
      exact (injective_component_homology x n).subsingleton⟩
  intro n
  have := h.fg n
  exact Module.Finite.of_injective (singularHomologyMap ℤ (pathComponentIncl x) n).hom
    (injective_component_homology x n)

namespace WedgeOfCopies

open Copies

variable {X L : Type*} [TopologicalSpace X] [TopologicalSpace L] [Nontrivial X] [Nonempty L]

/-- The space of labels occurs as a whole path component. -/
theorem labels_component [T1Space X] [TotallyPathDisconnectedSpace X] [PathPreconnectedSpace L] :
    ∃ p : WedgeOfCopies X L, Nonempty (L ≃ₜ pathComponent p) := by
  unfold WedgeOfCopies
  rw [base_eq]
  let l := Classical.arbitrary L
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  let f := fibre (basePoint X) x (L := L)
  have hf : IsEmbedding f := (isClosedEmbedding_fibre hx).isEmbedding
  have hr : range f = pathComponent (f l) := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨m, rfl⟩
      have : PathConnectedSpace L := PathPreconnectedSpace.pathConnectedSpace
      exact (PathConnectedSpace.joined l m).map hf.continuous
    intro z hz
    have he : x = proj (basePoint X) z := TotallyPathDisconnectedSpace.eq_of_joined _ _
      ((mem_pathComponent_iff.mp hz).map continuous_proj)
    obtain ⟨⟨a, m⟩, rfl⟩ := mk_surjective _ z
    obtain rfl : x = a := he
    exact ⟨m, rfl⟩
  exact ⟨f l, ⟨hf.toHomeomorph.trans (Homeomorph.setCongr hr)⟩⟩

/-- Homotopy group conditions and integral homology conditions detected on the labels. -/
theorem labels_homotopy (ht : T1Space X) (hp : TotallyPathDisconnectedSpace X)
    (hl : PathPreconnectedSpace L) :
    (AbelianFundamentalGroupSpace (WedgeOfCopies X L) → AbelianFundamentalGroupSpace L) ∧
    (FiniteFundamentalGroupSpace (WedgeOfCopies X L) → FiniteFundamentalGroupSpace L) ∧
    (FinitelyGeneratedFundamentalGroupSpace (WedgeOfCopies X L) →
      FinitelyGeneratedFundamentalGroupSpace L) ∧
    (TorsionFreeFundamentalGroupSpace (WedgeOfCopies X L) → TorsionFreeFundamentalGroupSpace L) ∧
    (AsphericalSpace (WedgeOfCopies X L) → AsphericalSpace L) ∧
    (LocalHomotopy.SemiSimple (WedgeOfCopies X L) → LocalHomotopy.SemiSimple L) ∧
    (TrivialFirstHomologySpace (WedgeOfCopies X L) → TrivialFirstHomologySpace L) ∧
    (TorsionFreeHomologySpace (WedgeOfCopies X L) → TorsionFreeHomologySpace L) ∧
    (FinitelyGeneratedHomologySpace (WedgeOfCopies X L) → FinitelyGeneratedHomologySpace L) := by
  obtain ⟨p, ⟨e⟩⟩ := labels_component (X := X) (L := L)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    exact (Homeomorph.abelianFundamentalGroupSpace_iff e).mpr
      (abelianFundamentalGroupSpace_pathComponent p)
  · intro h
    have := h.out p
    exact (Homeomorph.finiteFundamentalGroupSpace_iff e).mpr
      ⟨fun y ↦ Finite.of_injective _ (pathComponentEquiv p y).injective⟩
  · intro h
    exact (Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff e).mpr
      (fgFundamentalGroupSpace_pathComponent p)
  · intro h
    exact (Homeomorph.torsionFreeFundamentalGroupSpace_iff e).mpr
      (torsionFreeFundamentalGroupSpace_pathComponent p)
  · intro h
    exact (Homeomorph.asphericalSpace_iff e).mpr (asphericalSpace_pathComponent p)
  · exact fun h ↦ (LocalHomotopy.SemiSimple.congr e).mpr (h.pathComponent p)
  · intro h
    have := h.out
    exact (Homeomorph.trivialFirstHomologySpace_iff e).mpr
      ⟨(injective_component_homology p 1).subsingleton⟩
  · intro h
    exact (Homeomorph.torsionFreeHomologySpace_iff e).mpr
      (torsionFreeHomologySpace_pathComponent p)
  · intro h
    exact (Homeomorph.finitelyGeneratedHomologySpace_iff e).mpr
      (fgHomologySpace_pathComponent p)

end WedgeOfCopies

end TopologyByExample
