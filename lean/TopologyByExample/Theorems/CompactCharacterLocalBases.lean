/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterDevelopments
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Tactic.TypeStar

/-!
# Local second countability and compact sets

A finite family of second countable open sets covering a compact set
provides a countable family of open sets generating the topology there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableTypeSpace

variable {X : Type*} [TopologicalSpace X] [h : LocallySecondCountableSpace X]

/-- Every compact set in a locally second countable space has countable character. -/
theorem countable_character_of_locallySecondCountable {K : Set X} (hk : IsCompact K) :
    (𝓝ˢ K).IsCountablyGenerated := by
  classical
  choose V hv hb using h.out
  let U (x : X) := interior (V x)
  have ho (x : X) : IsOpen (U x) := isOpen_interior
  have : ∀ x, SecondCountableTopology (U x) := fun x ↦ by
    have : SecondCountableTopology (V x) := hb x
    exact (IsEmbedding.inclusion (interior_subset (s := V x))).secondCountableTopology
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hv x)⟩
  let I (i : s) := countableBasis (U i.val)
  have : ∀ i, Countable (I i) := fun i ↦ (countable_countableBasis (U i.val)).to_subtype
  let B (a : Σ i, I i) := Subtype.val '' a.2.val
  have hB (a : Σ i, I i) : IsOpen (B a) :=
    (ho a.1.val).isOpenMap_subtypeVal _ (isOpen_of_mem_countableBasis a.2.property)
  refine countable_character_of_local_bases hk B hB ?_
  intro x hx W hw hxW
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs hx)
  have hm : (⟨x, hxi⟩ : U i) ∈ Subtype.val ⁻¹' W := hxW
  obtain ⟨A, ha, hxa, ht⟩ := (isBasis_countableBasis (U i)).exists_subset_of_mem_open
    hm (hw.preimage continuous_subtypeVal)
  exact ⟨⟨⟨i, hi⟩, ⟨A, ha⟩⟩, ⟨⟨x, hxi⟩, hxa, rfl⟩, image_subset_iff.mpr ht⟩

/-- Every locally second countable space is of countable type. -/
theorem of_locallySecondCountable : CountableTypeSpace X :=
  fun K hk ↦ ⟨K, Subset.rfl, hk, countable_character_of_locallySecondCountable hk⟩

end TopologyByExample.CountableTypeSpace
