/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointedContractionLaws
import all TopologyByExample.Theorems.PointedContractionLaws
import TopologyByExample.Slices.FiniteT0.BundlePart04
import TopologyByExample.Theorems.FiniteCovers
import TopologyByExample.Theorems.FiniteHSpace
import TopologyByExample.Theorems.TinyBundle001
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions and homotopy units for spaces with finitely many open sets

A contraction of a finite T₀ space gives a dismantling to some point, hence
a contraction fixing that point. Lifting through the Kolmogorov quotient
yields a homotopy unit whenever a space with finitely many open sets is
contractible. Conversely, a connected H-space with finitely many open sets
is contractible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace ContinuousMap Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace PointedContractions

/-- A contraction fixing a point of a retract restricts to a pointed contraction
of the retract, by following it with the retraction. -/
theorem of_retract (i : C(X, Y)) (r : C(Y, X)) (hi : LeftInverse r i) (x : X)
    (h : HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y (i x)) {i x}) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toFun := fun p ↦ r (H (p.1, i p.2))
    continuous_toFun := r.continuous.comp
      (H.continuous.comp (continuous_fst.prodMk (i.continuous.comp continuous_snd)))
    map_zero_left := fun y ↦ by rw [H.apply_zero]; exact hi y
    map_one_left := fun y ↦ by rw [H.apply_one]; exact hi x
    prop' := by
      intro t y hy
      have he : y = x := hy
      subst y
      change r (H (t, i x)) = x
      rw [H.eq_fst t (mem_singleton (i x))]
      exact hi x }⟩

/-- All pointed contractions transfer to any retract. -/
theorem all_of_retract (i : C(X, Y)) (r : C(Y, X)) (hi : LeftInverse r i)
    (h : ∀ y : Y, HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y y) {y}) :
    ∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} :=
  fun x ↦ of_retract i r hi x (h (i x))

/-- A point admits a pointed contraction if and only if its image in the
Kolmogorov quotient does. -/
theorem separation_iff (x : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} ↔
      HomotopicRel (ContinuousMap.id (SeparationQuotient X))
        (ContinuousMap.const _ (SeparationQuotient.mk x)) {SeparationQuotient.mk x} := by
  let q : C(X, SeparationQuotient X) :=
    ⟨SeparationQuotient.mk, SeparationQuotient.continuous_mk⟩
  let s := separationQuotientSectionMap x
  have he : s (q x) = x := separationQuotientSection_mk x
  have hr : LeftInverse q s := mk_separationQuotientSection x
  constructor
  · intro h
    apply of_retract s q hr (q x)
    rwa [he]
  rintro ⟨H⟩
  have hs (y : X) : s (q y) ⤳ y :=
    (SeparationQuotient.mk_eq_mk.mp (hr (q y))).specializes
  refine (relative_of_specializes (f := s.comp q) (g := ContinuousMap.id X) x hs he).symm.trans ?_
  exact ⟨{
    toFun := fun p ↦ s (H (p.1, q p.2))
    continuous_toFun := s.continuous.comp
      (H.continuous.comp (continuous_fst.prodMk (q.continuous.comp continuous_snd)))
    map_zero_left := fun y ↦ by rw [H.apply_zero]; rfl
    map_one_left := fun y ↦ by rw [H.apply_one]; exact he
    prop' := by
      intro t y hy
      have hy' : y = x := hy
      subst y
      change s (H (t, q x)) = s (q x)
      rw [H.eq_fst t (mem_singleton (q x))]
      rfl }⟩

/-- A contractible finite T₀ space admits a contraction fixing the final point
of a dismantling. -/
theorem exists_of_finite_t0 [Finite X] [T0Space X] [ContractibleSpace X] :
    ∃ e : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} := by
  classical
  let : Fintype X := Fintype.ofFinite X
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  obtain ⟨e, hd⟩ := FinitePoset.contractibleSpace_iff_exists_dismantles.mp
    (inferInstance : ContractibleSpace X)
  obtain ⟨_, he⟩ := hd.homotopicRel_const
  let i : (Finset.univ : Finset X) ≃ₜ X := FinitePoset.univHomeomorph
  exact ⟨e, of_retract i.symm.toContinuousMap i.toContinuousMap i.apply_symm_apply e he⟩

/-- A contractible space with finitely many open sets admits a pointed contraction
at some point. -/
theorem exists_of_finite_opens [ContractibleSpace X] (h : Finite (Opens X)) :
    ∃ e : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} := by
  have := FiniteOpens.finite_separation h
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have : ContractibleSpace (SeparationQuotient X) := e.contractibleSpace_iff.mp inferInstance
  obtain ⟨p, hp⟩ := exists_of_finite_t0 (X := SeparationQuotient X)
  obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk p
  exact ⟨x, (separation_iff x).mpr hp⟩

