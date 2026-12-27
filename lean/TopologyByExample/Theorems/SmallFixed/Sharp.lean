/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Slices.FiniteT0.WitnessesCore
public import TopologyByExample.Spaces.ElevenCircle.Homotopy
public import TopologyByExample.Spaces.TenSphere.Model
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SmallFixed.Nine
public import TopologyByExample.Theorems.SmallFixed.Potentials
import TopologyByExample.Theorems.ArtinianAlgebraFixed
import TopologyByExample.Theorems.ArtinianQuotient
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.LeafBundle001

/-!
# Sharp size bounds for finite fixed-point spaces

We identify three thresholds, counting only topologically
distinguishable points. A finite fixed-point space needs nine to
fail contractibility, ten to fail rational acyclicity, and eleven
to fail simple connectivity. The last two bounds are attained by
models of the two-sphere and circle respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.SmallFixed

/-! ## Size bounds for finite partial orders with the fixed-point property

Beat-point deletion gives a contractible upper-set space through eight
points and a contractible order complex through nine. Through ten points
the space, equivalently its order complex, is simply connected.
-/

section

open Set Function

open McCord McCord.Realization Topology ContinuousMap

variable {P : Type*} [PartialOrder P] [Finite P]

theorem reduction (h : OrderFixedPointProperty P) :
    ∃ c : Finset P, Nat.card c ≤ Nat.card P ∧ (Core c ∨ Nonempty (Unique c)) ∧
      Nonempty (WithUpperSet P ≃ₕ WithUpperSet c) := by
  classical
  let : Fintype P := Fintype.ofFinite P
  obtain ⟨c, e, he⟩ := exists_dismantles_core (Finset.univ : Finset P)
  have hf := (orderFixedPointProperty_iff_of_dismantles e).mp h
  have hn : Nonempty c := ⟨(hf id (fun _ _ h ↦ h)).choose⟩
  refine ⟨c, Nat.card_le_card_of_injective _ (Subtype.val_injective), ?_, ?_⟩
  · rcases subsingleton_or_nontrivial c with hs|hs
    · exact .inr ⟨⟨Classical.inhabited_of_nonempty hn, fun _ ↦ Subsingleton.elim _ _⟩⟩
    exact .inl ⟨hf, hasNoBeatPointIn_iff.mp he, hs⟩
  let _ := Topology.upperSet P
  exact ⟨(Topology.IsUpperSet.WithUpperSetHomeomorph (α := P)).toHomotopyEquiv.trans
    ((homotopyEquivOfDismantles e).trans
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := c)).symm.toHomotopyEquiv)⟩

/-- Through eight points the upper-set space is contractible. -/
theorem upper_contractible (h : OrderFixedPointProperty P) (hc : Nat.card P ≤ 8) :
    ContractibleSpace (WithUpperSet P) := by
  obtain ⟨c, hcard, hcore, ⟨e⟩⟩ := reduction h
  have : Unique c := (hcore.resolve_left fun s ↦ by have := s.nine; omega).some
  have : Unique (WithUpperSet c) := inferInstanceAs (Unique c)
  exact e.contractibleSpace

/-- Through nine points the order complex is contractible. -/
theorem realization_contractible (h : OrderFixedPointProperty P) (hc : Nat.card P ≤ 9) :
    ContractibleSpace (OfFinite P) := by
  obtain ⟨c, hcard, hcore, ⟨e⟩⟩ := reduction h
  let : Fintype P := Fintype.ofFinite P
  let : Fintype c := Fintype.ofFinite c
  have hf : ContractibleSpace (OfFinite c) := by
    rcases hcore with s|s
    · exact s.weak (hcard.trans hc)
    have : Unique (WithUpperSet c) := s.some
    have : ContractibleSpace (WithUpperSet c) := by infer_instance
    exact contractibleSpace_of_upperSet
  exact (CWComplexes.contractibleSpace_iff_of_homotopyEquiv
    (homotopyEquivOfUpperSet e)).mpr hf

/-- Through ten points the upper-set space is simply connected. -/
theorem upper_simplyConnected (h : OrderFixedPointProperty P) (hc : Nat.card P ≤ 10) :
    SimplyConnectedSpace (WithUpperSet P) := by
  obtain ⟨c, hcard, hcore, ⟨e⟩⟩ := reduction h
  apply e.simplyConnectedSpace_iff.mpr
  rcases hcore with s|s
  · have : Finite (WithUpperSet c) := inferInstanceAs (Finite c)
    exact Core.simplyConnected (P := WithUpperSet c) ⟨s.fp, s.bare, s.big⟩ (hcard.trans hc)
  have : Unique (WithUpperSet c) := s.some
  exact CWComplexes.contractible_simplyConnected

