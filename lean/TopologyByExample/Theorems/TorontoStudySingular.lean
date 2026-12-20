/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoStudyPartition
public import TopologyByExample.Theorems.TorontoTypes
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Separating weak and strong quasi-minimality at singular cardinals

Matthews and McMaster asked in Problem 1 of their 1994 paper
for weakly quasi-minimal examples that are not strongly quasi-minimal.
In the non-T₀ case the exact spectrum is the singular cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoStudy

variable (X : Type u) [Infinite X]

/-- Every infinite set can be partitioned into small sets indexed
by the cofinality of its cardinality. -/
public theorem exists_small_partition :
    ∃ (I : Type u) (p : X → I), Function.Surjective p ∧ #I = (#X).ord.cof ∧
      ∀ i, #{x | p x = i} < #X := by
  classical
  let J := (#X).ord.ToType
  have hj : #J = #X := mk_ord_toType _
  let e : X ≃ J := Classical.choice (Cardinal.eq.mp hj.symm)
  obtain ⟨C, hc, hC⟩ := Order.exists_cof_eq J
  rw [Ordinal.cof_toType] at hC
  have h (y : J) : ∃ i : C, y ≤ i.val := by
    obtain ⟨i, hi, hy⟩ := hc y
    exact ⟨⟨i, hi⟩, hy⟩
  choose f hf using h
  let p (x : X) : C := if hx : e x ∈ C then ⟨e x, hx⟩ else f (e x)
  have hp (x : X) : e x ≤ (p x).val := by
    unfold p
    split
    · exact le_rfl
    · exact hf _
  refine ⟨C, p, ?_, hC, fun i ↦ ?_⟩
  · intro i
    refine ⟨e.symm i.val, ?_⟩
    simp only [p, e.apply_symm_apply, i.property, dite_true, Subtype.coe_eta]
  · have hsub : e '' {x | p x = i} ⊆ Iic i.val := by
      rintro _ ⟨x, hx, rfl⟩
      change e x ≤ i.val
      rw [← (show p x = i from hx)]
      exact hp x
    rw [← mk_image_eq e.injective]
    exact (mk_le_mk_of_subset hsub).trans_lt ((mk_Iic_lt i.val
      (by rw [hj, Ordinal.type_toType]) ((aleph0_le_mk X).trans_eq hj.symm)).trans_eq hj)

/-- A non-T₀ weakly quasi-minimal space failing to be Toronto exists
on a given infinite set precisely at a singular cardinal. -/
public theorem exists_weak_nonT0_not_toronto_iff :
    (∃ t : TopologicalSpace X, letI := t
      WeaklyQuasiMinimal X ∧ ¬ T0Space X ∧ ¬ TorontoSpace X) ↔ (#X).IsSingular := by
  constructor
  · rintro ⟨t, h, ht, hs⟩
    let := t
    exact ⟨aleph0_le_mk X, fun he ↦ hs (have := h.indiscrete_of_regular ht he
      TorontoSpace.of_indiscrete)⟩
  · intro hc
    obtain ⟨I, p, _, he, hs⟩ := exists_small_partition X
    let : TopologicalSpace I := ⊥
    let : DiscreteTopology I := ⟨rfl⟩
    let t := TopologicalSpace.induced p (⊥ : TopologicalSpace I)
    let := t
    have hp : IsInducing p := ⟨rfl⟩
    have hi := he.trans_lt hc.cof_ord_lt
    have ht : ¬ T0Space X := by
      intro h
      exact hi.not_ge (mk_le_of_injective (f := p) fun _ _ hxy ↦
        (hp.inseparable_iff.mp (Inseparable.of_eq hxy)).eq)
    refine ⟨t, weak_of_partition hp he hi hs, ht, fun h ↦ ?_⟩
    have htop := TorontoSpace.indiscrete_of_not_t0 ht (not_finite_iff_infinite.mpr inferInstance)
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    have hall : {y | p y = p x} = Set.univ := eq_univ_of_forall fun y ↦
      (hp.inseparable_iff.mpr ((TopologicalSpace.indiscrete_iff_forall_inseparable.mp htop)
        y x)).eq
    exact (hs (p x)).ne ((congrArg (fun s : Set X ↦ #s) hall).trans mk_univ)

/-- In particular the countable limit aleph separates the two notions. -/
public theorem exists_weak_not_toronto_aleph_omega (h : #X = Cardinal.aleph Ordinal.omega0) :
    ∃ t : TopologicalSpace X, letI := t
      WeaklyQuasiMinimal X ∧ ¬ T0Space X ∧ ¬ TorontoSpace X :=
  (exists_weak_nonT0_not_toronto_iff X).mpr (by rw [h]; exact isSingular_aleph_omega0)

end TorontoStudy
end TopologyByExample
