/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.LocalOrderHomology
import all TopologyByExample.Spaces.UltraconnectedSupports

/-!
# Torsion-free integral homology from path components

Decompose a chain by its finitely many path components, using the
projections in `HighLeverageImplications`. Cubes and their homotopies
stay in a single path component as in `ComponentHomology`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Convexity Function CategoryTheory
open scoped unitInterval

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

open HighLeverage LocalOrderHomology

private theorem pathComponent_bounds (h : ∀ x : X, TorsionFreeHomologySpace (pathComponent x))
    {n k : ℕ} (hk : k ≠ 0) (z : ConcreteChain ℤ X (n + 1)) (b : ConcreteChain ℤ X (n + 2))
    (hb : concreteBoundary ℤ X (n + 1) b = k • z) :
    ∃ c : ConcreteChain ℤ X (n + 2), concreteBoundary ℤ X (n + 1) c = z := by
  classical
  have bounds (x : X) : ∃ c : ConcreteChain ℤ X (n + 2),
      concreteBoundary ℤ X (n + 1) c = chainIncl x (n + 1) (chainProj x (n + 1) z) := by
    have hb' : concreteBoundary ℤ (pathComponent x) (n + 1) (chainProj x (n + 2) b) =
        k • chainProj x (n + 1) z := by
      rw [← LinearMap.comp_apply, concreteBoundary_comp_chainProj, LinearMap.comp_apply, hb,
        map_nsmul]
    obtain ⟨c, hc⟩ := saturated hk (h x) _ _ hb'
    refine ⟨chainIncl x (n + 2) c, ?_⟩
    rw [chainIncl, chainIncl, ← LinearMap.comp_apply, concreteBoundary_comp_mapChain,
      LinearMap.comp_apply, hc]
  choose fill hfill using bounds
  let rep : ZerothHomotopy X → X := surjInv ZerothHomotopy.mk_surjective
  let ind (s : C(StdSimplex ℝ (Fin (n + 2)), X)) := ZerothHomotopy.mk (s (StdSimplex.single 0))
  refine ⟨∑ i ∈ z.support.image ind, fill (rep i), ?_⟩
  rw [map_sum]
  simp only [hfill]
  conv_lhs =>
    arg 2; ext i
    rw [← z.sum_single, Finsupp.sum, map_sum, map_sum]
  conv_rhs => rw [← z.sum_single, Finsupp.sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun s hs ↦ ?_
  have he (i : ZerothHomotopy X) : s (StdSimplex.single 0) ∈ pathComponent (rep i) ↔
      ind s = i := by
    rw [← ZerothHomotopy.preimage_singleton_eq_pathComponent]
    change ind s = ZerothHomotopy.mk (rep i) ↔ _
    rw [show ZerothHomotopy.mk (rep i) = i from surjInv_eq ZerothHomotopy.mk_surjective i]
  rw [Finset.sum_eq_single_of_mem _ (Finset.mem_image_of_mem ind hs)]
  · rw [chainProj_single_of_mem s ((he _).mpr rfl), chainIncl, concreteMapChain_single]
    rfl
  · intro i _ hi
    rw [chainProj_single_of_not_mem s (mt (he i).mp hi.symm), map_zero]

/-- Singular homology is torsion-free if it is torsion-free in each path component. -/
theorem torsionFreeHomology_of_pathComponents
    (h : ∀ x : X, TorsionFreeHomologySpace (pathComponent x)) : TorsionFreeHomologySpace X := by
  constructor
  rintro (_ | n)
  · exact zero_torsion
  intro x k hk hx
  let K := concreteSingularChainComplex ℤ X
  let e := singularHomologyIsoConcrete ℤ X (n + 1)
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective (K.homologyπ (n + 1))).mp inferInstance
    (e.hom x)
  have hb := (CompactReturns.zero_iff ℤ (ContinuousMap.id X) (n + 1) (k • x) (k • z)
    (by rw [map_nsmul, hz, map_nsmul])).mp (by rw [hx, map_zero])
  have he := CompactReturns.zero_iff ℤ (ContinuousMap.id X) (n + 1) x z hz
  rw [singularHomologyMap_id, ModuleCat.id_apply] at he
  apply he.mpr
  obtain ⟨b, hb⟩ := hb
  rw [map_nsmul, map_nsmul] at hb
  exact pathComponent_bounds h hk _ _ hb