/-- Consequently the order complex is simply connected through ten points. -/
theorem realization_simplyConnected (h : OrderFixedPointProperty P) (hc : Nat.card P ≤ 10) :
    SimplyConnectedSpace (OfFinite P) := by
  let : Fintype P := Fintype.ofFinite P
  exact (weakComparison (α := P)).simplyConnectedSpace_iff.mpr (upper_simplyConnected h hc)

end

/-! ## Three size bounds without separation hypotheses

The fixed-point property descends to the Kolmogorov quotient, which
preserves homotopy type. Thus the size bounds hold even when counting
only topologically distinguishable points.
-/

section

open Set Function

open Topology McCord McCord.Realization

variable {X : Type*} [TopologicalSpace X]

/-- The fixed-point property descends to the Kolmogorov quotient. -/
theorem quotient_fixed [FixedPointProperty X] : FixedPointProperty (SeparationQuotient X) :=
  FixedPointProperty.of_retraction
    (X := X) ⟨SeparationQuotient.mk, SeparationQuotient.continuous_mk⟩
    ⟨KolmogorovQuotient.mkSection, KolmogorovQuotient.continuous_mkSection⟩
    KolmogorovQuotient.mk_mkSection

section Quotient

variable [Finite (SeparationQuotient X)] [FixedPointProperty X]

/-- The upper-set bound also applies after identifying topologically indistinguishable points. -/
theorem quotient_contractible (hc : Nat.card (SeparationQuotient X) ≤ 8) :
    ContractibleSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  let := specializationOrder (SeparationQuotient X)
  have := FiniteT0.isUpperSet_specializationOrder (SeparationQuotient X)
  let f := Topology.IsUpperSet.WithUpperSetHomeomorph (α := SeparationQuotient X)
  have h := upper_contractible (fixedPointProperty_iff.mp quotient_fixed) hc
  have := f.contractibleSpace_iff.mp h
  exact e.contractibleSpace

/-- Simple connectivity up to ten distinguishable points. -/
theorem quotient_simplyConnected (hc : Nat.card (SeparationQuotient X) ≤ 10) :
    SimplyConnectedSpace X := by
  let := specializationOrder (SeparationQuotient X)
  have := FiniteT0.isUpperSet_specializationOrder (SeparationQuotient X)
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := SeparationQuotient X)
  exact KolmogorovQuotient.simplyConnectedSpace_iff.mp
    (e.toHomotopyEquiv.simplyConnectedSpace_iff.mp
      (upper_simplyConnected (fixedPointProperty_iff.mp quotient_fixed) hc))

/-- The contractible order complex gives weak contractibility and acyclicity. -/
theorem quotient_weak (hc : Nat.card (SeparationQuotient X) ≤ 9) :
    LocalHomotopy.WeakContractible X ∧ AcyclicSpace X ∧ RationallyAcyclicSpace X := by
  let := specializationOrder (SeparationQuotient X)
  have := FiniteT0.isUpperSet_specializationOrder (SeparationQuotient X)
  let : Fintype (SeparationQuotient X) := Fintype.ofFinite _
  have h := realization_contractible (fixedPointProperty_iff.mp quotient_fixed) hc
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := SeparationQuotient X)
  let k := weakComparison (α := SeparationQuotient X)
  have hs := k.simplyConnectedSpace_iff.mp CWComplexes.contractible_simplyConnected
  have ha := k.asphericalSpace_iff.mp CWComplexes.contractible_aspherical
  have hw : LocalHomotopy.WeakContractible (WithUpperSet (SeparationQuotient X)) :=
    ForbiddenTriples.weakContractible_of_simplyConnected_aspherical
  refine ⟨KolmogorovQuotient.weakContractible_iff.mp (hw.of_equiv e.symm.toHomotopyEquiv),
    KolmogorovQuotient.acyclicSpace_iff.mp ?_,
    KolmogorovQuotient.rationallyAcyclicSpace_iff.mp ?_⟩
  · exact (CWComplexes.acyclicSpace_iff_of_homotopyEquiv e.toHomotopyEquiv).mp
      (k.acyclicSpace_iff.mp CWComplexes.contractible_acyclic)
  exact (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e.toHomotopyEquiv).mp
    (k.rationallyAcyclicSpace_iff.mp CWComplexes.contractible_rationallyAcyclic)

