/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle011
public import TopologyByExample.Theorems.LocalProperties

/-!
# Neighbourhoods in the walled two-ended quadrant

A countable base of the quadrant and two sequences of strip tails suffice.
Removing either end gives an open Hausdorff subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped NNReal

namespace TopologyByExample.WalledQuadrant

/-- Add the two countable neighbourhood bases at the ends to a basis on the quadrant. -/
theorem secondCountable : SecondCountableTopology WalledQuadrant := by
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis (ℝ≥0 × ℝ≥0)
  let D := (Set.image pt '' B) ∪ (range colNbhd ∪ range rowNbhd)
  have hd : D.Countable := (hb.image _).union ((countable_range _).union (countable_range _))
  refine IsTopologicalBasis.secondCountableTopology ?_ hd
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hu ↦ ?_
  · rintro _ (⟨V, hv, rfl⟩ | ⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact isOpenEmbedding_pt.isOpenMap _ (hB.isOpen hv)
    · exact isOpen_colNbhd n
    · exact isOpen_rowNbhd n
  obtain ⟨hp, hc, hr⟩ := isOpen_iff.mp hu
  cases x with
  | pt p =>
    obtain ⟨V, hv, hm, hs⟩ := hB.exists_subset_of_mem_open (show p ∈ pt ⁻¹' U from hx) hp
    exact ⟨_, Or.inl (mem_image_of_mem _ hv), mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩
  | colEnd =>
    obtain ⟨n, hn⟩ := hc hx
    refine ⟨_, Or.inr (Or.inl (mem_range_self n)), trivial, ?_⟩
    rintro (p | _ | _) h
    · exact hn _ h
    · exact hx
    · exact False.elim h
  | rowEnd =>
    obtain ⟨n, hn⟩ := hr hx
    refine ⟨_, Or.inr (Or.inr (mem_range_self n)), trivial, ?_⟩
    rintro (p | _ | _) h
    · exact hn _ h
    · exact False.elim h
    · exact hx

private theorem hausdorff_of_omit {S : Set WalledQuadrant}
    (h : colEnd ∉ S ∨ rowEnd ∉ S) : T2Space S := by
  constructor
  intro x y hxy
  have he : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  have hpt : x.val ∈ range pt ∨ y.val ∈ range pt := by
    have hx := x.property
    have hy := y.property
    cases ha : x.val <;> cases hb : y.val
    all_goals first | exact Or.inl (mem_range_self _) | exact Or.inr (mem_range_self _) | grind
  rcases hpt with ⟨p, hp⟩ | ⟨p, hp⟩
  · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation_pt p (hp.symm ▸ he)
    exact ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal,
      show x.val ∈ U from hp ▸ hx, hy, hd.preimage Subtype.val⟩
  · obtain ⟨U, V, hu, hv, hy, hx, hd⟩ := t2_separation_pt p (hp.symm ▸ he.symm)
    exact ⟨_, _, hv.preimage continuous_subtypeVal, hu.preimage continuous_subtypeVal,
      hx, show y.val ∈ U from hp ▸ hy, hd.symm.preimage Subtype.val⟩

/-- The complements of the two ends form an open Hausdorff cover. -/
theorem locallyHausdorff : LocallyHausdorffSpace WalledQuadrant := by
  constructor
  intro x
  by_cases h : x = rowEnd
  · subst x
    exact ⟨{colEnd}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds (by simp),
      hausdorff_of_omit (Or.inl (by simp))⟩
  exact ⟨{rowEnd}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds h,
    hausdorff_of_omit (Or.inr (by simp))⟩

end TopologyByExample.WalledQuadrant
