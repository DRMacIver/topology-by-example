/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Recursion of length `ω₁` for families of sets with the finite intersection property

Let `L` be a monotone property of sets of natural numbers, satisfied by the set of all of them,
such that every countable family all of whose finite intersections have the property `L` can be
extended by a set which solves a given task. Then there is a family of sets, indexed by the
countable ordinals, which solves all of a sequence of `ω₁` tasks and all of whose finite
intersections have the property `L`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.FamilyRecursion

/-- All finite intersections of members of `S` have the property `L`. -/
def Fine (L : Set ℕ → Prop) (S : Set (Set ℕ)) : Prop := ∀ G ⊆ S, G.Finite → L (⋂₀ G)

open Classical in
/-- A set which solves the task `P` and is compatible with `S`, if there is one. -/
private noncomputable def next (L P : Set ℕ → Prop) (S : Set (Set ℕ)) : Set ℕ :=
  if h : ∃ C, P C ∧ ∀ G ⊆ S, G.Finite → L (C ∩ ⋂₀ G) then h.choose else univ

/-- Recursion of length `ω₁` for families of sets with the finite intersection property. -/
theorem exists_family {L : Set ℕ → Prop} (hL : L univ) (hmono : ∀ A B, L A → A ⊆ B → L B)
    {P : OmegaOne → Set ℕ → Prop} (step : ∀ S : Set (Set ℕ), S.Countable → Fine L S → ∀ ξ,
      ∃ C, P ξ C ∧ ∀ G ⊆ S, G.Finite → L (C ∩ ⋂₀ G)) :
    ∃ A : OmegaOne → Set ℕ, (∀ ξ, P ξ (A ξ)) ∧ Fine L (range A) := by
  classical
  let A : OmegaOne → Set ℕ := WellFoundedLT.fix fun ξ B ↦
    next L (P ξ) (range fun η : Iio ξ ↦ B η.val η.property)
  have hA (ξ) : A ξ = next L (P ξ) (range fun η : Iio ξ ↦ A η.val) := WellFoundedLT.fix_eq _ _
  have hfine {T : Set OmegaOne} (h : ∀ ξ ∈ T, ∀ G ⊆ range (fun η : Iio ξ ↦ A η.val), G.Finite →
      L (A ξ ∩ ⋂₀ G)) : Fine L (A '' T) := by
    intro G hG hfin
    obtain ⟨F, hFT, hFfin, rfl⟩ := exists_subset_image_finite_and.1 ⟨G, hG, hfin, rfl⟩
    rcases F.eq_empty_or_nonempty with rfl | hne
    · simpa using hL
    obtain ⟨ξ, hξ, hmax⟩ := hFfin.exists_maximalFor id F hne
    refine hmono _ _ (h ξ (hFT hξ) (A '' (F \ {ξ})) ?_ (hFfin.sdiff.image A)) ?_
    · rintro _ ⟨η, ⟨hη, hne⟩, rfl⟩
      exact ⟨⟨η, lt_of_le_of_ne ((le_total η ξ).elim id fun h ↦ hmax hη h) hne⟩, rfl⟩
    · rintro x ⟨hx, hx'⟩ _ ⟨η, hη, rfl⟩
      by_cases h : η = ξ
      · rwa [h]
      · exact hx' _ ⟨η, ⟨hη, h⟩, rfl⟩
  have key (ξ) : P ξ (A ξ) ∧ ∀ G ⊆ range (fun η : Iio ξ ↦ A η.val), G.Finite →
      L (A ξ ∩ ⋂₀ G) := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      have h1 : range (fun η : Iio ξ ↦ A η.val) = A '' Iio ξ := by
        rw [image_eq_range]
      have h2 : ∃ C, P ξ C ∧ ∀ G ⊆ range (fun η : Iio ξ ↦ A η.val), G.Finite →
          L (C ∩ ⋂₀ G) := by
        refine step _ ?_ ?_ ξ
        · rw [h1]
          exact (OmegaOne.countable_Iio ξ).image A
        · rw [h1]
          exact hfine fun η hη ↦ (ih η hη).2
      have h3 : A ξ = h2.choose := by
        rw [hA]
        exact dite_eq_left h2
      rw [h3]
      exact h2.choose_spec
  refine ⟨A, fun ξ ↦ (key ξ).1, ?_⟩
  rw [← image_univ]
  exact hfine fun ξ _ ↦ (key ξ).2

/-- If the finite intersections of a family are nonempty and the family decides every set, then
the family generates an ultrafilter, all of whose members contain members of the family. -/
theorem exists_ultrafilter {S : Set (Set ℕ)} (h : Fine Set.Nonempty S)
    (hdec : ∀ Z : Set ℕ, ∃ C ∈ S, C ⊆ Z ∨ Disjoint C Z) :
    ∃ U : Ultrafilter ℕ, (∀ C ∈ S, C ∈ U) ∧ ∀ Z ∈ U, ∃ C ∈ S, C ⊆ Z := by
  have hne : (Filter.generate S).NeBot := by
    refine ⟨fun hbot ↦ ?_⟩
    obtain ⟨G, hG, hfin, hsub⟩ := Filter.mem_generate_iff.1 (hbot ▸ Filter.mem_bot :
      (∅ : Set ℕ) ∈ Filter.generate S)
    obtain ⟨x, hx⟩ := h G hG hfin
    exact hsub hx
  have hmem (C) (hC : C ∈ S) : C ∈ Ultrafilter.of (Filter.generate S) :=
    Ultrafilter.of_le _ (Filter.mem_generate_of_mem hC)
  refine ⟨Ultrafilter.of (Filter.generate S), hmem, fun Z hZ ↦ ?_⟩
  obtain ⟨C, hC, h1 | h1⟩ := hdec Z
  · exact ⟨C, hC, h1⟩
  · have h2 := Filter.inter_mem (hmem C hC) hZ
    rw [h1.inter_eq] at h2
    exact (Ultrafilter.empty_notMem h2).elim

end TopologyByExample.OpenProblems.Resolved.FamilyRecursion

end
