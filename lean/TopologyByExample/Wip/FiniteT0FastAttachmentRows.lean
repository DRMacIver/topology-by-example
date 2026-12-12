/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ConcreteCylinder
public import TopologyByExample.Wip.FiniteT0FastKleinAttachment
public import TopologyByExample.Wip.FiniteT0FastFixedRows
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
import TopologyByExample.Slices.FiniteT0.DimensionRules
import TopologyByExample.Slices.FiniteT0.VanKampenCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point rows with finite nonzero first homology

The aspherical attachment has torsion-free fundamental group. Wedging
with a simply connected rationally acyclic space with torsion preserves
this group while destroying asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.KleinAttachment

open FiniteT0 UpperBound CWComplexes FixedWedge PerfectWedge

open Pi1Cert.Examples HigmanAspherical

/-- The cylinder before marking, in target then source order. -/
@[expose] def concrete : FinitePoset.Model :=
  present (.ofCode kleinQuotientCode) (.ofCode hopCode) (.ofCode circle4Code)
    (axis true) FreeSeam.attachment

/-- Homotopy coordinates of the two attachments. -/
@[expose] def data (a : Bool) : HomotopyValues :=
  ⟨false, a, false, false, true, false, true, false, false⟩

theorem facts : (data true).Agrees Model ∧ ¬ DimAtMostOneSpace Model := by
  obtain ⟨hq, nh⟩ := homology
  have := hq.pathConnected
  have := t0Space_of_isUpperSet (α := Model)
  have := model_aspherical
  have ns : ¬ SimplyConnectedSpace Model := fun _ ↦ nh simplyConnected_trivialFirstHomology
  have nf : ¬ FiniteFundamentalGroupSpace Model :=
    fun _ ↦ ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  have na : ¬ AbelianFundamentalGroupSpace Model :=
    fun _ ↦ nf finiteFundamentalGroup_of_rationallyAcyclic_of_abelian
  have nt : ¬ TorsionFreeHomologySpace Model :=
    fun _ ↦ nh trivialFirstHomology_of_rationallyAcyclic_of_torsionFreeHomology
  refine ⟨?_, fun _ ↦ ns (dimAtMostOneSpace_rationallyAcyclic_simplyConnected
    doubleOverlapCoverFreeFundamentalGroup)⟩
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true model_aspherical rfl,
    iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false (fun h ↦ nh ⟨h.vanish 1 le_rfl⟩) Bool.false_ne_true,
    iff_of_true hq rfl, iff_of_false nt Bool.false_ne_true, iff_of_false nh Bool.false_ne_true⟩

theorem pack (p : FinitePoset.Model)
    {a : Bool} (h : (data a).Agrees p.carrier) (d : ¬ DimAtMostOneSpace p.carrier) :
    (breakSymmetry p).Realises (if a then 345515200 else 337126592) := by
  unfold FinitePoset.Model.Realises
  let X := p.carrier
  have := t0Space_of_isUpperSet (α := X)
  have hq := h.rationallyAcyclic.mpr rfl
  have := hq.pathConnected
  have eq : FixedWedge.profile (data a) false true true true =
      wordRow32 (if a then 345515200 else 337126592) := by
    funext i
    cases a <;> fin_cases i <;> rfl
  rw [← eq]
  exact marked_agrees p d (iff_of_true (fixedPointProperty_of_rationallyAcyclicSpace X) rfl)
    h rfl (iff_of_false rationallyAcyclic_not_eulerCharacteristicZero Bool.false_ne_true)

/-- Mark the cylinder of the vertical circle and the Higman attachment. -/
@[expose] def asphericalModel : Certified 345515200 :=
  ⟨breakSymmetry concrete, pack concrete (a := true) facts.1 facts.2⟩

theorem asphericalRow : wordRow32 345515200 ∈ realisedRows := asphericalModel.mem

/-- Join the unmarked cylinder to the specified code before breaking symmetries. -/
@[expose] def wedgeModel {c : Code} (h : c.RealisesWord32 1465398464) :
    Certified 337126592 := by
  have : Nonempty concrete.carrier := homology.1.pathConnected.nonempty
  have : Nonempty (FinitePoset.Model.ofCode c).carrier :=
    (h.data.agrees.rationallyAcyclic.mpr rfl).pathConnected.nonempty
  refine ⟨build concrete (.ofCode c), ?_⟩
  have := homology.1.pathConnected
  have := (h.data.agrees.rationallyAcyclic.mpr rfl).pathConnected
  let x : Model := (firstMax concrete).val
  let y : c.Space := (firstMax (.ofCode c)).val
  have hx : IsMax x := (firstMax concrete).property
  have hy : IsMax y := (firstMax (.ofCode c)).property
  obtain ⟨ht, wide, U, V, p, hw, ⟨f⟩, ⟨g⟩⟩ := axes_data hx hy facts.2
  exact pack (joined concrete (.ofCode c) x y) (a := false)
    (FixedWedge.agrees hw f g facts.1 h.data.agrees rfl rfl rfl rfl (Or.inl rfl)) wide

theorem wedgeRow {c : Code} (h : c.RealisesWord32 1465398464) :
    wordRow32 337126592 ∈ realisedRows := (wedgeModel h).mem

assert_standard_axioms asphericalRow
assert_standard_axioms wedgeRow

end TopologyByExample.FinitePoset.DoubleCylinder.KleinAttachment
