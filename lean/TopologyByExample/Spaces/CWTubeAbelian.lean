/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AbelianOrderBases
import TopologyByExample.Spaces.CWAcyclicCollapse
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Two finite orders with torsion-free homology and nonzero Euler characteristic

Start with a circle and a two-sphere meeting in one vertex. To introduce
torsion in the fundamental group, take the product of the nine-point order
with the acyclic binary icosahedral order. Projection induces isomorphisms
on integral and rational homology by comparison over principal open sets.

The projection argument adapts the proof of acyclicity of products in
CWAcyclicCollapse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.CWTube

open FinitePoset FinitePoset.Pi1Cert.Examples CWComplexes McCord AbelianOrderBases

namespace Abelian

/-- The circle and two-sphere orders share the maximal element labelled eight. -/
abbrev P := Free.code.Space

private def original : WeakComparison (Realization P) Free.Space :=
  WeakComparison.ofHomeomorph
    (@Realization.congr P P _ _ (specializationOrder P) (Fintype.ofFinite P)
      (Equiv.refl P) fun _ _ ↦ or_congr Topology.IsUpperSet.specializes_iff_le
        Topology.IsUpperSet.specializes_iff_le)

/-- Both summands are path connected and contain the common vertex. -/
theorem pathConnected : PathConnectedSpace (Realization P) :=
  original.pathConnectedSpace_iff.mpr Free.pathConnected

/-- The circle generates the fundamental group. -/
theorem abelian : AbelianFundamentalGroupSpace (Realization P) :=
  original.abelianFundamentalGroupSpace_iff.mpr Free.abelian

/-- The circle has infinite cyclic fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace (Realization P) :=
  fun h ↦ Free.infinite (original.finiteFundamentalGroupSpace_iff.mp h)

/-- Attaching the sphere does not change the fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (Realization P) :=
  original.torsionFreeFundamentalGroupSpace_iff.mpr Free.torsionFree

/-- The circle contributes to first homology. -/
theorem first : ¬TrivialFirstHomologySpace (Realization P) :=
  fun h ↦ Free.notTrivialFirst (original.trivialFirstHomologySpace_iff.mp h)

/-- The two summands have torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace (Realization P) :=
  original.torsionFreeHomologySpace_iff.mpr Free.homology

/-- The Euler characteristic is one. -/
theorem euler : ¬EulerCharacteristicZeroSpace (Realization P) :=
  fun h ↦ Free.euler (original.eulerCharacteristicZeroSpace_iff.mp h)

end Abelian

namespace Nonabelian

open PoincareMinusBall

/-- The product with the acyclic binary icosahedral order. -/
abbrev P := Abelian.P × icosahedralCode.Space

private def model (X : Type) [PartialOrder X] [Fintype X] [TopologicalSpace X]
    [Topology.IsUpperSet X] : WeakComparison (Realization X) X :=
  let a : WeakComparison (Realization X) (WithUpperSet X) := Realization.weakComparison
  let b : WeakComparison (WithUpperSet X) X :=
    WeakComparison.ofHomeomorph Topology.IsUpperSet.WithUpperSetHomeomorph
  { toFun := b.toFun ∘ a.toFun
    surjective := b.surjective.comp a.surjective
    preconnectedSpace_iff := a.preconnectedSpace_iff.trans b.preconnectedSpace_iff
    pathConnectedSpace_iff := a.pathConnectedSpace_iff.trans b.pathConnectedSpace_iff
    fundamentalGroupEquiv x := (a.fundamentalGroupEquiv x).trans (b.fundamentalGroupEquiv _)
    homotopyGroupEquiv n x := (a.homotopyGroupEquiv n x).trans (b.homotopyGroupEquiv n _)
    homologyEquiv R _ n := (a.homologyEquiv R n).trans (b.homologyEquiv R n) }

private instance : PathConnectedSpace Abelian.P :=
  (model Abelian.P).pathConnectedSpace_iff.mp Abelian.pathConnected

private instance : PathConnectedSpace icosahedralCode.Space := icosahedralCode_acyclic.pathConnected