end PointedContractions

namespace KolmogorovQuotient

/-- Contractibility is invariant under the Kolmogorov quotient. -/
theorem contractible_iff : ContractibleSpace (SeparationQuotient X) ↔ ContractibleSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact e.contractibleSpace_iff.symm

/-- The Kolmogorov quotient admits pointed contractions at every point precisely
when the original space does. -/
theorem pointed_iff :
    (∀ x : SeparationQuotient X,
      HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ x) {x}) ↔
      ∀ x : X, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ x) {x} := by
  constructor
  · exact fun h x ↦ (PointedContractions.separation_iff x).mpr (h _)
  intro h y
  obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk y
  exact (PointedContractions.separation_iff x).mp (h x)

/-- A multiplication lifts through a section. The lifted translations deform
to the section composed with the quotient map, then to the identity. -/
theorem admitsHSpace_iff :
    AdmitsHSpaceStructure (SeparationQuotient X) ↔ AdmitsHSpaceStructure X := by
  refine ⟨?_, fun h ↦ h.separationQuotient⟩
  rintro ⟨⟨H⟩⟩
  let Q := SeparationQuotient X
  let q : C(X, Q) := ⟨SeparationQuotient.mk, SeparationQuotient.continuous_mk⟩
  obtain ⟨x, hx⟩ := SeparationQuotient.surjective_mk H.e
  change q x = H.e at hx
  let s := separationQuotientSectionMap x
  have he : s (q x) = x := separationQuotientSection_mk x
  have hs (y : X) : s (q y) ⤳ y :=
    (SeparationQuotient.mk_eq_mk.mp (mk_separationQuotientSection x (q y))).specializes
  have lift (f : C(Q, Q)) (K : f.HomotopyRel (ContinuousMap.id Q) {H.e}) :
      HomotopicRel (s.comp (f.comp q)) (ContinuousMap.id X) {x} := by
    refine HomotopicRel.trans ?_ (PointedContractions.relative_of_specializes
      (f := s.comp q) (g := ContinuousMap.id X) x hs he)
    exact ⟨{
      toFun := fun p ↦ s (K (p.1, q p.2))
      continuous_toFun := s.continuous.comp
        (K.continuous.comp (continuous_fst.prodMk (q.continuous.comp continuous_snd)))
      map_zero_left := fun y ↦ by rw [K.apply_zero]; rfl
      map_one_left := fun y ↦ by rw [K.apply_one]; rfl
      prop' := by
        intro t y hy
        have hy' : y = x := hy
        subst y
        exact congrArg s (K.eq_fst t (show q x ∈ ({H.e} : Set Q) from hx)) }⟩
  let m : C(X × X, X) := s.comp (H.hmul.comp (q.prodMap q))
  obtain ⟨L⟩ := lift _ H.eHmul
  obtain ⟨R⟩ := lift _ H.hmulE
  refine ⟨⟨⟨m, x, ?_, L.cast ?_ rfl, R.cast ?_ rfl⟩⟩⟩
  · change s (H.hmul (q x, q x)) = x
    rw [hx, H.hmul_e_e, ← hx, he]
  · apply ContinuousMap.ext
    intro y
    change s (H.hmul (H.e, q y)) = s (H.hmul (q x, q y))
    rw [hx]
  · apply ContinuousMap.ext
    intro y
    change s (H.hmul (q y, H.e)) = s (H.hmul (q y, q x))
    rw [hx]

end KolmogorovQuotient

/-- Contractibility gives a homotopy unit for a space with finitely many open sets. -/
theorem FiniteOpens.admitsHSpace [ContractibleSpace X] (h : Finite (Opens X)) :
    AdmitsHSpaceStructure X := by
  obtain ⟨x, hx⟩ := PointedContractions.exists_of_finite_opens h
  exact FinitePoset.admitsHSpaceStructure_of_homotopicRel_const x hx

/-- A connected H-space with finitely many open sets is contractible. -/
theorem FiniteOpens.contractible [PreconnectedSpace X] [hX : AdmitsHSpaceStructure X]
    (h : Finite (Opens X)) : ContractibleSpace X := by
  have := finite_separation h
  have : PreconnectedSpace (SeparationQuotient X) :=
    SeparationQuotient.surjective_mk.denseRange.preconnectedSpace SeparationQuotient.continuous_mk
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact e.contractibleSpace_iff.mpr
    (contractibleSpace_of_finite_admitsHSpaceStructure hX.separationQuotient)

end TopologyByExample
