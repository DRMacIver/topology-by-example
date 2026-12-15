/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Encodable.Basic
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Open covers of Lindelöf spaces as sequences of singleton families

In a Lindelöf space every open cover `𝒰` has a countable subcover; enumerating it, we obtain a
sequence `𝒱 : ℕ → Set (Set X)` of subfamilies of `𝒰`, each with at most one member, whose
union covers `X`. Such a sequence is simultaneously `σ`-disjoint, `σ`-discrete, and has every
level finite, so it witnesses at once the weak covering properties defined by `σ`-indexed
refinements (screenability, weak `θ`-refinability, ...).

## Main results

* `TopologyByExample.LindelofSpace.exists_seq_subsingleton_subcover`: the sequence above.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.LindelofSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a Lindelöf space, every open cover `𝒰` is covered by a sequence of subfamilies of `𝒰`,
each having at most one member. -/
theorem exists_seq_subsingleton_subcover [LindelofSpace X] (𝒰 : Set (Set X))
    (h𝒰o : ∀ U ∈ 𝒰, IsOpen U) (h𝒰 : ⋃₀ 𝒰 = univ) :
    ∃ 𝒱 : ℕ → Set (Set X), (∀ n, 𝒱 n ⊆ 𝒰 ∧ (𝒱 n).Subsingleton) ∧ ⋃ n, ⋃₀ 𝒱 n = univ := by
  obtain ⟨𝒲, h𝒲𝒰, h𝒲c, h𝒲⟩ := isLindelof_univ.elim_countable_subcover_image
    (b := 𝒰) (c := id) h𝒰o (by simpa [← sUnion_eq_biUnion] using h𝒰.ge)
  let := h𝒲c.toEncodable
  refine ⟨fun n => {U | ∃ h : U ∈ 𝒲, Encodable.encode (⟨U, h⟩ : 𝒲) = n}, fun n => ⟨?_, ?_⟩, ?_⟩
  · rintro U ⟨hU, -⟩
    exact h𝒲𝒰 hU
  · rintro U ⟨hU, rfl⟩ V ⟨hV, hUV⟩
    exact congrArg Subtype.val (Encodable.encode_injective hUV).symm
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (h𝒲 (mem_univ x))
    exact mem_iUnion.mpr ⟨Encodable.encode (⟨U, hU⟩ : 𝒲), U, ⟨hU, rfl⟩, hxU⟩

end TopologyByExample.LindelofSpace
