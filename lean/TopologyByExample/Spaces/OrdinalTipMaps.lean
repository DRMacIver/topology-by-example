/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTip
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# Maps into the ordinal space with a closed tip

When the space is embedded as a closed subspace, a map out of a second
countable space has closed preimage of the ordinal part. A countable
dense subset of this preimage already supplies a bound on the ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrdinalTip

open Space

/-- The inverse image of the ordinal part is closed, even in maps into
an ambient space in which the entire extension is closed. -/
theorem closed_preimage {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [SecondCountableTopology Z] {i : Space → Y} (hi : IsClosedEmbedding i)
    {f : Z → Y} (hf : Continuous f) : IsClosed (f ⁻¹' (i '' range ord)) := by
  let S := f ⁻¹' (i '' range ord)
  obtain ⟨D, hc, hd⟩ := exists_countable_dense S
  have := hc.to_subtype
  have aux (x : D) : ∃ a, i (ord a) = f x.val.val := by
    obtain ⟨_, ⟨a, rfl⟩, h⟩ := x.val.property
    exact ⟨a, h⟩
  choose a ha using aux
  obtain ⟨b, hb⟩ := bound a
  let T := f ⁻¹' (i '' (ord '' Iic b))
  have ht : IsClosed T :=
    (hi.isClosedMap _ (isOpen_compl_iff.mp (tail_open b))).preimage hf
  have he : S = T := by
    refine subset_antisymm ?_ (preimage_mono (image_mono (image_subset_range _ _)))
    have hs : D ⊆ (Subtype.val : S → Z) ⁻¹' T := by
      intro x hx
      let d : D := ⟨x, hx⟩
      exact ⟨_, mem_image_of_mem _ (show a d ∈ Iic b from hb d), ha d⟩
    intro x hx
    exact closure_minimal hs (ht.preimage continuous_subtypeVal) (hd ⟨x, hx⟩)
  change IsClosed S
  rw [he]
  exact ht

theorem tip_closed : IsClosed ({tip} : Set Space) := by
  rw [← isOpen_compl_iff, ← range_eq]
  exact embedding.isOpen_range

/-- The added point is its own path component and is not isolated. -/
theorem not_openPaths : ¬ LocalHomotopy.OpenPathComponents Space := by
  intro h
  have ho := LocalHomotopy.paths_iff.mp h tip
  obtain ⟨a, ha⟩ := ho.2 (mem_pathComponent_self _)
  obtain ⟨p⟩ := mem_pathComponent_iff.mp ha
  have hc := closed_preimage (IsClosedEmbedding.id (X := Space)) p.continuous
  rw [image_id, range_eq, preimage_compl, isClosed_compl_iff] at hc
  have hp : IsClopen (p ⁻¹' {tip}) := ⟨tip_closed.preimage p.continuous, hc⟩
  have he := hp.eq_univ ⟨0, p.source⟩
  have hz : p 1 = tip := show 1 ∈ p ⁻¹' {tip} from he.symm ▸ mem_univ _
  rw [p.target] at hz
  contradiction

end TopologyByExample.OrdinalTip
