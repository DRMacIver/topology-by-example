/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Sharp
public import TopologyByExample.Theorems.AlphaTriple.Realization

/-!
# Two triples obstructing an upgrade

At α₂ a single nonmeagre cofinite ideal may already preclude α₁.₅
at every point displaying that triple. Likewise at α₄ a triple of
tall ideals may preclude α₃.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal
open scoped Cardinal

namespace TopologyByExample.Alpha.Triple

open Timing CardinalCharacteristics

/-- The cofinite ideal of an array can be nonmeagre yet prevent the
array from occurring at any α₁.₅ point, even with the other ideals full. -/
theorem nonmeagre_obstruction (h : pseudoIntersectionNumber = 𝔠) :
    ∃ B, ¬ IsMeagre (codes B) ∧ ¬ Supports B univ univ .half ∧
      ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Space .two X ∧
        ¬ Space .half X ∧ Displays x B univ univ := by
  obtain ⟨D, hd, hn, -, hu⟩ := proper_subunions
  have hc : Nested (almostColumns D) univ univ :=
    ⟨weak_almostColumns hd, full, full, subset_univ _, Subset.rfl⟩
  have he : ¬ Supports (almostColumns D) univ univ .half :=
    fun hh ↦ not_subunions hd hn hh.2
  obtain ⟨X, t, x, hm, ho⟩ := tall_model h hc fun A ha ↦ ⟨A, Subset.rfl, ha, mem_univ _⟩
  have hx (k) := (space_iff_at hm.isolated k).trans (ho.selects_iff k)
  exact ⟨_, not_meagre hd hu, he, X, t, x, hm, (hx .two).mpr rfl,
    mt (hx .half).mp he, ho.displays⟩

/-- The same tall ideal in all three positions can already prevent
the array from occurring at any α₃ point. -/
theorem tall_obstruction (h : pseudoIntersectionNumber = 𝔠) :
    ∃ T, Tall T ∧ ¬ Supports T T T .three ∧
      ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Space .four X ∧
        ¬ Space .three X ∧ Displays x T T T := by
  have hf : WeakLaw fin := ⟨law_fin.lower, law_fin.union, law_fin.finite⟩
  have hw := weak_almostColumns hf
  let T := almostColumns fin
  have hc : Nested T T T := ⟨hw, hw, hw, Subset.rfl, Subset.rfl⟩
  have he : ¬ Supports T T T .three := fun hh ↦ not_meets hh.2
  have ht := tall_almostColumns hf
  obtain ⟨X, t, x, hm, ho⟩ := tall_model h hc ht
  have hx (k) := (space_iff_at hm.isolated k).trans (ho.selects_iff k)
  exact ⟨T, ht, he, X, t, x, hm, (hx .four).mpr ht, mt (hx .three).mp he, ho.displays⟩

end TopologyByExample.Alpha.Triple
