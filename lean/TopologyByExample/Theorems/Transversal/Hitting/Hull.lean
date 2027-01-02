/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Pseudo
public import TopologyByExample.Theorems.Transversal.Hitting.Nonmeagre
public import TopologyByExample.Theorems.AlphaTimingTests.Subunions
import TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.AlphaBlocks

/-!
# The least family closed under double orthogonals of small subfamilies

One application of the operation suffices by regularity of the bounding
number. The result is proper exactly when the starting family contains
no hitting subfamily small enough. Consequently the nonmeagre hitting
principle can be tested just on the closed families.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

open TallIdeal

/-- Join the double orthogonals of the subfamilies of size below 𝔟. -/
def rowHull (I : Set (Set ℕ)) : Set (Set ℕ) :=
  {A | ∃ G ⊆ I, #G < boundingNumber ∧ A ∈ orth (orth G)}

variable {I J : Set (Set ℕ)}

theorem subset_rowHull (I : Set (Set ℕ)) : I ⊆ rowHull I := by
  intro A ha
  exact ⟨{A}, singleton_subset_iff.mpr ha, by
    simpa only [mk_singleton] using one_lt_aleph0.trans aleph0_lt_boundingNumber,
    subset_bipolar _ (mem_singleton _)⟩

/-- The hull is contained in any family with the closure property that contains I. -/
theorem ClosedBelowBounding.least (h : ClosedBelowBounding J) (hi : I ⊆ J) :
    rowHull I ⊆ J := by
  rintro A ⟨G, hg, hc, ha⟩
  exact h G (hg.trans hi) hc ha

/-- Each small part of the hull is covered by a single double orthogonal. -/
theorem rowHull.small (hj : J ⊆ rowHull I) (hc : #J < boundingNumber) :
    ∃ G ⊆ I, #G < boundingNumber ∧ J ⊆ orth (orth G) := by
  choose F hf hsize hh using fun A : J ↦ hj A.property
  refine ⟨⋃ A, F A, iUnion_subset hf,
    (card_iUnion_lt_iff_forall_of_isRegular isRegular_boundingNumber hc).mpr hsize, ?_⟩
  exact fun A ha B hb ↦ hh ⟨A, ha⟩ B fun C hm ↦ hb C (mem_iUnion.mpr ⟨_, hm⟩)

/-- Regularity of 𝔟 makes this a closure operation in one step. -/
theorem rowHull.closed (I : Set (Set ℕ)) : ClosedBelowBounding (rowHull I) := by
  intro J hj hc A ha
  obtain ⟨G, hg, hG, he⟩ := small hj hc
  exact ⟨G, hg, hG, closedBelowBounding_of_bipolar (bipolar_orth (orth G)) J he hc ha⟩

theorem rowHull.idempotent (I : Set (Set ℕ)) : rowHull (rowHull I) = rowHull I :=
  Subset.antisymm ((closed I).least Subset.rfl) (subset_rowHull _)

/-- A family has a small hitting subfamily if and only if its hull is full. -/
theorem rowHull.full_iff : rowHull I = Set.univ ↔
    ∃ G ⊆ I, #G < boundingNumber ∧ Hitting G := by
  constructor
  · intro he
    obtain ⟨G, hg, hc, hu⟩ := show Set.univ ∈ rowHull I from he.symm ▸ mem_univ _
    refine ⟨G, hg, hc, fun A ha ↦ ?_⟩
    by_contra! hn
    have h := hu A hn
    rw [univ_inter] at h
    exact ha h
  rintro ⟨G, hg, hc, hh⟩
  exact (closed I).full (hg.trans (subset_rowHull I)) hc hh

/-- It suffices to test the hitting hypothesis on closed families. -/
theorem nonmeagre_iff_full :
    NonmeagreHittingBelowBounding ↔ ∀ I : Set (Set ℕ), ClosedBelowBounding I →
      ¬ IsMeagre (codes I) → I = Set.univ := by
  constructor
  · intro h I hi hn
    obtain ⟨G, hg, hc, hh⟩ := h I hn
    exact hi.full hg hc hh
  intro h I hn
  refine rowHull.full_iff.mp (h _ (rowHull.closed I) ?_)
  exact fun hm ↦ hn (hm.mono (fun z hz ↦ subset_rowHull I hz))

/-- If the hitting principle holds, then 𝔭 is strictly smaller than 𝔟.
The dual of any free ultrafilter gives the obstruction. -/
theorem NonmeagreHittingBelowBounding.p_lt (h : NonmeagreHittingBelowBounding) :
    pseudoIntersectionNumber < boundingNumber := by
  obtain ⟨p, hp, -⟩ := Timing.Ultra.extend Timing.law_fin
  have hu := Timing.Ultra.law hp
  have hn : ¬ IsMeagre (codes (Timing.Ultra.dual p)) := by
    apply (coversBlocks_iff fun _ _ hs h ↦ hu.lower hs h).mp
    intro a ha hd
    obtain ⟨E, he, hm⟩ :=
      Timing.Ultra.subunions_infinite p a (fun n ↦ hu.finite (ha n).1) hd
    exact ⟨_, hm, he.mono fun i hi _ hj ↦ mem_iUnion₂.mpr ⟨i, hi, hj⟩⟩
  apply lt_of_le_of_ne pseudoIntersectionNumber_le_boundingNumber
  intro he
  have hc := RowPseudo.all_iff.mpr he _ (Timing.Ultra.weak hp)
  exact hu.proper ((nonmeagre_iff_full.mp h _ hc hn).symm ▸ mem_univ _)

end TopologyByExample.Alpha
