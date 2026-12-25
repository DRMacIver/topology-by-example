/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Attach
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.ShrinkingLemma

/-!
# Covering dimension of a space with attached blocks

If the base and all blocks have covering dimension at most `n`, then so does the space obtained by
attaching the blocks to the base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Attach

variable {B : Type} [TopologicalSpace B] {ι : Type} {P : ι → Type} [∀ i, TopologicalSpace (P i)]
  {g : ∀ i, P i → B} [CompactSpace B] [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]

/-- Attaching blocks of covering dimension at most `n` does not raise the covering dimension above
`n`. -/
theorem coveringDimLe (hg : ∀ i, Continuous (g i)) {n : ℕ}
    (hB : TopologyByExample.CoveringDimLe B n)
    (hP : ∀ i, TopologyByExample.CoveringDimLe (P i) n) :
    TopologyByExample.CoveringDimLe (Space g) n := by
  classical
  intro m U hU hUc
  have hc : ∀ z, ∃ j, z ∈ U j := fun z ↦ mem_iUnion.1 (hUc ▸ mem_univ z)
  obtain ⟨V, hVc, hV, hVU⟩ := exists_iUnion_eq_closure_subset
    (u := fun j ↦ base g ⁻¹' U j) (fun j ↦ (hU j).preimage (continuous_base g))
    (fun _ ↦ toFinite _) (eq_univ_of_forall fun b ↦ mem_iUnion.2 (hc (base g b)))
  choose O E hO hVO _ hE using fun j ↦ exists_uniform_nhds (hU j)
    (isClosed_closure (s := V j)) (hVU j)
  obtain ⟨W, hW, hWV, hWc, hWn⟩ := hB m V hV hVc
  choose R hR hRU hRc hRn using fun i ↦ hP i m (fun j ↦ block g i ⁻¹' U j)
    (fun j ↦ (hU j).preimage (continuous_block hg i))
    (eq_univ_of_forall fun p ↦ mem_iUnion.2 (hc (block g i p)))
  let F : Finset ι := Finset.univ.biUnion E
  have hC : IsClosed (⋃ i ∈ F, range (block g i)) :=
    isClosed_biUnion_finset fun i _ ↦ (isClopen_range_block hg i).1
  let G : Fin m → Set (Space g) := fun j ↦
    (proj g ⁻¹' W j \ ⋃ i ∈ F, range (block g i)) ∪ ⋃ i ∈ F, block g i '' R i j
  have h1 : ∀ i ∈ F, ∀ p j, block g i p ∈ G j ↔ p ∈ R i j := by
    intro i hi p j
    constructor
    · rintro (h | h)
      · exact (h.2 (mem_biUnion hi ⟨p, rfl⟩)).elim
      · obtain ⟨i', -, q, hq, h⟩ := mem_iUnion₂.1 h
        obtain rfl := block_index g h
        rwa [← block_injective g i' h]
    · exact fun h ↦ Or.inr (mem_biUnion hi ⟨p, h, rfl⟩)
  have h2 : ∀ z, z ∉ ⋃ i ∈ F, range (block g i) → ∀ j, z ∈ G j ↔ proj g z ∈ W j := by
    refine fun z hz j ↦ ⟨?_, fun h ↦ Or.inl ⟨h, hz⟩⟩
    rintro (h | h)
    · exact h.1
    · obtain ⟨i, hi, p, -, rfl⟩ := mem_iUnion₂.1 h
      exact (hz (mem_biUnion hi ⟨p, rfl⟩)).elim
  refine ⟨G, fun j ↦ ?_, fun j ↦ ?_, eq_univ_of_forall fun z ↦ mem_iUnion.2 ?_, fun z ↦ ?_⟩
  · exact (((hW j).preimage (continuous_proj g)).sdiff hC).union
      (isOpen_biUnion fun i _ ↦ isOpenMap_block i _ (hR i j))
  · rintro z (⟨h, hz⟩ | h)
    · have h' := hVO j (subset_closure (hWV j h))
      rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
      · exact hVU j (subset_closure (hWV j h))
      · refine hE j i (fun hi ↦ hz (mem_biUnion (x := i) ?_ ⟨p, rfl⟩)) p h'
        exact Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨j, Finset.mem_univ _, hi⟩)
    · obtain ⟨i, -, p, hp, rfl⟩ := mem_iUnion₂.1 h
      exact hRU i j hp
  · by_cases hz : z ∈ ⋃ i ∈ F, range (block g i)
    · obtain ⟨i, hi, p, rfl⟩ := mem_iUnion₂.1 hz
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hRc i ▸ mem_univ p)
      exact ⟨j, (h1 i hi p j).2 hj⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.1 (hWc ▸ mem_univ (proj g z))
      exact ⟨j, (h2 z hz j).2 hj⟩
  · by_cases hz : z ∈ ⋃ i ∈ F, range (block g i)
    · obtain ⟨i, hi, p, rfl⟩ := mem_iUnion₂.1 hz
      simpa only [h1 i hi p] using hRn i p
    · simpa only [h2 z hz] using hWn (proj g z)

end TopologyByExample.OpenProblems.Resolved.Attach
