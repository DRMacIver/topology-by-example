/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianDeformationUnit
public import TopologyByExample.Theorems.ArtinianAlgebraFixed
import TopologyByExample.Slices.FiniteT0.BundlePart01
import TopologyByExample.Theorems.ArtinianConstructions
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Topology.Homotopy.Path
import Mathlib.Tactic.TypeStar

/-!
# A common finite model for the homotopy and homology properties

The existence of a homotopy unit is invariant under homotopy equivalence
between Artinian spaces. To retain the pointed contraction property one
can also mark a single point witnessing failure in the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap

namespace TopologyByExample.ArtinianSpace

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homotopy equivalence takes a contractible path component into a
contractible path component when the target has open path components. -/
theorem contractible_component_of_equiv [LocallyPathConnectedSpace Y]
    (e : X ≃ₕ Y) (x : X) [ContractibleSpace (pathComponent x)] :
    ContractibleSpace (pathComponent (e x)) := by
  let B := pathComponent (e x)
  let C := pathComponent x
  let i := ContinuousMap.subtypeVal B
  let j := ContinuousMap.subtypeVal C
  let p := FiniteT0.clopenRetraction (IsClopen.pathComponent (e x))
    ⟨e x, mem_pathComponent_self _⟩
  have hp : p.comp i = ContinuousMap.id B :=
    ContinuousMap.ext fun y ↦ FiniteT0.clopenRetraction_apply_subtype
      (IsClopen.pathComponent (e x)) ⟨e x, mem_pathComponent_self _⟩ y
  obtain ⟨H⟩ := e.left_inv
  have h (z : B) : e.symm z.val ∈ C :=
    (show Joined x (e.symm (e x)) from ⟨(H.evalAt x).symm⟩).trans
      (Joined.map z.property e.invFun.continuous)
  let f : C(B, C) := ⟨fun z ↦ ⟨e.symm z.val, h z⟩,
    (e.invFun.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨w, hw⟩ := (contractible_iff_id_nullhomotopic C).mp inferInstance
  obtain ⟨y, hy⟩ := ((show (ContinuousMap.id C).Nullhomotopic from ⟨w, hw⟩).comp_left f).comp_right
    (p.comp (e.toFun.comp j))
  refine (contractible_iff_id_nullhomotopic B).mpr ⟨y, ?_⟩
  rw [← hp]
  exact ((Homotopic.refl p).comp (e.right_inv.symm.comp (.refl i))).trans hy

/-- Among Artinian spaces the existence of an H-space structure depends
only on the homotopy type. -/
theorem unit_iff_of_equiv [ArtinianSpace X] [ArtinianSpace Y] (e : X ≃ₕ Y) :
    AdmitsHSpaceStructure X ↔ AdmitsHSpaceStructure Y := by
  have := alexandrov (X := X)
  have := alexandrov (X := Y)
  rw [unit_iff_contractible_component, unit_iff_contractible_component]
  exact ⟨fun ⟨x, _⟩ ↦ ⟨e x, contractible_component_of_equiv e x⟩,
    fun ⟨y, _⟩ ↦ ⟨e.symm y, contractible_component_of_equiv e.symm y⟩⟩

private theorem directed_preimage {q : X → Y} (hq : Topology.IsInducing q)
    (hs : Function.Surjective q) {U : Set Y} [UltraconnectedSpace U] :
    UltraconnectedSpace (q ⁻¹' U) := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun a b ↦ ?_
  obtain ⟨z, ha, hb⟩ := UltraconnectedSpace.exists_specializes
    (⟨q a.val, a.property⟩ : U) ⟨q b.val, b.property⟩
  obtain ⟨y, hy⟩ := hs z.val
  refine ⟨⟨y, mem_preimage.mpr (hy.symm ▸ z.property)⟩, ?_, ?_⟩
  · apply (subtype_specializes_iff _ _).mpr
    apply hq.specializes_iff.mp
    change q a.val ⤳ q y
    rw [hy]
    exact (subtype_specializes_iff _ _).mp ha
  apply (subtype_specializes_iff _ _).mpr
  apply hq.specializes_iff.mp
  change q b.val ⤳ q y
  rw [hy]
  exact (subtype_specializes_iff _ _).mp hb

private theorem pointed_model [ArtinianSpace X] [T0Space X] {F : Set X} (hf : F.Finite) :
    ∃ S : Set X, S.Finite ∧ F ⊆ S ∧ ∃ r : C(X, S), (∀ y : S, r y.val = y) ∧
      (∀ y : S, UltraconnectedSpace (r ⁻¹' nhdsKer {y})) ∧
      (ContinuousMap.id X).Homotopic ((ContinuousMap.subtypeVal S).comp r) ∧
      ((∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) ↔
        ∀ y : S, HomotopicRel (ContinuousMap.id S) (ContinuousMap.const S y) {y}) := by
  classical
  let bad := {x : X | ¬ HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}}
  obtain ⟨D, hd, hfd, htest⟩ : ∃ D : Set X, D.Finite ∧ F ⊆ D ∧
      (bad.Nonempty → ∃ x ∈ D, x ∈ bad) := by
    by_cases he : bad.Nonempty
    · obtain ⟨x, hx⟩ := he
      exact ⟨insert x F, hf.insert x, subset_insert _ _, fun _ ↦ ⟨x, mem_insert _ _, hx⟩⟩
    exact ⟨F, hf, Subset.rfl, fun h ↦ (he h).elim⟩
  obtain ⟨S, hs, hds, r, hr, hu, hh⟩ := finite_deformation hd
  let i := ContinuousMap.subtypeVal S
  refine ⟨S, hs, hfd.trans hds, r, hr, hu, hh.homotopic,
    PointedContractions.all_of_retract i r hr, fun h x ↦ ?_⟩
  by_contra hn
  obtain ⟨y, hy, hb⟩ := htest ⟨x, hn⟩
  exact hb (lift_pointed r i hr hh ⟨y, hds hy⟩ hy (h _))

open SeparationQuotient Function

/-- An Artinian space has a finite homotopy equivalent T₀ retract agreeing
with it on the algebraic properties, pointed contractions, homotopy units
and covering dimension. One may prescribe a finite set of points of the
Kolmogorov quotient to belong to the finite model. -/
theorem finite_homotopy_agreement [ha : ArtinianSpace X]
    {F : Set (SeparationQuotient X)} (hf : F.Finite) :
    ∃ S : Set (SeparationQuotient X), S.Finite ∧ F ⊆ S ∧ AlgebraicAgreement X S ∧
      (FixedPointProperty X → FixedPointProperty S) ∧
      (∀ n, CoveringDimLe X n ↔ CoveringDimLe S n) ∧
      (ContractibleSpace X ↔ ContractibleSpace S) ∧
      ((∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) ↔
        ∀ y : S, HomotopicRel (ContinuousMap.id S) (ContinuousMap.const S y) {y}) ∧
      (AdmitsHSpaceStructure X ↔ AdmitsHSpaceStructure S) ∧
      ∃ e : X ≃ₕ S, ∀ y : S, e (e.symm y) = y := by
  classical
  have := separationQuotient_iff.mpr ha
  have := alexandrov (X := X)
  let Q := SeparationQuotient X
  let q : C(X, Q) := ⟨SeparationQuotient.mk, continuous_mk⟩
  let f := surjInv (surjective_mk (X := X))
  have he (z : Q) : SeparationQuotient.mk (f z) = z := surjInv_eq surjective_mk z
  have hc : Continuous f := isInducing_mk.continuous_iff.mpr
    (show Continuous (SeparationQuotient.mk ∘ f) by
      rw [show SeparationQuotient.mk ∘ f = id from funext he]
      exact continuous_id)
  let s : C(Q, X) := ⟨f, hc⟩
  have hq : (ContinuousMap.id X).Homotopic (s.comp q) :=
    SpecializationContractions.homotopic_of_specializes fun x ↦
      (mk_eq_mk.mp (he (q x))).specializes'
  obtain ⟨S, hs, hfs, R, hR, hU, hH, hpt⟩ := pointed_model hf
  have : Finite S := hs
  have : ArtinianSpace S := of_isInducing Topology.IsInducing.subtypeVal
  let j := ContinuousMap.subtypeVal S
  let i := s.comp j
  let r := R.comp q
  have hr (y : S) : r (i y) = y := (congrArg R (he y.val)).trans (hR y)
  have hom : (ContinuousMap.id X).Homotopic (i.comp r) :=
    hq.trans ((Homotopic.refl s).comp (hH.comp (.refl q)))
  have hu (y : S) : UltraconnectedSpace (r ⁻¹' nhdsKer {y}) := by
    have := hU y
    exact directed_preimage isInducing_mk surjective_mk (U := R ⁻¹' nhdsKer {y})
  let e : X ≃ₕ S := ⟨r, i, hom.symm, by
    rw [show r.comp i = ContinuousMap.id S from ContinuousMap.ext hr]⟩
  have hj (x : X) : Joined x (i (r x)) := ⟨hom.some.evalAt x⟩
  have halg : AlgebraicAgreement X S := AlgebraicAgreement.of_retraction r i hr hj
    (test_bijective r i hr (fun g ↦ hom.comp (.refl g)))
    (fun R _ ↦ iso_of_principal R r (fun y ↦ ⟨i y, hr y⟩) hu)
  exact ⟨S, hs, hfs, halg, fun _ ↦ FixedPointProperty.of_retraction r i hr,
    dimension_iff r i hr hu, e.contractibleSpace_iff,
    KolmogorovQuotient.pointed_iff.symm.trans hpt, unit_iff_of_equiv e, e, hr⟩

end TopologyByExample.ArtinianSpace
