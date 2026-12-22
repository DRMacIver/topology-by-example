/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFibres
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Prescribed sizes of indistinguishability classes

An onto inducing map to a T₀ space displays its domain as a union of
indiscrete fibres. The fibre sizes can be prescribed independently.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- The map `p` presents `Y` as a disjoint union of nonempty indiscrete
fibres of cardinalities `m`, with topology induced from `X`. -/
structure IndiscreteFibres (m : X → Cardinal.{u}) (p : Y → X) : Prop where
  /-- The topology on the total space is induced from the base. -/
  inducing : IsInducing p
  /-- Every point has a nonempty fibre. -/
  surjective : Surjective p
  /-- The prescribed number of points above each point of the base. -/
  size : ∀ x, #{y // p y = x} = m x

namespace IndiscreteFibres

/-- Every positive assignment of cardinalities can be realised. -/
theorem exists_with_sizes (m : X → Cardinal.{u}) (hm : ∀ x, 0 < m x) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (p : Y → X), IndiscreteFibres m p := by
  let Z := Σ x, (m x).out
  let p : Z → X := Sigma.fst
  let : TopologicalSpace Z := induced p inferInstance
  refine ⟨Z, inferInstance, p, ⟨rfl⟩, ?_, ?_⟩
  · intro x
    have h : Nonempty (m x).out := mk_ne_zero_iff.mp (by rw [mk_out]; exact (hm x).ne')
    exact ⟨⟨x, Classical.arbitrary _⟩, rfl⟩
  intro x
  let f : (m x).out → {z // p z = x} := fun v ↦ ⟨⟨x, v⟩, rfl⟩
  have hf : Bijective f := by
    refine ⟨fun _ _ e ↦ eq_of_heq (Sigma.mk.inj (congrArg Subtype.val e)).2, ?_⟩
    rintro ⟨⟨i, v⟩, h⟩
    change i = x at h
    subst i
    exact ⟨v, rfl⟩
  exact (mk_congr (Equiv.ofBijective f hf)).symm.trans (mk_out _)

/-- The Kolmogorov quotient exhibits a space as indiscrete fibres. -/
theorem quotient (Y : Type u) [TopologicalSpace Y] :
    IndiscreteFibres (fun x ↦ #{y : Y // SeparationQuotient.mk y = x})
      (SeparationQuotient.mk : Y → SeparationQuotient Y) :=
  ⟨SeparationQuotient.isInducing_mk, SeparationQuotient.surjective_mk, fun _ ↦ rfl⟩

variable (h : IndiscreteFibres m p)

include h

/-- Every fibre is inhabited. -/
theorem nonempty (x : X) : Nonempty {y // p y = x} := by
  obtain ⟨y, hy⟩ := h.surjective x
  exact ⟨⟨y, hy⟩⟩

/-- Every fibre has positive cardinality. -/
theorem positive (x : X) : 0 < m x := by
  rw [← h.size x]
  exact pos_iff_ne_zero.mpr (mk_ne_zero_iff.mpr (h.nonempty x))

/-- Singleton fibres can be detected by equalities in the domain. -/
theorem singleton_iff (x : X) : m x = 1 ↔ Subsingleton {y // p y = x} := by
  rw [← le_one_iff_subsingleton, h.size x]
  exact ⟨Eq.le, fun hx ↦ hx.antisymm (Cardinal.one_le_iff_pos.mpr (h.positive x))⟩

/-- The underlying cardinality is the sum of the fibre sizes. -/
theorem cardinality : #Y = Cardinal.sum m := by
  rw [← mk_congr (Equiv.sigmaFiberEquiv p), mk_sigma, funext h.size]

/-- Size of a single fibre is bounded by size of the space. -/
theorem fibre_le (x : X) : m x ≤ #Y := by
  rw [← h.size x]
  exact mk_subtype_le _

/-- A bound by an infinite cardinal can be checked separately on the base
and on each fibre. -/
theorem cardinality_le {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) :
    #Y ≤ κ ↔ #X ≤ κ ∧ ∀ x, m x ≤ κ := by
  constructor
  · exact fun hY ↦ ⟨(mk_le_of_surjective h.surjective).trans hY,
      fun x ↦ (h.fibre_le x).trans hY⟩
  rintro ⟨hX, hm⟩
  rw [h.cardinality]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' hX (ciSup_le' hm)).trans (Cardinal.mul_eq_self hk).le)

/-- The Artinian condition is independent of the positive sizes. -/
theorem artinian_iff : ArtinianSpace Y ↔ ArtinianSpace X :=
  ArtinianSpace.iff_of_surjective_inducing h.inducing h.surjective

/-- A continuous choice of a point in each fibre. -/
theorem exists_section : ∃ s : X → Y, Continuous s ∧ RightInverse s p := by
  obtain ⟨s, hs⟩ := h.surjective.hasRightInverse
  exact ⟨s, h.inducing.continuous_iff.mpr (hs.comp_eq_id.symm ▸ continuous_id), hs⟩

variable [T0Space X]

/-- Precisely the points in a common fibre are indistinguishable. -/
theorem inseparable_iff {y z : Y} : Inseparable y z ↔ p y = p z :=
  h.inducing.inseparable_iff.symm.trans inseparable_iff_eq

/-- The total space is T₀ exactly when all sizes are one. -/
theorem t0_iff : T0Space Y ↔ ∀ x, m x = 1 := by
  constructor
  · intro hY x
    exact (h.singleton_iff _).mpr ⟨fun y z ↦ Subtype.ext
      (h.inseparable_iff.mpr (y.property.trans z.property.symm)).eq⟩
  intro hm
  apply (t0Space_iff_inseparable Y).mpr
  intro y z he
  have := (h.singleton_iff (p z)).mp (hm _)
  exact congrArg Subtype.val (Subsingleton.elim (⟨y, h.inseparable_iff.mp he⟩ :
    {w // p w = p z}) ⟨z, rfl⟩)

/-- The T₀ quotient is canonically homeomorphic to the base. -/
noncomputable def quotientHomeomorph (h : IndiscreteFibres m p) :
    SeparationQuotient Y ≃ₜ X := by
  let s := surjInv h.surjective
  have hs : RightInverse s p := rightInverse_surjInv _
  have hc : Continuous s := h.inducing.continuous_iff.mpr
    (hs.comp_eq_id.symm ▸ continuous_id)
  exact {
    toFun := SeparationQuotient.lift p fun _ _ ↦ h.inseparable_iff.mp
    invFun := SeparationQuotient.mk ∘ s
    left_inv := by
      intro q
      obtain ⟨y, rfl⟩ := SeparationQuotient.surjective_mk q
      exact SeparationQuotient.mk_eq_mk.mpr (h.inseparable_iff.mpr (hs _))
    right_inv := hs
    continuous_toFun := SeparationQuotient.continuous_lift h.inducing.continuous
    continuous_invFun := SeparationQuotient.continuous_mk.comp hc
  }

end IndiscreteFibres

end TopologyByExample
