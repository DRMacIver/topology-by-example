/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covering dimension of Bing's Example H

A finite partition of the distinguished points can be recorded by finitely
many clopen parity tests. Applying these tests to a finite open cover gives
disjoint open sets covering the distinguished points. All remaining points
are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.BingExampleH

/-- Every finite open cover has a disjoint open shrinking. -/
theorem coveringDimLe_zero : CoveringDimLe Space 0 := by
  intro m U ho hc
  have h (x : Space) : ∃ i, x ∈ U i := mem_iUnion.mp (by rw [hc]; trivial)
  choose f hf using h
  let H (i : Fin m) := yes {p | f (point p) = i}
  let W (i : Fin m) := (U i ∩ H i) \ ⋃ j ∈ ({i} : Set (Fin m))ᶜ, H j
  have hw (i : Fin m) : IsOpen (W i) :=
    ((ho i).inter (isClopen_yes _).isOpen).sdiff
      ((toFinite _).isClosed_biUnion fun _ _ ↦ (isClopen_yes _).isClosed)
  have hp (p : ℝ) : point p ∈ ⋃ i, W i := by
    refine mem_iUnion.mpr ⟨f (point p), ⟨hf _, (point_mem_yes _ _).mpr rfl⟩, ?_⟩
    intro hx
    obtain ⟨j, hj, hmem⟩ := mem_iUnion₂.mp hx
    exact hj (show f (point p) = j from (point_mem_yes _ _).mp hmem).symm
  refine ⟨fun i ↦ W i ∪ ({x | f x = i} \ ⋃ j, W j), ?_, ?_, ?_, ?_⟩
  · intro i
    refine (hw i).union (isOpen_of_disjoint_principals (disjoint_left.mpr ?_))
    rintro _ hx ⟨p, rfl⟩
    exact hx.2 (hp p)
  · rintro i x (hx | ⟨hx, -⟩)
    · exact hx.1.1
    · exact (show f x = i from hx) ▸ hf x
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ ⋃ i, W i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
    exact mem_iUnion.mpr ⟨f x, Or.inr ⟨rfl, hx⟩⟩
  · intro x
    apply ncard_le_one_iff_subsingleton.mpr
    rintro i (hi | ⟨hi, hxi⟩) j (hj | ⟨hj, hxj⟩)
    · by_contra hne
      exact hi.2 (mem_iUnion₂.mpr ⟨j, Ne.symm hne, hj.1.2⟩)
    · exact (hxj (mem_iUnion.mpr ⟨i, hi⟩)).elim
    · exact (hxi (mem_iUnion.mpr ⟨j, hj⟩)).elim
    · exact (show f x = i from hi).symm.trans hj

/-- Bing's Example H has finite covering dimension. -/
theorem finiteDimensional : FiniteDimensionalSpace Space := ⟨0, coveringDimLe_zero⟩

end TopologyByExample.BingExampleH