/-- The product of the two finite models is path connected. -/
theorem pathConnected : PathConnectedSpace (Realization P) :=
  (model P).pathConnectedSpace_iff.mpr inferInstance

/-- The first factor has infinite fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace (Realization P) := fun h ↦
  Abelian.infinite ((model Abelian.P).finiteFundamentalGroupSpace_iff.mpr
    (prod_finiteFundamentalGroup_iff.mp ((model P).finiteFundamentalGroupSpace_iff.mp h)).1)

/-- The second factor has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace (Realization P) := fun h ↦
  icosahedralCode_not_abelianFundamentalGroup
    (prod_abelianFundamentalGroup_iff.mp ((model P).abelianFundamentalGroupSpace_iff.mp h)).2

/-- The nontrivial finite fundamental group of the second factor contributes torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace (Realization P) := by
  intro h
  have := (prod_torsionFreeFundamentalGroup_iff.mp
    ((model P).torsionFreeFundamentalGroupSpace_iff.mp h)).2
  have := icosahedralCode_finiteFundamentalGroup
  exact icosahedralCode_not_simplyConnected pathConnected_finite_torsionFree_simplyConnected

private def projectionEquiv (R : Type) [CommRing R]
    (vanish : ∀ {Y : Type} [TopologicalSpace Y], AcyclicSpace Y →
      ∀ n, 1 ≤ n → Subsingleton (SingularHomology R Y n)) (n : ℕ) :
    SingularHomology R (Realization P) n ≃ₗ[R] SingularHomology R (Realization Abelian.P) n := by
  let p : C(P, Abelian.P) := ContinuousMap.fst
  have h : QuasiIso (concreteSingularChainMap R p) := by
    apply quasiIso_of_principalOpen
    intro x
    have := contractibleSpace_Ici x
    let e : (p ⁻¹' Ici x) ≃ₜ (Ici x × icosahedralCode.Space) := {
      toFun z := (⟨z.val.1, z.property⟩, z.val.2)
      invFun z := ⟨(z.1.val, z.2), z.1.property⟩
      left_inv _ := rfl
      right_inv _ := rfl
      continuous_toFun := (continuous_subtypeVal.fst.subtype_mk _).prodMk continuous_subtypeVal.snd
      continuous_invFun := (continuous_fst.subtypeVal.prodMk continuous_snd).subtype_mk _ }
    have ha := (Homeomorph.acyclicSpace_iff e).mpr
      (prod_acyclic_iff_of_contractible_left.mpr icosahedralCode_acyclic)
    have := ha.pathConnected
    exact quasiIso_of_vanishing R (vanish ha) (vanish contractible_acyclic) _
  have := (quasiIso_concreteSingularChainMap_iff R p).mp h n
  exact ((model P).homologyEquiv R n).trans
    ((asIso (singularHomologyMap R p n)).toLinearEquiv.trans
      ((model Abelian.P).homologyEquiv R n).symm)

/-- The copy of the circle still contributes to first homology. -/
theorem first : ¬TrivialFirstHomologySpace (Realization P) := by
  intro h
  have := h.out
  exact Abelian.first
    ⟨(projectionEquiv ℤ (fun a ↦ a.vanish) 1).symm.toEquiv.subsingleton⟩

/-- The acyclic factor leaves integral homology unchanged. -/
theorem homology : TorsionFreeHomologySpace (Realization P) := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let e := projectionEquiv ℤ (fun a ↦ a.vanish) n
  apply e.injective
  rw [map_zero]
  exact Abelian.homology.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- The acyclic factor leaves rational homology unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace (Realization P) := by
  rintro ⟨N, hvan, hfin, hsum⟩
  apply Abelian.euler
  let e := projectionEquiv ℚ (fun a ↦ (acyclic_rationallyAcyclic (h := a)).vanish)
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (e n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (e n)
  · rw [← hsum]
    refine Finset.sum_congr rfl fun n _ ↦ ?_
    rw [(e n).finrank_eq]

end Nonabelian

end TopologyByExample.CWTube
