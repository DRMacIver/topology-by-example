/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastJoin
public import TopologyByExample.Wip.FiniteT0FastDegreeRows
public import TopologyByExample.Wip.FiniteT0FastFixedCircle
import TopologyByExample.Wip.FiniteT0FastKleinAttachment
import TopologyByExample.Slices.FiniteT0.DimensionRules
import TopologyByExample.Slices.FiniteT0.VanKampenCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point aspherical spaces with prescribed first homology

The two critical edges give a fixed-point model of Euler characteristic zero.
Wedging two copies gives characteristic minus one. In either case the
degree-two attachment adds higher torsion, while the Klein bottle attachment
adds first homology torsion. Both preserve the Euler number.
One or two circles attached to the Higman model give free first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.JoinRows

open FiniteT0 UpperBound CWComplexes PerfectWedge Module Topology

private def Fixed (tf : Bool) (n : ℤ) (perfect : Bool := true) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X) (_ : Topology.IsUpperSet X)
    (_ : Finite X), PerfectWedge.Piece X tf n perfect ∧ FixedPointProperty X

private theorem start : Fixed true 0 := by
  obtain ⟨X, o, f, fp, ⟨e⟩⟩ := Punctured.full_fixedModel
  let : TopologicalSpace X := Topology.upperSet _
  have : Topology.IsUpperSet X := ⟨rfl⟩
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
  refine ⟨X, o, inferInstance, inferInstance, f,
    ⟨inferInstance, ?_, (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero X).mp hz,
      fun _ ↦ nf (dimAtMostOneSpace_trivialFirstHomology_finiteFundamentalGroup
      doubleOverlapCoverFreeFundamentalGroup)⟩, fixedPointProperty_iff.mpr fp⟩
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true ha rfl,
    iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false nh Bool.false_ne_true, iff_of_false nq Bool.false_ne_true,
    iff_of_true tf rfl, iff_of_true h1 rfl⟩

private theorem add {l r q : Bool} {n m : ℤ} (a : Fixed l n)
    {Y : Type} [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y]
    [Finite Y] [PathConnectedSpace Y] [AsphericalSpace Y]
    (first : TrivialFirstHomologySpace Y ↔ q = true)
    (b : FixedPointProperty Y) (tf : TorsionFreeHomologySpace Y ↔ r = true)
    (eu : eulerNumber Y = m) : Fixed (l && r) (n + m - 1) q := by
  obtain ⟨X, _, _, _, _, h, fp⟩ := a
  have := h.connected
  have := t0Space_of_isUpperSet (α := X)
  have := t0Space_of_isUpperSet (α := Y)
  obtain ⟨x, -, mx⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True)
    (a := Classical.arbitrary X) trivial
  obtain ⟨y, -, my⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True)
    (a := Classical.arbitrary Y) trivial
  have hx : IsMax x := fun _ h ↦ mx.2 trivial h
  have hy : IsMax y := fun _ h ↦ my.2 trivial h
  obtain ⟨ht, wide, U, V, p, hw, ⟨i⟩, ⟨j⟩⟩ := axes_data hx hy h.wide
  have := t0Space_of_isUpperSet (α := axes x y)
  refine ⟨axes x y, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨ht, ?_, by rw [PerfectWedge.euler hw i j, h.number, eu], wide⟩,
    FixedWedge.fixed hw i j fp b⟩
  exact agreesRight hw i j h.homotopy inferInstance first tf

private theorem twice : Fixed true (-1) := by
  obtain ⟨X, _, _, _, _, h, fp⟩ := start
  have := h.connected
  have := h.homotopy.aspherical.mpr rfl
  have := h.homotopy.trivialFirstHomology.mpr rfl
  exact add start h.homotopy.trivialFirstHomology fp h.homotopy.torsionFreeHomology h.number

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

private theorem torsion {n : ℤ} (a : Fixed true n) : Fixed false n := by
  obtain ⟨hq, h1, nt⟩ := Degree.homology
  have := hq.pathConnected
  have := Degree.model_aspherical
  have := t0Space_of_isUpperSet (α := Degree.Model)
  have fp : FixedPointProperty Degree.Model := fixedPointProperty_of_rationallyAcyclicSpace _
  simpa using add (r := false) (q := true) a (iff_of_true h1 rfl) fp
    (iff_of_false nt Bool.false_ne_true) (rational_euler hq)

