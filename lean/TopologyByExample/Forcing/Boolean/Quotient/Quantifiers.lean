/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Point
public import TopologyByExample.Forcing.Boolean.Quotient.Surjection

/-!
# Quantifying over extensions of a generic filter

For a complete embedding, the left adjoint asks whether a Boolean value
can hold in some lift of the generic. The right adjoint asks whether it
holds in every lift. In a tower both operations commute with passing to a
quotient by the first generic. All these equations are in the internal
algebras, with no external completeness assumption on them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ForcingPoset

section Algebra

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q R : ForcingPoset V}
  (i : CompleteEmbedding P Q)

/-- The right adjoint to the internal Boolean embedding. -/
def internalAll : Q.completion →o P.completion where
  toFun b := (i.internalRetract bᶜ)ᶜ
  monotone' := fun _ _ h ↦ compl_le_compl (i.internalRetract.monotone (compl_le_compl h))

theorem internalAll_adjoint : GaloisConnection i.internalHom i.internalAll := by
  intro a b
  change i.internalHom a ≤ b ↔ a ≤ (i.internalRetract bᶜ)ᶜ
  rw [le_compl_iff_le_compl, i.internalRetract_adjoint, map_compl', compl_le_compl_iff_le]

@[simp]
theorem internalAll_image (a : P.completion) : i.internalAll (i.internalHom a) = a := by
  change (i.internalRetract (i.internalHom a)ᶜ)ᶜ = a
  rw [← map_compl' i.internalHom a, i.internalRetract_image, compl_compl]

theorem internalAll_comp (j : CompleteEmbedding Q R) (b : R.completion) :
    (j.comp i).internalAll b = i.internalAll (j.internalAll b) := by
  change ((j.comp i).internalRetract bᶜ)ᶜ = (i.internalRetract (j.internalRetract bᶜ)ᶜᶜ)ᶜ
  rw [compl_compl, internalRetract_comp]

end Algebra

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G : Set ZFSet.{u}} (hg : IsGeneric P G)

theorem point_internalRetract (b : Q.completion) :
    hg.point (i.internalRetract b) ↔
      ∃ H, ∃ hh : IsGeneric Q H, i.preimage H = G ∧ hh.point b := by
  rw [← i.quotientHom_ne_bot_iff hg, ne_bot_iff_point]
  constructor
  · rintro ⟨H, hh, h⟩
    exact ⟨H, i.generic_of_quotient hg hh, i.preimage_of_quotient hg hh,
      (i.point_quotientHom hg hh b).mp h⟩
  · rintro ⟨H, hh, he, h⟩
    have hk := (i.quotient_generic_iff hg).mpr ⟨hh, he⟩
    exact ⟨H, hk, (i.point_quotientHom hg hk b).mpr h⟩

theorem point_internalAll (b : Q.completion) :
    hg.point (i.internalAll b) ↔
      ∀ H (hh : IsGeneric Q H), i.preimage H = G → hh.point b := by
  change hg.point (i.internalRetract bᶜ)ᶜ ↔ _
  simp only [IsGeneric.point_compl, i.point_internalRetract, not_exists, not_and, not_not]

theorem quotientHom_eq_top_iff (b : Q.completion) :
    i.quotientHom hg b = ⊤ ↔ hg.point (i.internalAll b) := by
  change _ ↔ hg.point (i.internalRetract bᶜ)ᶜ
  rw [hg.point_compl, ← i.quotientHom_ne_bot_iff, map_compl', not_ne_iff, compl_eq_bot]

variable (j : CompleteEmbedding Q R)

/-- Projecting to an intermediate forcing commutes with taking a quotient
by the initial generic. -/
theorem quotientHom_internalRetract (b : R.completion) :
    i.quotientHom hg (j.internalRetract b) =
      (j.quotientEmbedding i hg).internalRetract ((j.comp i).quotientHom hg b) := by
  refine eq_of_point fun H hh ↦ ?_
  rw [i.point_quotientHom hg hh, j.point_internalRetract,
    (j.quotientEmbedding i hg).point_internalRetract]
  constructor
  · rintro ⟨K, hk, he, hb⟩
    have he' : (j.comp i).preimage K = G := by
      rw [preimage_comp, he, i.preimage_of_quotient hg hh]
    have hk' := ((j.comp i).quotient_generic_iff hg).mpr ⟨hk, he'⟩
    exact ⟨K, hk', (j.quotientEmbedding_preimage i hg hk').trans he,
      ((j.comp i).point_quotientHom hg hk' b).mpr hb⟩
  · rintro ⟨K, hk, he, hb⟩
    exact ⟨K, (j.comp i).generic_of_quotient hg hk,
      (j.quotientEmbedding_preimage i hg hk).symm.trans he,
      ((j.comp i).point_quotientHom hg hk b).mp hb⟩

theorem quotientHom_internalAll (b : R.completion) :
    i.quotientHom hg (j.internalAll b) =
      (j.quotientEmbedding i hg).internalAll ((j.comp i).quotientHom hg b) := by
  change i.quotientHom hg (j.internalRetract bᶜ)ᶜ =
    ((j.quotientEmbedding i hg).internalRetract ((j.comp i).quotientHom hg b)ᶜ)ᶜ
  rw [map_compl', quotientHom_internalRetract, map_compl']

end TopologyByExample.Forcing.CompleteEmbedding