end Quotient

variable [Finite X] [FixedPointProperty X]

omit [FixedPointProperty X] in
theorem quotient_card : Nat.card (SeparationQuotient X) ≤ Nat.card X :=
  Nat.card_le_card_of_surjective _ SeparationQuotient.surjective_mk

/-- A finite fixed-point space on at most eight points is contractible. -/
theorem contractible (hc : Nat.card X ≤ 8) : ContractibleSpace X :=
  quotient_contractible (quotient_card.trans hc)

/-- A finite fixed-point space on at most nine points is weakly contractible. -/
theorem weaklyContractible (hc : Nat.card X ≤ 9) : LocalHomotopy.WeakContractible X :=
  (quotient_weak (quotient_card.trans hc)).1

/-- Integral homology vanishes in positive degrees through the nine-point bound. -/
theorem acyclic (hc : Nat.card X ≤ 9) : AcyclicSpace X :=
  (quotient_weak (quotient_card.trans hc)).2.1

/-- Rational acyclicity through the nine-point bound. -/
theorem rationallyAcyclic (hc : Nat.card X ≤ 9) : RationallyAcyclicSpace X :=
  (quotient_weak (quotient_card.trans hc)).2.2

/-- A finite fixed-point space on at most ten points is simply connected. -/
theorem simplyConnected (hc : Nat.card X ≤ 10) : SimplyConnectedSpace X :=
  quotient_simplyConnected (quotient_card.trans hc)

/-- At least nine points are needed for failure of contractibility. -/
theorem nine_le (h : ¬ ContractibleSpace X) : 9 ≤ Nat.card X :=
  by_contra fun hn ↦ h (contractible (by omega))

/-- At least ten points are needed for failure of rational acyclicity. -/
theorem ten_le (h : ¬ RationallyAcyclicSpace X) : 10 ≤ Nat.card X :=
  by_contra fun hn ↦ h (rationallyAcyclic (by omega))

/-- At least eleven points are needed for failure of simple connectivity. -/
theorem eleven_le (h : ¬ SimplyConnectedSpace X) : 11 ≤ Nat.card X :=
  by_contra fun hn ↦ h (simplyConnected (by omega))

end

/-! ## Least sizes of finite fixed-point models

The least size for failure of contractibility, rational acyclicity or
simple connectivity is respectively nine, ten or eleven. The latter
two bounds are attained by models of the two-sphere and the circle.
-/

section

open Set Function

open McCord McCord.Realization ContinuousMap Witnesses Pi1Cert.Examples MapSearch.FPPModels

local notation "S²" => Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

/-- Cardinalities of finite fixed-point spaces with a specified property. -/
def sizes (p : ∀ (X : Type) [TopologicalSpace X], Prop) : Set ℕ :=
  {n | ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X),
    Nat.card X = n ∧ FixedPointProperty X ∧ p X}

/-- Cardinalities of finite fixed-point orders whose order complex has
the homotopy type of a given space. -/
def models (Y : Type) [TopologicalSpace Y] : Set ℕ :=
  {n | ∃ (P : Type) (_ : PartialOrder P) (_ : Finite P),
    Nat.card P = n ∧ OrderFixedPointProperty P ∧ Nonempty (OfFinite P ≃ₕ Y)}

/-- The existing nine-point fixed-point example really is a core. -/
theorem nine_core : Core core01.Space := by
  refine ⟨core01_fpp, ?_, ?_⟩
  · decide +kernel
  exact ⟨⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide +kernel⟩⟩

theorem nine_not_contractible : ¬ ContractibleSpace core01.Space := by
  have := nine_core.big
  exact not_contractibleSpace_of_nontrivial nine_core.bare

theorem ten_not_rationallyAcyclic : ¬ RationallyAcyclicSpace TenSphere.order.Space := by
  intro h
  have := h.vanish 2 (by decide)
  obtain ⟨e⟩ := TenSphere.free ℚ 2 (Or.inr rfl)
  exact not_subsingleton ℚ e.toEquiv.symm.subsingleton

