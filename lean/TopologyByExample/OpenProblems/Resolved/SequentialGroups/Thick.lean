/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Split
import Mathlib.Data.Finset.Range

/-!
# Large sets in countable precompact groups

List the finite subsets of a countable group. Translate the inverse of each
finite set off an initial segment of a list of nowhere dense sets. Precompactness
guarantees that the resulting union accumulates at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

/-- In a countable nonmetrizable precompact group, the identity lies
in the closure of a set almost disjoint from any prescribed countable
family of nowhere dense sets. -/
theorem thick_avoiding [Countable G] (hp : IsPrecompactGroup G)
    (hm : ¬ MetrizableSpace G) (M : ℕ → Set G) (hn : ∀ j, IsNowhereDense (M j)) :
    ∃ E : Set G, 1 ∈ closure E ∧ 1 ∉ E ∧ ∀ j, (E ∩ M j).Finite := by
  obtain ⟨F, hf⟩ := exists_surjective_nat (Finset G)
  let T (i : ℕ) := ({1} : Set G) ∪ ⋃ j ∈ Finset.range (i + 1), M j
  have ht (i) : IsNowhereDense (T i) :=
    (Nowhere.singleton hm 1).union (IsNowhereDense.biUnion fun j _ ↦ hn j)
  have h (i : ℕ) : ∃ t : G, ∀ g ∈ F i, g⁻¹ * t ∉ T i := by
    let Y := ⋃ g ∈ F i, (Homeomorph.mulLeft g) '' T i
    have hy : IsNowhereDense Y := IsNowhereDense.biUnion fun g _ ↦
      (Homeomorph.mulLeft g).isEmbedding.isInducing.isNowhereDense_image (ht i)
    have hne : ¬ Set.univ ⊆ Y := by
      intro hsub
      simpa [IsNowhereDense] using hy.mono hsub
    obtain ⟨t, -, hn⟩ := not_subset.mp hne
    exact ⟨t, fun g hg h' ↦ hn (mem_biUnion hg ⟨g⁻¹ * t, h', mul_inv_cancel_left g t⟩)⟩
  choose t ht' using h
  let E (i : ℕ) := (fun g ↦ g⁻¹ * t i) '' (F i : Set G)
  have he (i : ℕ) : (E i).Finite := (F i).finite_toSet.image _
  refine ⟨⋃ i, E i, mem_closure_iff.mpr fun U ho hu ↦ ?_, fun h ↦ ?_, fun j ↦ ?_⟩
  · obtain ⟨D, hd⟩ := hp.2 U ho hu
    obtain ⟨i, rfl⟩ := hf D
    have hm' : t i ∈ ⋃ g ∈ F i, (fun x ↦ g * x) '' U := by rw [hd]; exact mem_univ _
    obtain ⟨g, hg, x, hx, hxt⟩ := mem_iUnion₂.mp hm'
    exact ⟨x, hx, mem_iUnion.mpr ⟨i, g, hg, by rw [← hxt]; simp⟩⟩
  · obtain ⟨i, g, hg, hg'⟩ := mem_iUnion.mp h
    exact ht' i g hg (.inl hg')
  · refine ((finite_lt_nat j).biUnion fun i _ ↦ he i).subset ?_
    rintro x ⟨hx, hxm⟩
    obtain ⟨i, g, hg, rfl⟩ := mem_iUnion.mp hx
    have hij : i < j := lt_of_not_ge fun hj ↦ ht' i g hg
      (.inr (mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)) hxm))
    exact mem_biUnion hij ⟨g, hg, rfl⟩

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
