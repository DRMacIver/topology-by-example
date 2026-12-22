/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAlgebraFixed
public import TopologyByExample.Theorems.ArtinianUnitFixed
import TopologyByExample.Theorems.ArtinianFiniteUnit
import all TopologyByExample.Theorems.PointedContractionLaws
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.ArtinianConstructions
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Compact coherent Artinian spaces and their finite retracts

The finite retraction by specialisation deforms the space onto the retract
while fixing it pointwise. This lifts homotopy units and pointed contractions
on the retract back to the space. A suitable single retract therefore detects
all the homotopy, homology and fixed-point properties at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap

namespace TopologyByExample.ArtinianSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

section Lift

variable (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
  (hsp : ∀ x, x ⤳ i (r x))

include hr hsp

private theorem lift_relative {f : C(Y, Y)} (e : Y)
    (K : f.HomotopyRel (ContinuousMap.id Y) {e}) :
    HomotopicRel (i.comp (f.comp r)) (ContinuousMap.id X) {i e} := by
  refine HomotopicRel.trans ?_ (PointedContractions.relative_of_specializes
    (f := ContinuousMap.id X) (g := i.comp r) (i e) hsp (congrArg i (hr e)).symm).symm
  exact ⟨{
    toFun := fun p ↦ i (K (p.1, r p.2))
    continuous_toFun := i.continuous.comp
      (K.continuous.comp (continuous_fst.prodMk (r.continuous.comp continuous_snd)))
    map_zero_left := fun y ↦ by rw [K.apply_zero]; rfl
    map_one_left := fun y ↦ by rw [K.apply_one]; rfl
    prop' := by
      rintro t _ rfl
      exact congrArg i (K.eq_fst t (show r (i e) ∈ ({e} : Set Y) from hr e)) }⟩

/-- Contractions based at a point of the retract pass in both directions. -/
theorem pointed_iff (e : Y) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X (i e)) {i e} ↔
      HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y e) {e} := by
  refine ⟨PointedContractions.of_retract i r hr e, fun h ↦ ?_⟩
  obtain ⟨K⟩ := h.symm
  exact (lift_relative r i hr hsp e K).symm

/-- A homotopy unit on a retract lifts if each point specialises to its image. -/
theorem lift_unit [h : AdmitsHSpaceStructure Y] : AdmitsHSpaceStructure X := by
  obtain ⟨H⟩ := h.out
  let m : C(X × X, X) := i.comp (H.hmul.comp (r.prodMap r))
  obtain ⟨L⟩ := lift_relative r i hr hsp H.e H.eHmul
  obtain ⟨R⟩ := lift_relative r i hr hsp H.e H.hmulE
  refine ⟨⟨⟨m, i H.e, ?_, L.cast ?_ rfl, R.cast ?_ rfl⟩⟩⟩
  · change i (H.hmul (r (i H.e), r (i H.e))) = i H.e
    rw [hr, H.hmul_e_e]
  · apply ContinuousMap.ext
    intro y
    change i (H.hmul (H.e, r y)) = i (H.hmul (r (i H.e), r y))
    rw [hr]
  · apply ContinuousMap.ext
    intro y
    change i (H.hmul (r y, H.e)) = i (H.hmul (r y, r (i H.e)))
    rw [hr]

/-- Such a retract of an Artinian T₀ space detects the fixed-point property. -/
theorem fixed_iff [ArtinianSpace X] [T0Space X] :
    FixedPointProperty X ↔ FixedPointProperty Y := by
  refine ⟨fun _ ↦ FixedPointProperty.of_retraction r i hr, fun h ↦ ⟨fun f hf ↦ ?_⟩⟩
  obtain ⟨y, hy⟩ := h.out (fun y ↦ r (f (i y))) (r.continuous.comp (hf.comp i.continuous))
  have hfy := hsp (f (i y))
  rw [hy] at hfy
  exact fixed_of_specializes hf hfy

/-- Every principal open pulls back to the principal open of the chosen representative. -/
theorem principal_preimage (a : Y) :
    r ⁻¹' nhdsKer {a} = nhdsKer {i a} := by
  ext x
  rw [mem_preimage, mem_nhdsKer_singleton, mem_nhdsKer_singleton]
  refine ⟨fun h ↦ (hsp x).trans (h.map i.continuous), fun h ↦ ?_⟩
  simpa only [hr] using h.map r.continuous

end Lift