/-- The least size of a finite noncontractible space with the fixed-point property. -/
theorem least_not_contractible : IsLeast (sizes (fun X _ ↦ ¬ ContractibleSpace X)) 9 := by
  refine ⟨⟨core01.Space, inferInstance, inferInstance, ?_, fixedPointProperty_iff.mpr core01_fpp,
    nine_not_contractible⟩, ?_⟩
  · rw [Nat.card_eq_fintype_card, Code.card_space]
    rfl
  rintro n ⟨X, t, h, rfl, hf, hn⟩
  exact nine_le hn

/-- The least size of a finite fixed-point space that is not rationally acyclic. -/
theorem least_not_rationallyAcyclic :
    IsLeast (sizes (fun X _ ↦ ¬ RationallyAcyclicSpace X)) 10 := by
  refine ⟨⟨TenSphere.order.Space, inferInstance, inferInstance, ?_, TenSphere.fpp,
    ten_not_rationallyAcyclic⟩, ?_⟩
  · rw [Nat.card_eq_fintype_card, TenSphere.fixed_sphere.1]
  rintro n ⟨X, t, h, rfl, hf, hn⟩
  exact ten_le hn

/-- The least size of a finite fixed-point space that is not simply connected. -/
theorem least_not_simplyConnected :
    IsLeast (sizes (fun X _ ↦ ¬ SimplyConnectedSpace X)) 11 := by
  refine ⟨⟨fppCircleElevenCode.Space, inferInstance, inferInstance, ?_,
    fppCircleEleven_fixedPointProperty, fppCircleEleven_not_simplyConnected⟩, ?_⟩
  · rw [Nat.card_eq_fintype_card, ElevenCircle.fixed_circle.1]
  rintro n ⟨X, t, h, rfl, hf, hn⟩
  exact eleven_le hn

/-- Ten is the exact minimum for a fixed-point model of the two-sphere. -/
theorem least_sphere : IsLeast (models S²) 10 := by
  refine ⟨⟨TenSphere.order.Space, inferInstance, inferInstance, ?_, TenSphere.order_fpp,
    ?_⟩, ?_⟩
  · rw [Nat.card_eq_fintype_card, TenSphere.fixed_sphere.1]
  · let R (_ : Fintype TenSphere.order.Space) := Nonempty (Realization TenSphere.order.Space ≃ₕ S²)
    exact (congrArg R (Subsingleton.elim (inferInstance : Fintype TenSphere.order.Space)
      (Fintype.ofFinite _))).mp ⟨TenSphere.sphere.toHomotopyEquiv⟩
  rintro n ⟨P, t, h, rfl, hf, ⟨e⟩⟩
  by_contra! hn
  have := realization_contractible hf (by omega)
  have : ContractibleSpace S² := e.symm.contractibleSpace
  have : RationallyAcyclicSpace S² := CWComplexes.contractible_rationallyAcyclic
  have := this.vanish 2 (by decide)
  exact not_subsingleton ℚ (singularHomologySphereEquiv ℚ).2.2.1.toEquiv.symm.subsingleton

/-- Eleven is the exact minimum for a fixed-point model of the circle. -/
theorem least_circle : IsLeast (models Circle) 11 := by
  refine ⟨⟨fppCircleElevenCode.Space, inferInstance, inferInstance, ?_,
    fppCircleEleven_orderFixedPointProperty, ⟨ElevenCircle.circleEquiv⟩⟩, ?_⟩
  · rw [Nat.card_eq_fintype_card, ElevenCircle.fixed_circle.1]
  rintro n ⟨P, t, h, rfl, hf, ⟨e⟩⟩
  by_contra! hn
  have hcircle := e.simplyConnectedSpace_iff.mp (realization_simplyConnected hf (by omega))
  have hu := ElevenCircle.circleEquiv.simplyConnectedSpace_iff.mpr hcircle
  let : Fintype fppCircleElevenCode.Space := Fintype.ofFinite _
  let f := Topology.IsUpperSet.WithUpperSetHomeomorph (α := fppCircleElevenCode.Space)
  exact fppCircleEleven_not_simplyConnected (f.toHomotopyEquiv.simplyConnectedSpace_iff.mp
    ((weakComparison (α := fppCircleElevenCode.Space)).simplyConnectedSpace_iff.mp hu))

end

end TopologyByExample.FinitePoset.SmallFixed
