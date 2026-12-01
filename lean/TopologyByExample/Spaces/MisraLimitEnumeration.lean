/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraSparseLimit
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# The increasing enumeration of nonzero countable limit ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Order
open scoped Ordinal

namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- The ordinal formula for the increasing enumeration of nonzero limit ordinals. -/
noncomputable def limitOrdinal (α : Ordinal) : Ordinal := ω * (1 + α)

/-- The formula preserves countability. -/
theorem limitOrdinal_lt_omega_one {α : Ordinal} (hα : α < ω₁) : limitOrdinal α < ω₁ := by
  apply Ordinal.isPrincipal_mul_omega 1 Ordinal.omega0_lt_omega_one
  exact Ordinal.isPrincipal_add_omega 1
    (lt_trans Ordinal.one_lt_omega0 Ordinal.omega0_lt_omega_one) hα

/-- The formula is strictly increasing. -/
theorem strictMono_limitOrdinal : StrictMono limitOrdinal := by
  intro α β h
  exact mul_lt_mul_of_pos_left ((add_lt_add_iff_left 1).2 h) Ordinal.omega0_pos

/-- Each value is a nonzero limit ordinal. -/
theorem isSuccLimit_limitOrdinal (α : Ordinal) : IsSuccLimit (limitOrdinal α) := by
  apply Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0
  exact lt_of_lt_of_le (show (0 : Ordinal) < 1 from zero_lt_one) le_self_add

/-- Every nonzero limit ordinal occurs in the formula. -/
theorem exists_limitOrdinal_eq {γ : Ordinal} (hγ : IsSuccLimit γ) :
    ∃ α, limitOrdinal α = γ := by
  obtain ⟨δ, hδ⟩ := Ordinal.isSuccPrelimit_iff_omega0_dvd.1 hγ.isSuccPrelimit
  have hδpos : 0 < δ := by
    apply pos_iff_ne_zero.2
    intro h
    subst δ
    simp only [mul_zero] at hδ
    exact hγ.ne_bot hδ
  refine ⟨δ - 1, ?_⟩
  dsimp [limitOrdinal]
  rw [Ordinal.add_sub_cancel_of_le (one_le_iff_pos.2 hδpos)]
  exact hδ.symm

/-- The source enumeration, using the convention that limit ordinals are nonzero. -/
noncomputable def limitEnumeration (x : OmegaOne) : OmegaOne :=
  OmegaOne.mk ⟨limitOrdinal (OmegaOne.toOrd x),
    limitOrdinal_lt_omega_one (OmegaOne.toOrd_lt_omega_one x)⟩

/-- The small-type enumeration has the stated ordinal value. -/
theorem toOrd_limitEnumeration (x : OmegaOne) :
    OmegaOne.toOrd (limitEnumeration x) = limitOrdinal (OmegaOne.toOrd x) :=
  OmegaOne.toOrd_mk _

/-- The source enumeration is strictly increasing. -/
theorem strictMono_limitEnumeration : StrictMono limitEnumeration := by
  intro x y h
  apply OmegaOne.toOrd_lt_toOrd.1
  rw [toOrd_limitEnumeration, toOrd_limitEnumeration]
  exact strictMono_limitOrdinal (OmegaOne.toOrd_strictMono h)

/-- In particular the source enumeration is an admissible injective parameter. -/
theorem injective_limitEnumeration : Function.Injective limitEnumeration :=
  strictMono_limitEnumeration.injective

/-- The ordinal index does not exceed its enumerated limit ordinal. -/
theorem le_limitOrdinal (α : Ordinal) : α ≤ limitOrdinal α :=
  le_add_self.trans (Ordinal.le_mul_right (1 + α) Ordinal.omega0_pos)

/-- The range consists exactly of the nonzero countable limit ordinals. -/
theorem range_limitEnumeration :
    range limitEnumeration = {x | IsSuccLimit (OmegaOne.toOrd x)} := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    rw [mem_ofPred_eq, toOrd_limitEnumeration]
    exact isSuccLimit_limitOrdinal _
  · intro hx
    obtain ⟨α, hα⟩ := exists_limitOrdinal_eq hx
    have hcount : α < ω₁ :=
      (le_limitOrdinal α).trans_lt (hα ▸ OmegaOne.toOrd_lt_omega_one x)
    refine ⟨OmegaOne.mk ⟨α, hcount⟩, OmegaOne.toOrd_injective ?_⟩
    rw [toOrd_limitEnumeration, OmegaOne.toOrd_mk]
    exact hα

/-- The enumeration is increasing and covers exactly the nonzero countable limit ordinals. -/
theorem increasing_limitEnumeration :
    StrictMono limitEnumeration ∧
      range limitEnumeration = {x | IsSuccLimit (OmegaOne.toOrd x)} :=
  ⟨strictMono_limitEnumeration, range_limitEnumeration⟩

/-- The inverse enumeration assigns each nonzero countable limit its unique index. -/
noncomputable def limitIndex (x : {x : OmegaOne | IsSuccLimit (OmegaOne.toOrd x)}) : OmegaOne :=
  Function.invFun limitEnumeration x

/-- Evaluating the enumeration at its inverse index recovers the limit ordinal. -/
theorem limitEnumeration_limitIndex
    (x : {x : OmegaOne | IsSuccLimit (OmegaOne.toOrd x)}) :
    limitEnumeration (limitIndex x) = x := by
  have hx : (x : OmegaOne) ∈ range limitEnumeration := by
    rw [range_limitEnumeration]
    exact x.property
  obtain ⟨y, hy⟩ := hx
  change limitEnumeration (Function.invFun limitEnumeration (x : OmegaOne)) = x
  rw [← hy]
  exact Function.apply_invFun_apply

/-- Taking the inverse index recovers the original argument. -/
theorem limitIndex_limitEnumeration (x : OmegaOne) :
    limitIndex ⟨limitEnumeration x, by
      change IsSuccLimit (OmegaOne.toOrd (limitEnumeration x))
      rw [toOrd_limitEnumeration]
      exact isSuccLimit_limitOrdinal _⟩ = x :=
  Function.leftInverse_invFun injective_limitEnumeration x

/-- With the inverse index, an enumeration edge is exactly the source's ordered pair. -/
theorem printedTargets_limitIndex (d : Option (Bool × OmegaOne))
    (γ : {x : OmegaOne | IsSuccLimit (OmegaOne.toOrd x)}) :
    printedTargets limitEnumeration (d, false, limitIndex γ) false = strand d γ ∧
      printedTargets limitEnumeration (d, false, limitIndex γ) true = strand d (limitIndex γ) := by
  simp only [printedTargets_enumeration_false, printedTargets_enumeration_true,
    limitEnumeration_limitIndex, and_self]

/-- The sparse limit using the increasing enumeration of nonzero countable limit ordinals. -/
abbrev EnumeratedLimit := Limit limitEnumeration

/-- The concrete enumerated limit is disconnected. -/
theorem not_connectedSpace_enumerated : ¬ConnectedSpace EnumeratedLimit :=
  not_connectedSpace limitEnumeration injective_limitEnumeration

end TopologyByExample.MisraSparse
