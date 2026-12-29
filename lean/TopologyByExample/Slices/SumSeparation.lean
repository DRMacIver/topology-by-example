/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Basic
public import Mathlib.Order.Preorder.Finite
import Mathlib.Data.Fintype.Powerset

/-!
# Combining counterexamples by disjoint sums

For properties that hold on a binary sum exactly when both summands
have them, it suffices to witness one failure at a time. In a finite
family we need only test the maximal sets of properties compatible
with each failure, together with the case of no failures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Slices

universe u

variable {ι : Type*} {P : ι → SpaceProperty.{u}}

/-- A finite set of negative requirements may be realised separately, keeping the
same positive requirements. The first conjunct accounts for an empty set of failures. -/
theorem exists_of_single_failures_iff (hp : ∀ i, (P i).SumConjunctive)
    (s : Set ι) {t : Set ι} (ht : t.Finite) :
    (∃ X : TopCat.{u}, (∀ i ∈ s, (P i).Holds X) ∧ ∀ j ∈ t, ¬(P j).Holds X) ↔
      (∃ X : TopCat.{u}, ∀ i ∈ s, (P i).Holds X) ∧
      ∀ j ∈ t, ∃ X : TopCat.{u}, (∀ i ∈ s, (P i).Holds X) ∧ ¬(P j).Holds X := by
  constructor
  · rintro ⟨X, hX, hn⟩
    exact ⟨⟨X, hX⟩, fun j hj ↦ ⟨X, hX, hn j hj⟩⟩
  rintro ⟨⟨X, hX⟩, h⟩
  induction t, ht using Set.Finite.induction_on with
  | empty => exact ⟨X, hX, by simp⟩
  | @insert j t _ _ ih =>
    obtain ⟨Y, hY, hn⟩ := ih fun k hk ↦ h k (mem_insert_of_mem _ hk)
    obtain ⟨Z, hZ, hj⟩ := h j (mem_insert _ _)
    refine ⟨TopCat.of (Y ⊕ Z), fun i hi ↦ (hp i Y Z).mpr ⟨hY i hi, hZ i hi⟩, ?_⟩
    intro k hk hsum
    obtain ⟨hy, hz⟩ := (hp k Y Z).mp hsum
    rcases mem_insert_iff.mp hk with rfl | hkt
    · exact hj hz
    · exact hn k hkt hy

/-- To realise every member of an allowed family containing the full set, it
suffices to test the full set and each maximal member omitting one fixed index. -/
theorem exists_forall_iff_maximal_failures [Finite ι] (hp : ∀ i, (P i).SumConjunctive)
    {A : Set (Set ι)} (ha : univ ∈ A) :
    (∀ s ∈ A, ∃ X : TopCat.{u}, ∀ i, (P i).Holds X ↔ i ∈ s) ↔
      (∃ X : TopCat.{u}, ∀ i, (P i).Holds X) ∧
      ∀ j s, Maximal (fun t ↦ t ∈ A ∧ j ∉ t) s →
        ∃ X : TopCat.{u}, (∀ i ∈ s, (P i).Holds X) ∧ ¬(P j).Holds X := by
  constructor
  · intro h
    obtain ⟨X, hX⟩ := h univ ha
    refine ⟨⟨X, fun i ↦ (hX i).mpr (mem_univ _)⟩, fun j s hs ↦ ?_⟩
    obtain ⟨Y, hY⟩ := h s hs.1.1
    exact ⟨Y, fun i hi ↦ (hY i).mpr hi, fun hy ↦ hs.1.2 ((hY j).mp hy)⟩
  rintro ⟨⟨X, hX⟩, h⟩ s hs
  have hsep (j : ι) (hj : j ∈ sᶜ) :
      ∃ Y : TopCat.{u}, (∀ i ∈ s, (P i).Holds Y) ∧ ¬(P j).Holds Y := by
    obtain ⟨t, hst, ht⟩ := {t | t ∈ A ∧ j ∉ t}.toFinite.exists_le_maximal
      (a := s) ⟨hs, hj⟩
    obtain ⟨Y, hY, hn⟩ := h j t ht
    exact ⟨Y, fun i hi ↦ hY i (hst hi), hn⟩
  obtain ⟨Y, hy, hn⟩ := (exists_of_single_failures_iff hp s sᶜ.toFinite).mpr
    ⟨⟨X, fun i _ ↦ hX i⟩, hsep⟩
  exact ⟨Y, fun i ↦ ⟨fun hi ↦ Classical.byContradiction fun hni ↦ hn i hni hi, hy i⟩⟩

end TopologyByExample.Slices