private theorem klein {n : ℤ} (a : Fixed true n) : Fixed false n false := by
  obtain ⟨hq, nh⟩ := KleinAttachment.homology
  have := hq.pathConnected
  have := KleinAttachment.model_aspherical
  have := t0Space_of_isUpperSet (α := KleinAttachment.Model)
  have nt : ¬ TorsionFreeHomologySpace KleinAttachment.Model :=
    fun _ ↦ nh trivialFirstHomology_of_rationallyAcyclic_of_torsionFreeHomology
  have fp : FixedPointProperty KleinAttachment.Model :=
    fixedPointProperty_of_rationallyAcyclicSpace _
  simpa using add (r := false) (q := false) a (iff_of_false nh Bool.false_ne_true) fp
    (iff_of_false nt Bool.false_ne_true) (rational_euler hq)

private theorem pack {tf perfect : Bool} {n : ℤ} (a : Fixed tf n perfect) :
    FixedWedge.profile (values tf perfect) (decide (n = 0)) true true true ∈ realisedRows := by
  obtain ⟨X, _, _, _, _, h, fp⟩ := a
  have := h.connected
  have := t0Space_of_isUpperSet (α := X)
  exact FixedWedge.fixed_mem h.wide fp h.homotopy rfl (by
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, h.number, decide_eq_true_iff])

theorem freeZero : wordRow32 3835176128 ∈ realisedRows := by
  have h := pack (start)
  convert h using 1
  funext i
  fin_cases i <;> rfl

theorem freeNegative : wordRow32 1687692480 ∈ realisedRows := by
  have h := pack (twice)
  convert h using 1
  funext i
  fin_cases i <;> rfl

theorem torsionZero : wordRow32 3298305216 ∈ realisedRows := by
  have h := pack (torsion start)
  convert h using 1
  funext i
  fin_cases i <;> rfl

theorem torsionNegative : wordRow32 1150821568 ∈ realisedRows := by
  have h := pack (torsion twice)
  convert h using 1
  funext i
  fin_cases i <;> rfl

theorem kleinZero : wordRow32 2224563392 ∈ realisedRows := by
  have h := pack (klein start)
  convert h using 1
  funext i
  fin_cases i <;> rfl

theorem kleinNegative : wordRow32 77079744 ∈ realisedRows := by
  have h := pack (klein twice)
  convert h using 1
  funext i
  fin_cases i <;> rfl

open Pi1Cert.Examples MapSearch.FPPModels HigmanAspherical

/-- Join the chosen point to point eight of the fixed-point circle. -/
@[expose] def withCircle (a : Model) (x : a.carrier) : Model :=
  FixedWedge.joined (.ofCode fppCircleElevenCode) a ⟨8, by decide⟩ x

private theorem addCircle (a : Model) (x : a.carrier) (hx : IsMax x)
    [PathConnectedSpace a.carrier] [AsphericalSpace a.carrier]
    [TorsionFreeHomologySpace a.carrier] {n : ℤ} (fp : FixedPointProperty a.carrier)
    (na : ¬ AbelianFundamentalGroupSpace a.carrier) (nf : ¬ FiniteFundamentalGroupSpace a.carrier)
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
  have ab : ¬ AbelianFundamentalGroupSpace (axes c x) := fun h ↦ na
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv j.toHomotopyEquiv).mp
      (hw.symm.abelian_left h))
  have fin : ¬ FiniteFundamentalGroupSpace (axes c x) := fun h ↦ nf
    ((finiteFundamentalGroupSpace_iff_of_homotopyEquiv j.toHomotopyEquiv).mp
      (hw.symm.finite_left h))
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
    (fun h ↦ Bool.false_ne_true (hop_pi1Values.abelianFundamentalGroup.mp h))
    (fun h ↦ Bool.false_ne_true (hop_pi1Values.finiteFundamentalGroup.mp h)) (rational_euler hq)

/-- Attach a second fixed-point circle at the first maximum. -/
@[expose] def second : Model :=
  have : Nonempty first.carrier := oneCircle.1.connected.nonempty
  withCircle first (FixedWedge.firstMax first).val

theorem twoCircles : PerfectWedge.Piece second.carrier true (-1) false ∧
    FixedPointProperty second.carrier := by
  obtain ⟨h, fp⟩ := oneCircle
  have := h.connected
  have := h.homotopy.aspherical.mpr rfl
  have := h.homotopy.torsionFreeHomology.mpr rfl
  exact addCircle first _ (FixedWedge.firstMax first).property fp
    (fun t ↦ Bool.false_ne_true (h.homotopy.abelianFundamentalGroup.mp t))
    (fun t ↦ Bool.false_ne_true (h.homotopy.finiteFundamentalGroup.mp t)) h.number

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

/-- One circle gives Euler characteristic zero. -/
@[expose] def circleZeroModel : Certified 2761434304 :=
  certify first oneCircle (by funext i; fin_cases i <;> rfl)

/-- Two circles give negative Euler characteristic. -/
@[expose] def circleNegativeModel : Certified 613950656 :=
  certify second twoCircles (by funext i; fin_cases i <;> rfl)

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
