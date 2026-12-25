/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.IdealTukey
public import TopologyByExample.Forcing.Cichon.Preparation.Weighted

/-!
# Varying families in a Boolean ideal

A family can vary with the generic both in its members and in its
enumeration. For each of the four characteristics, a calculation on names
is enough to determine the fully quantified Boolean value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal

namespace BooleanRelation

variable {B X Y : Type u} [CompleteBooleanAlgebra B]
    {E : X → X → B} {F : X → Y → B} {κ : Cardinal.{u}}

/-- Equality of subsets tested on all point names. -/
def setEq (s t : IdealMember E F) : B := inclusion s t ⊓ inclusion t s

theorem member_of_inclusion (s t : IdealMember E F) (x : X) :
    inclusion s t ⊓ member x s ≤ member x t :=
  le_himp_iff.mp (iInf_le _ x)

theorem inclusion_trans (s t r : IdealMember E F) :
    inclusion s t ⊓ inclusion t r ≤ inclusion s r := by
  refine le_iInf fun x => le_himp_iff.mpr ?_
  rw [inf_right_comm]
  exact (inf_le_inf_right _ (member_of_inclusion s t x)).trans
    ((inf_comm _ _).le.trans (member_of_inclusion t r x))

theorem setEq_refl (s : IdealMember E F) : setEq s s = ⊤ := by
  simp [setEq, inclusion, subsetValue]

theorem setEq_symm (s t : IdealMember E F) : setEq s t = setEq t s :=
  inf_comm _ _

theorem setEq_trans (s t r : IdealMember E F) : setEq s t ⊓ setEq t r ≤ setEq s r :=
  le_inf ((inf_le_inf inf_le_left inf_le_left).trans (inclusion_trans s t r))
    ((inf_le_inf inf_le_right inf_le_right).trans
      ((inf_comm _ _).le.trans (inclusion_trans r t s)))

private theorem negative {a b c : B} (h : a ⊓ c ≤ b) : a ⊓ bᶜ ≤ cᶜ := by
  apply le_compl_iff_disjoint_right.mpr
  rw [disjoint_iff_inf_le, inf_right_comm]
  exact (inf_le_inf_right _ h).trans disjoint_compl_right.le_bot

theorem inclusion_minimum [Nonempty (IdealMember E F)] (hc : BooleanCCC B)
    (hκ : ℵ₀ < κ) (h : Minimum (inclusion (E := E) (F := F)) κ) :
    minimumValue setEq (inclusion (E := E) (F := F)) κ = ⊤ := by
  refine h.minimumValue_eq_top hc hκ setEq_refl setEq_symm setEq_trans ?_
  intro x y z
  rw [inf_comm]
  exact (inf_le_inf_left _ inf_le_left).trans (inclusion_trans x y z)

theorem dual_inclusion_minimum [Nonempty (IdealMember E F)] (hc : BooleanCCC B)
    (hκ : ℵ₀ < κ) (h : Minimum (dual (inclusion (E := E) (F := F))) κ) :
    minimumValue setEq (dual (inclusion (E := E) (F := F))) κ = ⊤ := by
  refine h.minimumValue_eq_top hc hκ setEq_refl setEq_symm setEq_trans ?_
  intro x y z
  exact negative ((inf_le_inf_right _ inf_le_left).trans (inclusion_trans y z x))

theorem member_minimum [Nonempty (IdealMember E F)] (hc : BooleanCCC B)
    (hκ : ℵ₀ < κ) (h : Minimum (member (E := E) (F := F)) κ) :
    minimumValue setEq (member (E := E) (F := F)) κ = ⊤ := by
  refine h.minimumValue_eq_top hc hκ setEq_refl setEq_symm setEq_trans ?_
  intro x y z
  exact (inf_le_inf_right _ inf_le_left).trans (member_of_inclusion y z x)

theorem IdealBasis.dual_member_minimum [Nonempty X] (b : IdealBasis E F) (hc : BooleanCCC B)
    (hκ : ℵ₀ < κ) (h : Minimum (dual (member (E := E) (F := F))) κ) :
    minimumValue E (dual (member (E := E) (F := F))) κ = ⊤ := by
  refine h.minimumValue_eq_top hc hκ b.refl b.symm b.trans ?_
  intro x y z
  apply negative
  rw [b.symm]
  exact x.extensional z y

end BooleanRelation

end TopologyByExample.Forcing
