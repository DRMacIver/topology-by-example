/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterDevelopments
public import TopologyByExample.Spaces.SorgenfreyLine
import Mathlib.Tactic.TypeStar

/-!
# Countable type of subspaces of the Sorgenfrey line

In any first-countable space, the union of local bases at the points
of a countable compact set yields countable character there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable compact subset of a first-countable space has countable character. -/
theorem CountableTypeSpace.countable_of_firstCountable [FirstCountableTopology X]
    {K : Set X} (hk : IsCompact K) (hc : K.Countable) : (𝓝ˢ K).IsCountablyGenerated := by
  have : Countable K := hc.to_subtype
  choose B ho hb using fun x : K ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
  refine countable_character_of_local_bases hk (fun i : K × ℕ ↦ B i.1 i.2)
    (fun i ↦ (ho i.1 i.2).2) ?_
  intro x hx U hu hxu
  obtain ⟨n, -, hn⟩ := (hb ⟨x, hx⟩).toHasBasis.mem_iff.mp (hu.mem_nhds hxu)
  exact ⟨(⟨x, hx⟩, n), (ho _ n).1, hn⟩

/-- All compact sets may themselves serve as witnesses in this case. -/
theorem CountableTypeSpace.of_countable_compacta [FirstCountableTopology X]
    (h : ∀ K : Set X, IsCompact K → K.Countable) : CountableTypeSpace X :=
  fun K hk ↦ ⟨K, Subset.rfl, hk, countable_of_firstCountable hk (h K hk)⟩

/-- Every subspace of the Sorgenfrey line is of countable type. -/
theorem SorgenfreyLine.countableType_of_embedding {f : X → SorgenfreyLine} (hf : IsEmbedding f) :
    CountableTypeSpace X := by
  have := hf.firstCountableTopology
  refine CountableTypeSpace.of_countable_compacta fun K hk ↦ ?_
  exact ((countable_of_isCompact (hk.image hf.continuous)).preimage hf.injective).mono
    (subset_preimage_image f K)

/-- The Sorgenfrey line is of countable type. -/
theorem SorgenfreyLine.countableType : CountableTypeSpace SorgenfreyLine :=
  countableType_of_embedding IsEmbedding.id

end TopologyByExample
