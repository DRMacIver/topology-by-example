/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Spectrum
public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise

/-!
# An exact count in terms of the three remaining cases

Every summand in the counting formula has an equivalent statement
about spaces, with no need to mention the other properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.Transversal.Profile

/-- Equality of assignments is decidable, found in steps to keep the search short. -/
local instance : DecidableEq Bits := by
  letI : DecidableEq (Bool × Bool × Bool) := inferInstance
  letI : DecidableEq (Bool × Bool × Bool × Bool × Bool) := inferInstance
  exact inferInstanceAs (DecidableEq (Bool × Bool × Bool × Bool × Bool × Bool × Bool))

open Classical in
/-- The precise set of realised assignments, without a cardinal hypothesis. -/
noncomputable def spectrum : Finset Bits := allowed.filter Occurs

theorem mem_spectrum (s : Bits) : s ∈ spectrum ↔ Occurs s := by
  classical
  rw [spectrum, Finset.mem_filter]
  exact and_iff_right_of_imp fun h ↦ (mem_allowed s).mpr (Possible.compatible h)

/-- The complete list of candidates outside the eight unconditional cases. -/
theorem allowed_eq :
    allowed = insert gapOne (insert gapTwo (insert fourthFull unconditional)) := by
  apply Eq.symm
  apply Finset.eq_of_subset_of_card_le
  · refine Finset.insert_subset (by decide) (Finset.insert_subset (by decide)
      (Finset.insert_subset (by decide) ?_))
    exact Finset.filter_subset _ _
  rw [card_allowed, Finset.card_insert_of_notMem (by decide : gapOne ∉
      insert gapTwo (insert fourthFull unconditional)),
    Finset.card_insert_of_notMem (by decide : gapTwo ∉ insert fourthFull unconditional),
    Finset.card_insert_of_notMem (by decide : fourthFull ∉ unconditional), card_unconditional]

open Classical in
/-- Count the realised profiles by three indicators. The first can never
exceed the second by the countable power argument. -/
theorem card_spectrum :
    spectrum.card = 8 + (if Occurs gapOne then 1 else 0) +
      (if Occurs gapTwo then 1 else 0) + (if Occurs fourthFull then 1 else 0) := by
  have he : unconditional.filter Occurs = unconditional :=
    Finset.filter_true_of_mem fun _ h ↦ mem_unconditional h
  have h : ∑ s ∈ unconditional, (if Occurs s then 1 else 0) = 8 := by
    rw [← Finset.card_filter, he, card_unconditional]
  rw [spectrum, allowed_eq, Finset.card_filter,
    Finset.sum_insert (by decide : gapOne ∉ insert gapTwo (insert fourthFull unconditional)),
    Finset.sum_insert (by decide : gapTwo ∉ insert fourthFull unconditional),
    Finset.sum_insert (by decide : fourthFull ∉ unconditional), h]
  ac_rfl

theorem nine_eq : nine = insert fourthFull unconditional := by
  apply Eq.symm
  apply Finset.eq_of_subset_of_card_le
  · refine Finset.insert_subset (by decide) ?_
    intro s hs
    rw [nine, Finset.mem_filter]
    rw [unconditional, Finset.mem_filter] at hs
    exact ⟨hs.1, hs.2.1⟩
  rw [card_nine, Finset.card_insert_of_notMem (by decide : fourthFull ∉ unconditional),
    card_unconditional]

/-- Under the Laver principles it suffices to realise the fourth gap
with the full dichotomy. -/
theorem spectrum_of_laver (h : LaverPrinciples) (hf : Occurs fourthFull) :
    spectrum = nine := by
  refine Finset.Subset.antisymm (fun s hs ↦ mem_nine h ((mem_spectrum s).mp hs)) ?_
  rw [nine_eq]
  exact Finset.insert_subset ((mem_spectrum _).mpr hf)
    fun s hs ↦ (mem_spectrum s).mpr (mem_unconditional hs)

end TopologyByExample.Alpha.Transversal.Profile
