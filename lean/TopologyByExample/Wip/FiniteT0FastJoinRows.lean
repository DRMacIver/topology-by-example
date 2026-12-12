/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastJoin
public import TopologyByExample.Wip.FiniteT0FastDegreeRows
public import TopologyByExample.Wip.FiniteT0FastFixedCircle
public import TopologyByExample.Wip.FiniteT0FastAttachmentRows
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionTorus
import TopologyByExample.Slices.FiniteT0.DimensionRules
import TopologyByExample.Slices.FiniteT0.VanKampenCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point aspherical spaces with prescribed first homology

The two critical edges give a fixed-point model of Euler characteristic zero.
Wedging two copies gives characteristic minus one. In either case the
degree-two attachment adds higher torsion, while the Klein bottle attachment
adds first homology torsion. Both preserve the Euler number.
A circle attached to the Higman model gives free first homology. Two
circles joined at a point give the negative Euler characteristic case.
Their infinite fundamental group cannot be abelian, since that would force
the Euler characteristic of this finite aspherical space to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.JoinRows

open FiniteT0 UpperBound CWComplexes PerfectWedge Module Topology

/-- A fixed-point space with a distinguished maximal point for the next attachment. -/
structure Fixed (tf : Bool) (n : ℤ) (perfect : Bool := true) where
  /-- Enumerated order. -/
  model : Model
  /-- Maximal point for the next wedge. -/
  anchor : {x : model.carrier // IsMax x}
  /-- Homotopy, Euler, dimension and fixed-point properties. -/
  facts : PerfectWedge.Piece model.carrier tf n perfect ∧ FixedPointProperty model.carrier

/-- Start from the prescribed pair of critical edges in the full cylinder. -/
theorem fromCylinder (p : Edge.FixedModel Punctured.fullOrderModel) :
    PerfectWedge.Piece p.model.carrier true 0 ∧ FixedPointProperty p.model.carrier := by
  let X := p.model.carrier
  have fp : OrderFixedPointProperty X := p.fixed
  obtain ⟨e⟩ := p.same
  have := t0Space_of_isUpperSet (α := X)
  have := Pi1Cert.Examples.circle4_pathConnectedSpace
  have := connected Punctured.f Punctured.g
  have := t0Space_of_isUpperSet (α := Punctured.Full)
  have w : SameWeakHomotopyCoordinates X Punctured.Full :=
    (SameWeakHomotopyCoordinates.of_homeomorph
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := X)).symm).trans
      ((sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations e).trans
        (SameWeakHomotopyCoordinates.of_homeomorph
          (Topology.IsUpperSet.WithUpperSetHomeomorph (α := Punctured.Full))))
  have pc : PreconnectedSpace X :=
    (w .connected rfl).mpr (inferInstanceAs (PreconnectedSpace Punctured.Full))
  have : PathPreconnectedSpace X := pathPreconnectedSpace_iff_preconnectedSpace.mpr pc
  obtain ⟨x, _⟩ := fp id monotone_id
  have : Nonempty X := ⟨x⟩
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  have ha : AsphericalSpace X := (w .aspherical rfl).mpr Punctured.full_aspherical
  have h1 : TrivialFirstHomologySpace X := (w .trivialFirstHomology rfl).mpr
    Punctured.full_homology.1
  have tf : TorsionFreeHomologySpace X := (w .torsionFreeHomology rfl).mpr
    Punctured.full_homology.2
  have hz : EulerCharacteristicZeroSpace X := (w .eulerCharacteristicZero rfl).mpr
    ((eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mpr Punctured.full_euler)
  have nq : ¬ RationallyAcyclicSpace X := fun _ ↦ rationallyAcyclic_not_eulerCharacteristicZero hz
  have nh : ¬ AcyclicSpace X := fun _ ↦ nq acyclic_rationallyAcyclic
  have ns : ¬ SimplyConnectedSpace X :=
    fun _ ↦ nh (TopologyByExample.acyclic_of_simplyConnected_aspherical ha)
  have nf : ¬ FiniteFundamentalGroupSpace X :=
    fun _ ↦ ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  have na : ¬ AbelianFundamentalGroupSpace X :=
    fun _ ↦ nf finiteFundamentalGroup_of_abelian_of_trivialFirstHomology
  refine ⟨
    ⟨inferInstance, ?_, (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero X).mp hz,
      fun _ ↦ nf (dimAtMostOneSpace_trivialFirstHomology_finiteFundamentalGroup
      doubleOverlapCoverFreeFundamentalGroup)⟩, fixedPointProperty_iff.mpr fp⟩
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true ha rfl,
    iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false nh Bool.false_ne_true, iff_of_false nq Bool.false_ne_true,
    iff_of_true tf rfl, iff_of_true h1 rfl⟩

/-- Subdivide the two chosen edges before attaching any further spaces. -/
@[expose] def start : Fixed true 0 :=
  let p := Punctured.fullFixedModel
  ⟨p.model, p.anchor, fromCylinder p⟩

/-- Attach the second space at two given maximal points. -/
@[expose] def add {l r q : Bool} {n m d : ℤ} (a : Fixed l n) (b : Model)
    (y : {z : b.carrier // IsMax z})
    [PathConnectedSpace b.carrier] [AsphericalSpace b.carrier]
    (first : TrivialFirstHomologySpace b.carrier ↔ q = true)
    (fixed : FixedPointProperty b.carrier) (tf : TorsionFreeHomologySpace b.carrier ↔ r = true)
    (eu : eulerNumber b.carrier = m) (eq : n + m - 1 = d) : Fixed (l && r) d q := by
  let x := a.anchor
  let w := FixedWedge.joined a.model b x.val y.val
  let z : axes x.val y.val := ⟨(x.val, y.val), Or.inl rfl⟩
  have hz : IsMax z := fun _ h ↦ ⟨x.property h.1, y.property h.2⟩
  refine ⟨w, ⟨z, hz⟩, ?_⟩
  obtain ⟨h, fp⟩ := a.facts
  have := h.connected
  obtain ⟨ht, wide, U, V, p, hw, ⟨i⟩, ⟨j⟩⟩ := axes_data x.property y.property h.wide
  have := t0Space_of_isUpperSet (α := axes x.val y.val)
  change PerfectWedge.Piece (axes x.val y.val) _ _ _ ∧ FixedPointProperty (axes x.val y.val)
  refine ⟨⟨ht, ?_, by rw [PerfectWedge.euler hw i j, h.number, eu, eq], wide⟩,
    FixedWedge.fixed hw i j fp fixed⟩
  exact agreesRight hw i j h.homotopy inferInstance first tf

/-- Join two copies of the subdivided cylinder at the distinguished points. -/
@[expose] def twice : Fixed true (-1) := by
  have h := start.facts.1
  have := h.connected
  have := h.homotopy.aspherical.mpr rfl
  exact add (l := true) (r := true) start start.model start.anchor h.homotopy.trivialFirstHomology
    start.facts.2 h.homotopy.torsionFreeHomology h.number rfl

theorem rational_euler {Y : Type} [TopologicalSpace Y] [Finite Y] [T0Space Y]
    (hq : RationallyAcyclicSpace Y) : eulerNumber Y = 1 := by
  have := hq.pathConnected
  rw [← ratEulerSum_card_eq_eulerNumber]
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le'
    (show 1 ≤ Nat.card Y from Nat.card_pos)
  rw [hn]
  unfold ratEulerSum
  rw [Finset.sum_range_succ']
  have h0 : finrank ℚ (SingularHomology ℚ Y 0) = 1 := by
    rw [(pathConnectedSingularHomologyZeroEquiv ℚ (X := Y)).finrank_eq, finrank_self]
  have hpos (m : ℕ) : finrank ℚ (SingularHomology ℚ Y (m + 1)) = 0 := by
    have := hq.vanish (m + 1) (by omega)
    exact finrank_zero_of_subsingleton
  simp [h0, hpos]

/-- Attach the Degree cylinder at its first maximum. -/
@[expose] def torsion {n : ℤ} (a : Fixed true n) : Fixed false n true := by
  let b := Degree.concrete
  have : PathConnectedSpace b.carrier := Degree.homology.1.pathConnected
  have : AsphericalSpace b.carrier := Degree.model_aspherical
  have hq : RationallyAcyclicSpace b.carrier := Degree.homology.1
  have fp := fixedPointProperty_of_rationallyAcyclicSpace b.carrier
  exact add (r := false) a b (FixedWedge.firstMax b) (iff_of_true Degree.homology.2.1 rfl)
    fp (iff_of_false Degree.homology.2.2 Bool.false_ne_true) (rational_euler hq) (by omega)

/-- Attach the KleinAttachment cylinder at its first maximum. -/
@[expose] def klein {n : ℤ} (a : Fixed true n) : Fixed false n false := by
  let b := KleinAttachment.concrete
  have : PathConnectedSpace b.carrier := KleinAttachment.homology.1.pathConnected
  have : AsphericalSpace b.carrier := KleinAttachment.model_aspherical
  have hq : RationallyAcyclicSpace b.carrier := KleinAttachment.homology.1
  have fp := fixedPointProperty_of_rationallyAcyclicSpace b.carrier
  have nh : ¬ TrivialFirstHomologySpace b.carrier := KleinAttachment.homology.2
  have nt : ¬ TorsionFreeHomologySpace b.carrier :=
    fun _ ↦ nh trivialFirstHomology_of_rationallyAcyclic_of_torsionFreeHomology
  exact add (r := false) a b (FixedWedge.firstMax b) (iff_of_false nh Bool.false_ne_true)
    fp (iff_of_false nt Bool.false_ne_true) (rational_euler hq) (by omega)

/-- Mark the specified fixed-point model and certify its packed profile. -/
@[expose] def certify (a : Model) {tf perfect : Bool} {n : ℤ} {w : ℕ}
    (s : PerfectWedge.Piece a.carrier tf n perfect ∧ FixedPointProperty a.carrier)
    (eq : FixedWedge.profile (values tf perfect) (decide (n = 0)) true true true = wordRow32 w) :
    Certified w := by
  refine ⟨FixedWedge.breakSymmetry a, ?_⟩
  unfold Model.Realises
  rw [← eq]
  have := s.1.connected
  exact FixedWedge.marked_agrees a s.1.wide (iff_of_true s.2 rfl) s.1.homotopy rfl (by
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, s.1.number, decide_eq_true_iff])

/-- Certify the marked version of a fixed-point order. -/
@[expose] def pack {tf perfect : Bool} {n : ℤ} {w : ℕ} (a : Fixed tf n perfect)
    (eq : FixedWedge.profile (values tf perfect) (decide (n = 0)) true true true = wordRow32 w) :
    Certified w := certify a.model a.facts eq

/-- The marked order for profile 3835176128. -/
@[expose] def freeZeroModel : Certified 3835176128 :=
  pack (start) (by funext i; fin_cases i <;> rfl)

theorem freeZero : wordRow32 3835176128 ∈ realisedRows := freeZeroModel.mem

/-- The marked order for profile 1687692480. -/
@[expose] def freeNegativeModel : Certified 1687692480 :=
  pack (twice) (by funext i; fin_cases i <;> rfl)

theorem freeNegative : wordRow32 1687692480 ∈ realisedRows := freeNegativeModel.mem

/-- The marked order for profile 3298305216. -/
@[expose] def torsionZeroModel : Certified 3298305216 :=
  pack (torsion start) (by funext i; fin_cases i <;> rfl)

theorem torsionZero : wordRow32 3298305216 ∈ realisedRows := torsionZeroModel.mem

/-- The marked order for profile 1150821568. -/
@[expose] def torsionNegativeModel : Certified 1150821568 :=
  pack (torsion twice) (by funext i; fin_cases i <;> rfl)

theorem torsionNegative : wordRow32 1150821568 ∈ realisedRows := torsionNegativeModel.mem

/-- The marked order for profile 2224563392. -/
@[expose] def kleinZeroModel : Certified 2224563392 :=
  pack (klein start) (by funext i; fin_cases i <;> rfl)

theorem kleinZero : wordRow32 2224563392 ∈ realisedRows := kleinZeroModel.mem

/-- The marked order for profile 77079744. -/
@[expose] def kleinNegativeModel : Certified 77079744 :=
  pack (klein twice) (by funext i; fin_cases i <;> rfl)

theorem kleinNegative : wordRow32 77079744 ∈ realisedRows := kleinNegativeModel.mem

open Pi1Cert.Examples MapSearch.FPPModels HigmanAspherical

/-- Join the chosen point to point eight of the fixed-point circle. -/
@[expose] def withCircle (a : Model) (x : a.carrier) : Model :=
  FixedWedge.joined (.ofCode fppCircleElevenCode) a ⟨8, by decide⟩ x

private theorem addCircle (a : Model) (x : a.carrier) (hx : IsMax x)
    [PathConnectedSpace a.carrier] [AsphericalSpace a.carrier]
    [TorsionFreeHomologySpace a.carrier] {n : ℤ} (fp : FixedPointProperty a.carrier)
    (na : n = 1 → ¬ AbelianFundamentalGroupSpace a.carrier)
    (nf : ¬ FiniteFundamentalGroupSpace a.carrier)
    (eu : eulerNumber a.carrier = n) :
    PerfectWedge.Piece (withCircle a x).carrier true (n - 1) false ∧
      FixedPointProperty (withCircle a x).carrier := by
  let X := a.carrier
  have := t0Space_of_isUpperSet (α := X)
  have := fppCircleEleven_pathConnectedSpace
  let c : FixedCircle.C := ⟨8, by decide⟩
  have hc : IsMax c := by
    change ∀ ⦃y : FixedCircle.C⦄, c ≤ y → y ≤ c
    decide +kernel
  obtain ⟨ht, wide, U, V, p, hw, ⟨i⟩, ⟨j⟩⟩ := axes_data hc hx FixedCircle.wide
  have := t0Space_of_isUpperSet (α := axes c x)
  change PerfectWedge.Piece (axes c x) true (n - 1) false ∧ FixedPointProperty (axes c x)
  refine ⟨
    ⟨ht, ?_, by rw [PerfectWedge.euler hw i j, FixedCircle.number, eu, zero_add], wide⟩,
    FixedWedge.fixed hw i j fppCircleEleven_fixedPointProperty fp⟩
  have a := FixedCircle.agrees.of_homotopyEquiv i.toHomotopyEquiv
  have asp := hw.asphericalSpace_iff_finite.mpr ⟨a.aspherical.mpr rfl,
    (asphericalSpace_iff_of_homotopyEquiv j.toHomotopyEquiv).mpr inferInstance⟩
  have fin : ¬ FiniteFundamentalGroupSpace (axes c x) := fun h ↦ nf
    ((finiteFundamentalGroupSpace_iff_of_homotopyEquiv j.toHomotopyEquiv).mp
      (hw.symm.finite_left h))
  have ab : ¬ AbelianFundamentalGroupSpace (axes c x) := by
    intro h
    obtain ⟨z, hz⟩ : ∃ z : axes c x, ¬ Finite (FundamentalGroup (axes c x) z) := by
      by_contra! hfin
      exact fin ⟨hfin⟩
    have zero := FiniteT0.eulerCharacteristicZeroSpace_of_aspherical_abelian_infinite z
      (not_finite_iff_infinite.mp hz)
    have eq := (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mp zero
    rw [PerfectWedge.euler hw i j, FixedCircle.number, eu] at eq
    exact na (by omega) ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv j.toHomotopyEquiv).mp
      (hw.symm.abelian_left h))
  have tf := (PerfectWedge.torsion hw i j).mpr
    ⟨FixedCircle.agrees.torsionFreeHomology.mpr rfl, inferInstance⟩
  have h1 : ¬ TrivialFirstHomologySpace (axes c x) := by
    intro h
    have := h.out
    have := (PerfectWedge.split hw i j ℤ 0).symm.toEquiv.subsingleton
    apply Bool.false_ne_true
    apply FixedCircle.agrees.trivialFirstHomology.mp
    exact ⟨⟨fun u v ↦ congrArg Prod.fst (Subsingleton.elim
      ((u, 0) : SingularHomology ℤ FixedCircle.C 1 × SingularHomology ℤ X 1) (v, 0))⟩⟩
  have nq : ¬ RationallyAcyclicSpace (axes c x) :=
    fun _ ↦ h1 trivialFirstHomology_of_rationallyAcyclic_of_torsionFreeHomology
  exact ⟨iff_of_false (fun _ ↦ ab ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true,
    iff_of_true asp rfl, iff_of_false ab Bool.false_ne_true, iff_of_false fin Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false (fun _ ↦ nq acyclic_rationallyAcyclic) Bool.false_ne_true,
    iff_of_false nq Bool.false_ne_true, iff_of_true tf rfl, iff_of_false h1 Bool.false_ne_true⟩

/-- The Higman model with one fixed-point circle attached. -/
@[expose] def first : Model :=
  let a := Model.ofCode hopCode
  have : Nonempty a.carrier := hop_acyclic.pathConnected.nonempty
  withCircle a (FixedWedge.firstMax a).val

theorem oneCircle : PerfectWedge.Piece first.carrier true 0 false ∧
    FixedPointProperty first.carrier := by
  have := hop_acyclic
  have hq : RationallyAcyclicSpace hopCode.Space := acyclic_rationallyAcyclic
  have : TorsionFreeHomologySpace hopCode.Space := acyclic_torsionFreeHomology
  let a := Model.ofCode hopCode
  have : PathConnectedSpace a.carrier := hop_acyclic.pathConnected
  have : AsphericalSpace a.carrier := inferInstanceAs (AsphericalSpace hopCode.Space)
  have : TorsionFreeHomologySpace a.carrier :=
    inferInstanceAs (TorsionFreeHomologySpace hopCode.Space)
  exact addCircle (n := 1) a _ (FixedWedge.firstMax a).property
    (fixedPointProperty_of_rationallyAcyclicSpace hopCode.Space)
    (fun _ h ↦ Bool.false_ne_true (hop_pi1Values.abelianFundamentalGroup.mp h))
    (fun h ↦ Bool.false_ne_true (hop_pi1Values.finiteFundamentalGroup.mp h)) (rational_euler hq)

/-- Join the two eleven-point circles at point eight. -/
@[expose] def second : Model :=
  withCircle (.ofCode fppCircleElevenCode) ⟨8, by decide⟩

theorem twoCircles : PerfectWedge.Piece second.carrier true (-1) false ∧
    FixedPointProperty second.carrier := by
  let a := Model.ofCode fppCircleElevenCode
  have : PathConnectedSpace a.carrier := fppCircleEleven_pathConnectedSpace
  have : AsphericalSpace a.carrier := FixedCircle.agrees.aspherical.mpr rfl
  have : TorsionFreeHomologySpace a.carrier := FixedCircle.agrees.torsionFreeHomology.mpr rfl
  exact addCircle (n := 0) a ⟨8, by decide⟩
    (show IsMax (⟨8, by decide⟩ : FixedCircle.C) from by unfold IsMax; decide +kernel)
    fppCircleEleven_fixedPointProperty (by intro h; omega)
    (fun t ↦ Bool.false_ne_true (FixedCircle.agrees.finiteFundamentalGroup.mp t)) FixedCircle.number

/-- A path through the two summands, passing through the common point. -/
@[expose] def visits : Fence.Walk second.carrier 21 :=
  Fence.modelWalk second
  [0, 4, 2, 6, 1, 7, 3, 5, 9, 10, 8, 11, 15, 13, 17, 12, 18, 14, 16, 19, 20]
  [0, 2, 2, 1, 1, 3, 3, 5, 7, 6, 11, 11, 13, 13, 12, 12, 14, 14, 16, 18, 20]
  [0, 4, 2, 6, 1, 7, 3, 5, 10, 8, 9, 11, 15, 13, 17, 12, 18, 14, 16, 19, 20]
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- One circle gives Euler characteristic zero. -/
@[expose] def circleZeroModel : Certified 2761434304 :=
  certify first oneCircle (by funext i; fin_cases i <;> rfl)

/-- Two circles give negative Euler characteristic. -/
@[expose] def circleNegativeModel : Certified 613950656 :=
  by
    refine ⟨FixedWedge.fenced second visits, ?_⟩
    unfold Model.Realises
    obtain ⟨h, fp⟩ := twoCircles
    have := h.connected
    have e : EulerCharacteristicZeroSpace second.carrier ↔ false = true := by
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, h.number]
      decide
    have proof := FixedWedge.fenced_agrees second h.wide (iff_of_true fp rfl)
      h.homotopy rfl e visits
    intro i
    refine (proof i).trans ?_
    fin_cases i <;> rfl

theorem circleZero : wordRow32 2761434304 ∈ realisedRows := circleZeroModel.mem

theorem circleNegative : wordRow32 613950656 ∈ realisedRows := circleNegativeModel.mem

assert_standard_axioms circleZero
assert_standard_axioms circleNegative
assert_standard_axioms kleinZero
assert_standard_axioms kleinNegative
assert_standard_axioms freeZero
assert_standard_axioms freeNegative
assert_standard_axioms torsionZero
assert_standard_axioms torsionNegative

end TopologyByExample.FinitePoset.DoubleCylinder.JoinRows
