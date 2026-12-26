/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwoSidedGapConstruction
public import TopologyByExample.Spaces.TwoSidedGapRemainder
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Disconnectedness

/-!
# Local structure and examples of two-sided gap spaces

The ordinal sides give countable extent but uncountable spread. Clearing the
initial layers of a gap partition of the first ω₁ shifted tower complements
makes countable compactness equivalent to the tower number being ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.TwoSidedGap
namespace Data

variable (G : Data)

instance : LocallyCountableSpace G.Space where
  out x := by
    cases x with
    | point n => exact ⟨_, (G.isOpen_pt n).mem_nhds rfl, countable_singleton _⟩
    | index s i =>
      rcases (bot_le : ⊥ ≤ i).eq_or_lt with rfl | hi
      · exact ⟨_, (G.isOpen_bottom s).mem_nhds rfl, countable_singleton _⟩
      refine ⟨G.patch s i, (G.isOpen_block s i ⊥ ∅).mem_nhds
        (G.edge_mem_block.mpr ⟨rfl, hi, le_rfl⟩), ?_⟩
      apply ((countable_range G.pt).union
        ((OmegaOne.countable_Iic i).image (G.edge s))).mono
      rintro (n | ⟨t, j⟩) h
      · exact .inl ⟨n, rfl⟩
      obtain ⟨rfl, _, hj⟩ := G.edge_mem_block.mp h
      exact .inr ⟨j, hj, rfl⟩

instance : ScatteredSpace G.Space := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hs
  by_cases h : ∃ n, G.pt n ∈ S
  · obtain ⟨n, hn⟩ := h
    exact ⟨_, hn, _, (G.isOpen_pt n).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  cases x with
  | point n => exact (h ⟨n, hx⟩).elim
  | index s a =>
    obtain ⟨i, hi, hm⟩ := wellFounded_lt.has_min (G.edge s ⁻¹' S) ⟨a, hx⟩
    rcases (bot_le : ⊥ ≤ i).eq_or_lt with rfl | h'
    · exact ⟨_, hi, _, (G.isOpen_bottom s).mem_nhds rfl, inter_subset_left⟩
    refine ⟨_, hi, G.patch s i, (G.isOpen_block s i ⊥ ∅).mem_nhds
      (G.edge_mem_block.mpr ⟨rfl, h', le_rfl⟩), ?_⟩
    rintro (n | ⟨t, j⟩) ⟨hj, hjs⟩
    · exact (h ⟨n, hjs⟩).elim
    obtain ⟨rfl, _, hji⟩ := G.edge_mem_block.mp hj
    exact congrArg (G.edge _) (le_antisymm hji (le_of_not_gt (hm j hjs)))

/-- Any uncountable set meets the countably compact union of the ordinal
sides in an infinite set. -/
theorem countableExtent (S : Set G.Space) (hS : ¬S.Countable) : ∃ x, AccPt x (𝓟 S) := by
  let E := range (G.edge false) ∪ range (G.edge true)
  have hi : (S ∩ E).Infinite := by
    intro hf
    apply hS
    apply (hf.countable.union (countable_range G.pt)).mono
    rintro (n | ⟨s, i⟩) hx
    · exact .inr ⟨n, rfl⟩
    cases s
    · exact .inl ⟨hx, .inl ⟨i, rfl⟩⟩
    exact .inl ⟨hx, .inr ⟨i, rfl⟩⟩
  obtain ⟨x, _, hx⟩ := G.isCountablyCompact_sides.exists_accPt_of_infinite inter_subset_right hi
  exact ⟨x, hx.mono (principal_mono.mpr inter_subset_left)⟩

/-- The successors on one ordinal side form an uncountable discrete subspace. -/
theorem not_countableSpread : ¬CountableSpread G.Space := by
  intro h
  apply not_countable (α := OmegaOne)
  apply CountableSpread.countable_index (fun i ↦ G.edge false (succ i))
    (fun i ↦ G.block false (succ i) i ∅) (fun i ↦ G.isOpen_block false _ _ _)
  intro i j
  rw [G.edge_mem_block]
  exact ⟨fun h ↦ le_antisymm (lt_succ_iff.mp h.2.1) (succ_strictMono.le_iff_le.mp h.2.2),
    by rintro rfl; exact ⟨rfl, lt_succ _, le_rfl⟩⟩

/-- The initial left layer witnesses failure of pseudocompactness whenever
it is infinite. -/
theorem not_pseudocompactSpace_of_bottom_infinite (h : (G.layer false ⊥).Infinite) :
    ¬PseudocompactSpace G.Space :=
  fun hp ↦ G.not_captures_of_bottom_infinite h (G.captures_of_pseudocompactSpace hp)

/-- Countable compactness for the partitions of shifted tower complements. -/
theorem countablyCompactSpace_iff_towerNumber_eq (hp : G.Partitions) :
    CountablyCompactSpace G.Space ↔ 𝔱 = ℵ₁ :=
  G.countablyCompactSpace_iff.trans ⟨G.towerNumber_of_captures, G.captures_of_partitions hp⟩

/-- Pseudocompactness for the partitions of shifted tower complements. -/
theorem pseudocompactSpace_iff_towerNumber_eq (hp : G.Partitions) :
    PseudocompactSpace G.Space ↔ 𝔱 = ℵ₁ :=
  G.pseudocompactSpace_iff.trans (G.countablyCompactSpace_iff_towerNumber_eq hp)

/-- Sequential compactness for the partitions of shifted tower complements. -/
theorem seqCompactSpace_iff_towerNumber_eq (hp : G.Partitions) :
    SeqCompactSpace G.Space ↔ 𝔱 = ℵ₁ := by
  rw [← G.countablyCompactSpace_iff_towerNumber_eq hp, ← isCountablyCompact_univ_iff,
    isCountablyCompact_iff_isSeqCompact, isSeqCompact_univ_iff]

/-- Limit point compactness for the partitions of shifted tower complements. -/
theorem limitPointCompact_iff_towerNumber_eq (hp : G.Partitions) :
    (∀ S : Set G.Space, S.Infinite → ∃ x, AccPt x (𝓟 S)) ↔ 𝔱 = ℵ₁ := by
  rw [← G.countablyCompactSpace_iff_towerNumber_eq hp]
  exact ⟨countablyCompactSpace_of_limitPointCompact,
    fun _ ↦ limitPointCompact_of_countablyCompactSpace⟩

end Data
end TopologyByExample.TwoSidedGap

namespace TopologyByExample.CardinalCharacteristics

/-- The bounding number being ℵ₁ suffices for the gap partition to be capturing. -/
theorem towerNumber_eq_of_boundingNumber_eq (h : boundingNumber = ℵ₁) : towerNumber = ℵ₁ :=
  le_antisymm (towerNumber_le_boundingNumber.trans_eq h) aleph_one_le_towerNumber

end TopologyByExample.CardinalCharacteristics