/-- Asphericity passes to a path component. -/
theorem asphericalSpace_pathComponent [h : AsphericalSpace X] (x : X) :
    AsphericalSpace (pathComponent x) := by
  refine ⟨fun y n hn ↦ ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩⟩
  let i : C(pathComponent x, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let extend (p : GenLoop (Fin n) (pathComponent x) y) : GenLoop (Fin n) X y.val :=
    ⟨i.comp p.val, fun t ht ↦ congrArg i (p.property t ht)⟩
  have hh : GenLoop.Homotopic (extend p) (extend q) :=
    Quotient.exact ((h.out y.val n hn).elim ⟦extend p⟧ ⟦extend q⟧)
  obtain ⟨H⟩ := hh
  have hm (u : I × (Fin n → I)) : H u ∈ pathComponent x := by
    let γ := H.evalAt u.2
    have hj : Joined (γ 0) (γ u.1) := ⟨γ.subpath 0 u.1⟩
    rw [γ.source] at hj
    exact hj.mem_pathComponent (p u.2).property
  exact ⟨{
    toFun := fun u ↦ ⟨H u, hm u⟩
    continuous_toFun := H.continuous.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
    map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
    prop' := fun s t ht ↦ Subtype.ext (H.prop' s t ht)
  }⟩

private noncomputable def pathComponentEquiv (x : X) (y : pathComponent x) :
    FundamentalGroup (pathComponent x) y ≃* FundamentalGroup X x := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  exact (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y
    ⟨x, mem_pathComponent_self x⟩).trans (fundamentalGroupPathComponentEquiv x)

/-- Commutativity of fundamental groups passes to path components. -/
theorem abelianFundamentalGroupSpace_pathComponent [h : AbelianFundamentalGroupSpace X] (x : X) :
    AbelianFundamentalGroupSpace (pathComponent x) := by
  refine ⟨fun y a b ↦ ?_⟩
  let e := pathComponentEquiv x y
  apply e.injective
  rw [map_mul, map_mul, h.out x]

/-- Torsion-freeness of fundamental groups passes to path components. -/
theorem torsionFreeFundamentalGroupSpace_pathComponent
    [h : TorsionFreeFundamentalGroupSpace X] (x : X) :
    TorsionFreeFundamentalGroupSpace (pathComponent x) := by
  refine ⟨fun y g n hn hg ↦ ?_⟩
  let e := pathComponentEquiv x y
  apply e.injective
  rw [map_one]
  exact h.out x _ n hn (by rw [← map_pow, hg, map_one])

/-- Reduce torsion-freeness of homology for aspherical spaces with torsion-free
abelian fundamental groups to the path-connected case. -/
theorem torsionFreeHomology_of_aspherical_components [AsphericalSpace X]
    [AbelianFundamentalGroupSpace X] [TorsionFreeFundamentalGroupSpace X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y] [PathConnectedSpace Y] [AsphericalSpace Y]
      [AbelianFundamentalGroupSpace Y] [TorsionFreeFundamentalGroupSpace Y],
      TorsionFreeHomologySpace Y) : TorsionFreeHomologySpace X := by
  apply torsionFreeHomology_of_pathComponents
  intro x
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have := asphericalSpace_pathComponent x
  have := abelianFundamentalGroupSpace_pathComponent x
  have := torsionFreeFundamentalGroupSpace_pathComponent x
  exact h _

end TopologyByExample