/-- Any finite set in a compact coherent Artinian T₀ space lies in a finite
retract detecting all the listed properties simultaneously. -/
theorem finite_exact_retract [ArtinianSpace X] [T0Space X] [CompactSpace X] [CoherentSpace X]
    {F : Set X} (hf : F.Finite) :
    ∃ S : Set X, S.Finite ∧ F ⊆ S ∧ AlgebraicAgreement X S ∧
      (FixedPointProperty X ↔ FixedPointProperty S) ∧
      (∀ n, CoveringDimLe X n ↔ CoveringDimLe S n) ∧
      (ContractibleSpace X ↔ ContractibleSpace S) ∧
      ((∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) ↔
        ∀ y : S, HomotopicRel (ContinuousMap.id S) (ContinuousMap.const S y) {y}) ∧
      (AdmitsHSpaceStructure X ↔ AdmitsHSpaceStructure S) ∧
      ∃ r : C(X, S), (∀ y : S, r y.val = y) ∧ ∀ x, x ⤳ (r x).val := by
  classical
  have := alexandrov (X := X)
  let bad := {x : X | ¬ HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}}
  obtain ⟨D, hd, hfd, htest⟩ : ∃ D : Set X, D.Finite ∧ F ⊆ D ∧
      (bad.Nonempty → ∃ x ∈ D, x ∈ bad) := by
    by_cases he : bad.Nonempty
    · obtain ⟨x, hx⟩ := he
      exact ⟨insert x F, hf.insert x, subset_insert _ _, fun _ ↦ ⟨x, mem_insert _ _, hx⟩⟩
    exact ⟨F, hf, Subset.rfl, fun h ↦ (he h).elim⟩
  obtain ⟨S, hs, hds, e, he, hsp⟩ := finite_retraction hd
  have : Finite S := hs
  let i := ContinuousMap.subtypeVal S
  let r := e.toFun
  have hj (x : X) : Joined x (i (r x)) := by
    obtain ⟨H⟩ := SpecializationContractions.homotopic_of_specializes
      (f := ContinuousMap.id X) (g := i.comp r) hsp
    exact ⟨⟨⟨fun t ↦ H (t, x), H.continuous.comp (continuous_id.prodMk continuous_const)⟩,
      H.apply_zero x, H.apply_one x⟩⟩
  have hu (y : S) : UltraconnectedSpace (r ⁻¹' nhdsKer {y}) := by
    rw [principal_preimage r i he hsp]
    refine ultraconnectedSpace_iff_exists_specializes.mpr fun a b ↦ ?_
    exact ⟨⟨i y, subset_nhdsKer (mem_singleton _)⟩,
      (subtype_specializes_iff _ _).mpr (mem_nhdsKer_singleton.mp a.property),
      (subtype_specializes_iff _ _).mpr (mem_nhdsKer_singleton.mp b.property)⟩
  have hhom := SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.id X) (g := i.comp r) hsp
  have halg : AlgebraicAgreement X S := AlgebraicAgreement.of_retraction r i he hj
    (test_bijective r i he (fun f ↦ hhom.comp (.refl f)))
    (fun R _ ↦ iso_of_principal R r (fun y ↦ ⟨i y, he y⟩) hu)
  refine ⟨S, hs, hfd.trans hds, halg, fixed_iff r i he hsp, dimension_iff r i he hu,
    e.contractibleSpace_iff, ⟨PointedContractions.all_of_retract i r he, ?_⟩,
    ⟨fun _ ↦ unit_retract r i he hj, fun _ ↦ lift_unit r i he hsp⟩, r, he, hsp⟩
  intro h x
  by_contra hn
  obtain ⟨y, hy, hb⟩ := htest ⟨x, hn⟩
  exact hb ((pointed_iff r i he hsp ⟨y, hds hy⟩).mpr (h _))

/-- A compact coherent contractible Artinian space admits a homotopy unit. -/
theorem unit_of_compact_coherent [ha : ArtinianSpace X] [hk : CompactSpace X]
    [hc : CoherentSpace X] [ht : ContractibleSpace X] : AdmitsHSpaceStructure X := by
  have := separationQuotient_iff.mpr ha
  have := KolmogorovQuotient.compactSpace_iff.mpr hk
  have := KolmogorovQuotient.coherentSpace_iff.mpr hc
  obtain ⟨S, hs, -, -, -, -, hcon, -, hu, -⟩ :=
    finite_exact_retract (finite_empty (α := SeparationQuotient X))
  have : Finite S := hs
  have := hcon.mp (KolmogorovQuotient.contractible_iff.mpr ht)
  exact KolmogorovQuotient.admitsHSpace_iff.mp (hu.mpr (FiniteOpens.admitsHSpace inferInstance))

end TopologyByExample.ArtinianSpace
