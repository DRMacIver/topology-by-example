/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ConcreteCylinder
public import TopologyByExample.Wip.FiniteT0FastPuncturedAcyclic
public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Slices.FiniteT0.DimensionRules
import TopologyByExample.Slices.FiniteT0.VanKampenCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Acyclic non-aspherical witnesses with torsion-free fundamental group

An aspherical space of Euler characteristic zero has infinite fundamental
group. An acyclic finite model with the same group must have different
Euler characteristic and hence cannot be aspherical.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Punctured

open FiniteT0 UpperBound CWComplexes FixedWedge Pi1Cert

open Pi1Cert.Examples HigmanAspherical

/-- The cylinder before marking, in target then source order. -/
@[expose] def concrete : FinitePoset.Model :=
  let a := FinitePoset.Model.ofCode circle4Code
  let h := FinitePoset.Model.ofCode hopCode
  present (SphereProduct.product h a) (SphereProduct.product a h)
    (joined a a o o) (f.comp inclusion) (g.comp inclusion)

private def data : HomotopyValues :=
  ⟨false, false, false, false, true, true, true, true, true⟩

private theorem facts {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [Finite X] [Finite Y] [T0Space X] [T0Space Y] [PathConnectedSpace Y]
    [AsphericalSpace Y] [hx : AcyclicSpace X] {x : X} {y : Y}
    (e : FundamentalGroup X x ≃* FundamentalGroup Y y) (hz : eulerNumber Y = 0) :
    data.Agrees X ∧ ¬ DimAtMostOneSpace X := by
  have := hx.pathConnected
  have hq : RationallyAcyclicSpace X := acyclic_rationallyAcyclic
  have h1 : TrivialFirstHomologySpace X := acyclic_trivialFirstHomology
  have nY : ¬ FiniteFundamentalGroupSpace Y := by
    intro hf
    have := simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup (X := Y)
    have := TopologyByExample.acyclic_of_simplyConnected_aspherical (X := Y) inferInstance
    have : RationallyAcyclicSpace Y := acyclic_rationallyAcyclic
    exact rationallyAcyclic_not_eulerCharacteristicZero
      ((eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero Y).mpr hz)
  let i := MulEquiv.refl (FundamentalGroup Y y)
  have nf : ¬ FiniteFundamentalGroupSpace X := fun h ↦ nY
    ((finiteFundamentalGroupSpace_iff_of_mulEquiv i).mpr
      ((finiteFundamentalGroupSpace_iff_of_mulEquiv e).mp h))
  have tf : TorsionFreeFundamentalGroupSpace X :=
    (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).mpr
      ((torsionFreeFundamentalGroupSpace_iff_of_mulEquiv i).mp
        torsionFreeFundamentalGroupSpace_of_aspherical)
  have na : ¬ AbelianFundamentalGroupSpace X :=
    fun _ ↦ nf finiteFundamentalGroup_of_rationallyAcyclic_of_abelian
  have ns : ¬ SimplyConnectedSpace X := fun _ ↦ na ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩
  have nh : ¬ AsphericalSpace X := by
    intro ha
    have he := eulerNumber_eq_of_aspherical_of_fundamentalGroupMulEquiv
      (regularUniversalCoverOfFiniteT0 x) (regularUniversalCoverOfFiniteT0 y) e
    exact rationallyAcyclic_not_eulerCharacteristicZero
      ((eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero X).mpr (he.trans hz))
  refine ⟨?_, fun _ ↦ ns (dimAtMostOneSpace_rationallyAcyclic_simplyConnected
    doubleOverlapCoverFreeFundamentalGroup)⟩
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_false nh Bool.false_ne_true,
    iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true tf rfl, iff_of_true inferInstance rfl, iff_of_true hq rfl,
    iff_of_true acyclic_torsionFreeHomology rfl, iff_of_true h1 rfl⟩

theorem agrees_marked :
    (breakSymmetry concrete).Realises 2081957056 := by
  unfold FinitePoset.Model.Realises
  have := Pi1Cert.Examples.circle4_pathConnectedSpace
  have := connected f g
  have := full_aspherical
  have := t0Space_of_isUpperSet (α := Full)
  have := t0Space_of_isUpperSet (α := Model)
  have := acyclic
  have := acyclic.pathConnected
  have : RationallyAcyclicSpace Model := acyclic_rationallyAcyclic
  obtain ⟨h, d⟩ := facts same full_euler
  have eq : profile data false true true true = wordRow32 2081957056 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  have : PathConnectedSpace concrete.carrier := inferInstanceAs (PathConnectedSpace Model)
  have hf := fixedPointProperty_of_rationallyAcyclicSpace Model
  have he : ¬ EulerCharacteristicZeroSpace Model := rationallyAcyclic_not_eulerCharacteristicZero
  exact marked_agrees concrete d (iff_of_true hf rfl) h rfl
    (iff_of_false he Bool.false_ne_true)

/-- The labelled cylinder after marking. -/
@[expose] def witnessModel : Certified 2081957056 :=
  ⟨breakSymmetry concrete, agrees_marked⟩

theorem witness : wordRow32 2081957056 ∈ realisedRows := witnessModel.mem

assert_standard_axioms witness

end TopologyByExample.FinitePoset.DoubleCylinder.Punctured
