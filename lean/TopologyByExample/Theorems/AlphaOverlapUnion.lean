/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFiniteOverlap
public import TopologyByExample.Theorems.AlphaTall
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Finite unions of arrays allowing cofinite selection

For a fixed array, require cofinite selection after every restriction
to an infinite set of indices. These arrays are closed under finite
termwise unions. Finite rows are allowed and cause no obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s t : ℕ → Set X}

/-- A coordinatewise smaller array is at least as easy to capture. -/
theorem rowIdeal.tall_mono (h : Tall (rowIdeal .cofinite x s)) (hle : t ≤ s) :
    Tall (rowIdeal .cofinite x t) := by
  intro I hi
  obtain ⟨J, hj, hin, A, ha, he⟩ := h I hi
  exact ⟨J, hj, hin, A, ha, fun i hm ↦
    Set.Finite.subset (he i hm) (sdiff_subset_sdiff_left (hle i))⟩

/-- The arrays with tall cofinite-capture ideal are closed under finite
termwise unions, without any hypothesis on the individual rows. -/
theorem rowIdeal.tall_union (hs : Tall (rowIdeal .cofinite x s))
    (ht : Tall (rowIdeal .cofinite x t)) :
    Tall (rowIdeal .cofinite x (fun i ↦ s i ∪ t i)) := by
  intro I hi
  obtain ⟨J, hj, hin, A, ha, hA⟩ := hs I hi
  obtain ⟨K, hk, hkn, B, hb, hB⟩ := ht J hin
  refine ⟨K, hk.trans hj, hkn, A ∪ B, ha.union hb, fun i hm ↦ ?_⟩
  change ((s i ∪ t i) \ (A ∪ B)).Finite
  rw [union_sdiff_distrib]
  exact (Set.Finite.subset (hA i (hk hm)) (sdiff_subset_sdiff_right subset_union_left)).union
    (Set.Finite.subset (hB i hm) (sdiff_subset_sdiff_right subset_union_right))

/-- A fixed finite number of choices of slot is harmless. -/
theorem rowIdeal.tall_biUnion {ι : Type*} {S : ι → ℕ → Set X}
    {L : Set ι} (hl : L.Finite) (hs : ∀ j ∈ L, Tall (rowIdeal .cofinite x (S j))) :
    Tall (rowIdeal .cofinite x (fun i ↦ ⋃ j ∈ L, S j i)) := by
  induction L, hl using Set.Finite.induction_on with
  | empty =>
    intro I hi
    refine ⟨I, Subset.rfl, hi, ∅, fun _ _ ↦ finite_empty.sdiff, fun i _ ↦ ?_⟩
    change ((⋃ j ∈ (∅ : Set ι), S j i) \ ∅).Finite
    rw [biUnion_empty, sdiff_empty]
    exact finite_empty
  | @insert j L hj _ ih =>
    simp only [biUnion_insert]
    exact tall_union (hs j (mem_insert _ _)) (ih fun k hk ↦ hs k (mem_insert_of_mem _ hk))

/-- In an α₁.₅ array with pairwise finite intersections, even if some
rows are finite, the cofinite-capture ideal is tall. -/
theorem Selects.tall_almost_disjoint (h : Selects .half x)
    (hc : ∀ i, (s i).Countable) (hl : ∀ i, Converges x (s i))
    (hd : Pairwise fun i j ↦ (s i ∩ s j).Finite) :
    Tall (rowIdeal .cofinite x s) := by
  intro I hi
  let F := {i ∈ I | (s i).Finite}
  rcases F.finite_or_infinite with hf | hf
  · let e := (hi.sdiff hf).natEmbedding _
    let r (i) := (e i).val
    have hr : Injective r := Subtype.val_injective.comp e.injective
    have hs : Rows x (s ∘ r) := fun i ↦ ⟨hc _, fun hn ↦
      (e i).property.2 ⟨(e i).property.1, hn⟩, hl _⟩
    obtain ⟨A, ha, ht⟩ := half_iff_pairwise_finite.mp h (s ∘ r) hs fun _ _ h ↦ hd (hr.ne h)
    refine ⟨_, image_subset_iff.mpr fun i _ ↦ (e i).property.1,
      ht.image hr.injOn, A, ha, ?_⟩
    rintro _ ⟨i, hm, rfl⟩
    exact hm
  exact ⟨F, fun _ hz ↦ hz.1, hf, ∅, fun _ _ ↦ finite_empty.sdiff, fun _ hm ↦ hm.2.sdiff⟩

end TopologyByExample.Alpha
