/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorUltrafilter.Diagonal

/-!
# Gδ tests on the pieces of a countable closed partition

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Both Gδ properties can be tested piecewise on a countable closed
partition, including when none of its pieces are open. -/
theorem partition {ι : Type*} [Countable ι] (A : ι → Set X) (ha : ∀ i, IsClosed (A i))
    (hc : ∀ x, ∃ i, x ∈ A i) (hd : Pairwise (fun i j ↦ Disjoint (A i) (A j))) :
    (GDeltaSpace X ↔ ∀ i, GDeltaSpace (A i)) ∧
      (IsGδ (diagonal X) ↔ ∀ i, IsGδ (diagonal (A i))) := by
  let f (i : ι) := (Subtype.val : A i → X)
  have hf (i) : IsClosedEmbedding (f i) := (ha i).isClosedEmbedding_subtypeVal
  have hs (i) : range (f i) = A i := Subtype.range_coe
  have hcov (x : X) : ∃ i, x ∈ range (f i) := by simpa only [hs] using hc x
  have hg (i : ι) : IsGδ (range (f i)) := by
    rw [hs]
    have he : A i = ⋂ j : {j // i ≠ j}, (A j.val)ᶜ := by
      refine Subset.antisymm (subset_iInter fun j x hx ↦ disjoint_left.mp
        (hd j.property) hx) ?_
      intro x hx
      obtain ⟨j, hm⟩ := hc x
      by_cases h : i = j
      · rwa [h]
      exact (mem_iInter.mp hx ⟨j, h⟩ hm).elim
    rw [he]
    exact IsGδ.iInter_of_isOpen fun j ↦ (ha j.val).isOpen_compl
  exact ⟨⟨fun _ _ ↦ GDeltaSpace.of_isInducing .subtypeVal, gdelta_space hf hcov⟩,
    ⟨fun h _ ↦ gdeltaDiagonal_of_injective continuous_subtypeVal Subtype.val_injective h,
      diagonal_cover hf hcov hg⟩⟩

/-- Adjoining countably many points outside a closed copy preserves
and reflects both Gδ properties in T₁ extensions. -/
theorem closed_copy [T1Space X] {f : Y → X} (hf : IsClosedEmbedding f)
    (hc : (range f)ᶜ.Countable) :
    (GDeltaSpace X ↔ GDeltaSpace Y) ∧
      (IsGδ (diagonal X) ↔ IsGδ (diagonal Y)) := by
  let D := (range f)ᶜ
  have : Countable D := hc.to_subtype
  let A (i : Option D) : Set X := Option.elim i (range f) fun d ↦ {d.val}
  have ha (i) : IsClosed (A i) := by
    cases i
    · exact hf.isClosed_range
    exact isClosed_singleton
  have hcov (x : X) : ∃ i, x ∈ A i := by
    by_cases h : x ∈ range f
    · exact ⟨none, h⟩
    exact ⟨some ⟨x, h⟩, rfl⟩
  have hd : Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
    rintro (_ | a) (_ | b) h
    · exact (h rfl).elim
    · exact disjoint_singleton_right.mpr b.property
    · exact disjoint_singleton_left.mpr a.property
    exact disjoint_singleton.mpr fun he ↦ h (congrArg some (Subtype.ext he))
  have hs (d : D) : Countable (A (some d)) := (countable_singleton d.val).to_subtype
  let e := hf.isEmbedding.toHomeomorph
  obtain ⟨h₁, h₂⟩ := partition A ha hcov hd
  rw [h₁, h₂]
  constructor
  · refine ⟨fun h ↦ (GDeltaSpace.invariant e).mpr (h none), fun h i ↦ ?_⟩
    cases i
    · exact (GDeltaSpace.invariant e).mp h
    exact GDeltaSpace.of_countable
  refine ⟨fun h ↦ (Homeomorph.gdeltaDiagonal_iff e).mpr (h none), fun h i ↦ ?_⟩
  cases i
  · exact (Homeomorph.gdeltaDiagonal_iff e).mp h
  exact gdeltaDiagonal_of_countable

end TopologyByExample.CantorUltrafilter
