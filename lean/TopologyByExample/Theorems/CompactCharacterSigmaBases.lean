/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterDevelopments
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Tactic.TypeStar

/-!
# Compact sets and σ-locally finite bases

Only countably many basic sets meet a given compact set, which gives
a countable outer base by taking finite unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableTypeSpace

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteBase X]

/-- A σ-locally finite base gives countable outer character at every compact set. -/
theorem countable_character_of_sigmaLocallyFiniteBase {K : Set X} (hk : IsCompact K) :
    (𝓝ˢ K).IsCountablyGenerated := by
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let S (n : ℕ) := {b : B n | ((b : Set X) ∩ K).Nonempty}
  have : ∀ n, Finite (S n) := fun n ↦ ((hl n).finite_nonempty_inter_compact hk).to_subtype
  let U (i : Σ n, S n) := i.2.val.val
  have ho (i : Σ n, S n) : IsOpen (U i) :=
    hb.isOpen (mem_iUnion.mpr ⟨i.1, i.2.val.property⟩)
  refine countable_character_of_local_bases hk U ho ?_
  intro x hx V hv hxV
  obtain ⟨W, hw, hxW, hs⟩ := hb.exists_subset_of_mem_open hxV hv
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  exact ⟨⟨n, ⟨⟨W, hn⟩, x, hxW, hx⟩⟩, hxW, hs⟩

/-- A space with a σ-locally finite base is of countable type. -/
theorem of_sigmaLocallyFiniteBase : CountableTypeSpace X :=
  fun K hk ↦ ⟨K, Subset.rfl, hk, countable_character_of_sigmaLocallyFiniteBase hk⟩

end TopologyByExample.CountableTypeSpace
