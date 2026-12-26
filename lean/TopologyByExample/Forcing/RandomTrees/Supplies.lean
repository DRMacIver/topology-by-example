/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Generic
public import TopologyByExample.Forcing.RandomTrees.Iterand
import TopologyByExample.Forcing.Boolean.Inclusion
import TopologyByExample.Forcing.TreePoset.Iterand
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Properties of the iterand for all good ideals

The iterand is defined with the ordinal `ω₁` of the ground model. If a preceding extension has the
same `ω₁`, then the iterand is the poset for all good ideals of that extension, and otherwise it is
a poset with one condition. In both cases it is totally proper and satisfies the isomorphism
condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel ProperIteration RowHitting
open TreePoset (val_stageOne)

section Order

variable {V : Set ZFSet.{u}} [TransitiveModel V]

private theorem idealOrderPoset_eq {w : ZFSet.{u}} (hw : w ≠ aleph1In V) :
    ∀ p ∈ (idealOrderPoset V w).P, p = ZFSet.pair ∅ ∅ := by
  intro p hp
  rcases idealOrderPoset_le_iff.mp ((idealOrderPoset V w).le_refl _ hp) with h | h
  exacts [(hw h.1).elim, h.2.1]

/-- The iterand is totally proper. -/
theorem totallyProper_idealOrderPoset (w : ZFSet.{u}) :
    TotallyProper V (idealOrderPoset V w) := by
  by_cases hw : w = aleph1In V
  · rw [hw, idealOrderPoset_aleph1]
    exact totallyProper_idealPoset
  · intro θ _ _ _ _ K _ _ _ t ht htK
    refine ⟨t, (idealOrderPoset V w).le_refl t ht, fun D _ hs hd ↦ ?_⟩
    obtain ⟨d, hdD, hdt⟩ := hd t ht
    obtain rfl : d = t :=
      (idealOrderPoset_eq hw d (hs hdD)).trans (idealOrderPoset_eq hw t ht).symm
    exact ⟨d, hdD, htK, hdt⟩

/-- The iterand satisfies the isomorphism condition. -/
theorem isPicIn_idealOrderPoset (w : ZFSet.{u}) : IsPicIn V (idealOrderPoset V w) := by
  by_cases hw : w = aleph1In V
  · rw [hw, idealOrderPoset_aleph1]
    exact isPicIn_idealPoset
  · refine isPicIn_of_countable (totallyProper_idealOrderPoset w).isProperIn fun x hx ↦ ?_
    have h1 : aleph1In V ∈ V := aleph1In_mem
    have hr : IsRegularCardinalIn V (aleph1In V) := isRegularCardinalIn_aleph1In
    have he := empty_mem_heredCardLtIn h1 hr.1 omega_mem_aleph1In
    exact idealOrderPoset_eq hw x hx ▸ pair_mem_heredCardLtIn h1 hr omega_mem_aleph1In he he

end Order

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The iterand is the poset for all good ideals, or a poset with one condition if `ω₁` is not
preserved. -/
theorem supplies_idealOrderPoset :
    Supplies (idealSpec M hκ ho) fun N Q ↦
      Q = idealOrderPoset N.carrier (aleph1In M.carrier) := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  refine ForcingPoset.ext_fields ?_ ?_ ?_
  · exact (Q.eval_P hK).trans (h₁ ▸ val_idealQP M P ho hK)
  · exact (Q.eval_le hK).trans (h₂ ▸ val_idealQle M P ho hK)
  · exact (Q.eval_one hK).trans (h₃ ▸ val_stageOne (ho ▸ hK.one_mem))

/-- **The iterand.** In each preceding extension with the same `ω₁` the iterand is the poset for all
good ideals of that extension. -/
theorem supplies_ideal : Supplies (idealSpec M hκ ho) fun N Q ↦
    aleph1In N.carrier = aleph1In M.carrier → Q = idealPoset N.carrier :=
  (supplies_idealOrderPoset hκ ho).mono fun _ _ h h1 ↦ by rw [h, ← h1, idealOrderPoset_aleph1]

/-- The iterand satisfies the isomorphism condition in every preceding extension. -/
theorem supplies_ideal_isPicIn :
    Supplies (idealSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (supplies_idealOrderPoset hκ ho).mono fun _ _ h ↦ h ▸ isPicIn_idealOrderPoset _

/-- The iterand is totally proper in every preceding extension. -/
theorem supplies_ideal_totallyProper :
    Supplies (idealSpec M hκ ho) fun N Q ↦ TotallyProper N.carrier Q :=
  (supplies_idealOrderPoset hκ ho).mono fun _ _ h ↦ h ▸ totallyProper_idealOrderPoset _

/-- The iterand is row preserving in every preceding extension. -/
theorem supplies_ideal_rowPreserving :
    Supplies (idealSpec M hκ ho) fun N Q ↦ RowPreserving N.carrier Q :=
  (supplies_ideal_totallyProper hκ ho).mono fun _ _ h ↦ h.rowPreserving

end TopologyByExample.Forcing.RandomTrees
