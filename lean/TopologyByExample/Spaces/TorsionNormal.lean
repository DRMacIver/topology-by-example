/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
import all TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
public import TopologyByExample.Theorems.GridProperties

/-!
# Failure of normality at the apex and the first marker

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

open Point

/-- The apex and the lowest marker are disjoint closed points without disjoint neighbourhoods. -/
theorem not_normalSpace : ¬ NormalSpace Point := by
  intro h
  have ha : IsClosed ({apex} : Set Point) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun m _ x hx ↦ ?_, fun hx ↦ (hx rfl).elim⟩
    rintro (rfl : x = apex)
    exact hx
  have hm : IsClosed ({mark 0} : Set Point) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun m hm x hx ↦ ?_, fun _ ↦ ⟨0, fun x hx ↦ ?_⟩⟩
    · rintro (rfl : x = mark 0)
      exact hm (congrArg mark (Nat.eq_zero_of_le_zero hx))
    · rintro (rfl : x = mark 0)
      exact hx
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := normal_separation ha hm (by simp)
  obtain ⟨n, hn⟩ := hu.2 (hU rfl)
  exact disjoint_left.mp hd (hn (show leaf n 0 ∈ hood n from Or.inl ⟨rfl, le_rfl⟩))
    (hv.1 0 (hV rfl) (Nat.zero_le n))

/-- Any leaf is an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint Point := ⟨_, leaf_open 0 0⟩

/-- Two distinct leaves have disjoint open neighbourhoods. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace Point := by
  intro h
  obtain ⟨z, -, rfl, hz⟩ := h.isPreirreducible_univ _ _ (leaf_open 0 0) (leaf_open 1 0)
    ⟨_, trivial, rfl⟩ ⟨_, trivial, rfl⟩
  cases hz

/-- Every neighbourhood of the first marker is dense. -/
theorem preconnectedSpace : PreconnectedSpace Point := by
  apply preconnectedSpace_iff_clopen.mpr
  have aux (U : Set Point) (hu : IsClopen U) (hm : mark 0 ∈ U) : U = univ := by
    apply eq_univ_of_forall
    rintro (_ | i | ⟨j, t⟩)
    · by_contra hn
      obtain ⟨n, h⟩ := hu.isClosed.isOpen_compl.2 hn
      exact h (show leaf n 0 ∈ hood n from Or.inl ⟨rfl, le_rfl⟩)
        (hu.isOpen.1 0 hm (Nat.zero_le n))
    · exact hu.isOpen.1 0 hm (Nat.zero_le i)
    · exact hu.isOpen.1 0 hm (Nat.zero_le j)
  intro U hu
  by_cases h : mark 0 ∈ U
  · exact Or.inr (aux U hu h)
  · left
    simpa using congrArg (·ᶜ) (aux _ hu.compl h)

end TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
