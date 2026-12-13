/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.AsphericalFree
public import TopologyByExample.Slices.FiniteT0.BouquetClassifyingMap
public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
public import TopologyByExample.Slices.FiniteT0.Aspherical.ComponentHomology
public import TopologyByExample.Slices.FiniteT0.Aspherical.DeckHomology
public import TopologyByExample.Slices.FiniteT0.Aspherical.BouquetRank

/-!
# Homology comparison with a bouquet of circles

The regular universal cover of an aspherical finite space is acyclic.
Comparing its deck-group resolution with the Cayley-tree resolution gives
the homology of a bouquet on any free basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits Topology

namespace TopologyByExample.FinitePoset

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The universal cover and the Cayley-tree cover compute the same singular
homology after identifying their deck groups by the free basis. -/
def singularHomologyIsoBouquet {ι : Type u} [Finite X] [T0Space X] [PathConnectedSpace X]
    [h : AsphericalSpace X] (x : X) (e : FreeGroup ι ≃* FundamentalGroup X x)
    (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ) :
    SingularHomology R X n ≅ SingularHomology R (Bouquet ι) n := by
  let D := regularUniversalCoverOfFiniteT0 x
  let : SimplyConnectedSpace D.TotalSpace := D.simplyConnectedSpace
  let : ContractibleSpace (CayleyTree ι) := CayleyTree.contractibleSpace
  let : SimplyConnectedSpace (CayleyTree ι) := CWComplexes.contractible_simplyConnected
  let : MulAction (FundamentalGroup X x) (CayleyTree ι) :=
    MulAction.compHom _ e.symm.toMonoidHom
  let hp : IsQuotientCoveringMap (CayleyTree.proj (ι := ι)) (FundamentalGroup X x) :=
    isQuotientCoveringMap_compMulEquiv CayleyTree.isQuotientCoveringMap_proj e.symm
  exact singularHomologyIsoOfAcyclicRegularCovers D.isQuotientCoveringMap hp R
    (singularHomology_isZero_succ_of_simplyConnected_aspherical D.asphericalSpace R)
    (fun k ↦ ModuleCat.isZero_iff_subsingleton.mpr
      (contractible_singularHomology_subsingleton R (Nat.succ_pos k))) n

/-- Component homology is computed by a bouquet on a free basis at a point
of the component. -/
def singularHomologyIsoBouquetPathComponent {ι : Type u}
    [Finite X] [T0Space X] [LocallyPathConnectedSpace X] [h : AsphericalSpace X]
    (x : X) (e : FreeGroup ι ≃* FundamentalGroup X x)
    (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ) :
    SingularHomology R (pathComponent x) n ≅ SingularHomology R (Bouquet ι) n := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  let : AsphericalSpace (pathComponent x) := asphericalSpace_of_isClopen
    (IsClopen.pathComponent x) h
  exact singularHomologyIsoBouquet ⟨x, mem_pathComponent_self x⟩
    (e.trans (FiniteT0.pathComponentFundamentalGroupEquiv x).symm) R n

private theorem bouquet_free_integralHomology (ι : Type u) (n : ℕ) :
    Module.Free ℤ (SingularHomology ℤ (Bouquet ι) n) := by
  match n with
  | 0 => exact Module.Free.of_equiv (CWComplexes.pathConnectedSingularHomologyZeroEquiv
      (X := Bouquet ι) ℤ).symm
  | 1 => exact Module.Free.of_equiv (Bouquet.singularHomologyOneIntEquiv (ι := ι)).symm
  | n + 2 =>
    have := Bouquet.singularHomology_ge_two_subsingleton ℤ (ι := ι) (n := n + 2) (by omega)
    exact Module.Free.of_subsingleton _ _

/-- In an aspherical finite space with free fundamental groups, integral
homology is free and integral and rational homology vanish above degree one. -/
theorem homology_of_aspherical_free [Finite X] [T0Space X] [AsphericalSpace X]
    (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x)) :
    (∀ n, Module.Free ℤ (SingularHomology ℤ X n)) ∧
      (∀ n, 2 ≤ n →
        Subsingleton (SingularHomology ℤ X n) ∧ Subsingleton (SingularHomology ℚ X n)) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  have hV (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ) (hn : 2 ≤ n) :
      Subsingleton (SingularHomology R X n) := by
    apply FiniteT0.singularHomology_subsingleton_of_pathComponent
    intro x
    let : IsFreeGroup (FundamentalGroup X x) := free x
    let e := singularHomologyIsoBouquetPathComponent x (IsFreeGroup.mulEquiv _) R n
    have := Bouquet.singularHomology_ge_two_subsingleton R
      (ι := IsFreeGroup.Generators (FundamentalGroup X x)) (n := n) hn
    exact e.toLinearEquiv.toEquiv.subsingleton
  refine ⟨fun n ↦ FiniteT0.singularHomology_free_of_pathComponent ℤ n (fun x ↦ ?_),
    fun n hn ↦ ⟨hV ℤ n hn, hV ℚ n hn⟩⟩
  let : IsFreeGroup (FundamentalGroup X x) := free x
  let e := singularHomologyIsoBouquetPathComponent x (IsFreeGroup.mulEquiv _) ℤ n
  have := bouquet_free_integralHomology (IsFreeGroup.Generators (FundamentalGroup X x)) n
  exact Module.Free.of_equiv e.toLinearEquiv.symm

/-- The graph homology comparison holds for finite T₀ aspherical spaces. -/
theorem asphericalFreeComparison : AsphericalFreeComparison.{u} := by
  intro X _ _ _ hA free
  let : AsphericalSpace X := hA
  have hH := homology_of_aspherical_free free
  refine ⟨hH.1, hH.2, fun hc x ↦ ?_⟩
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : PathPreconnectedSpace X := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr hc
  let : Nonempty X := ⟨x⟩
  let : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  let : IsFreeGroup (FundamentalGroup X x) := free x
  let : Finite (IsFreeGroup.Generators (FundamentalGroup X x)) :=
    FiniteT0.finite_freeFundamentalGroupGenerators x
  let e := singularHomologyIsoBouquet x (IsFreeGroup.mulEquiv _) ℚ 1
  exact ⟨inferInstance, e.toLinearEquiv.finrank_eq.trans (Bouquet.finrank_singularHomologyOneRat _)⟩

assert_standard_axioms asphericalFreeComparison

end TopologyByExample.FinitePoset
