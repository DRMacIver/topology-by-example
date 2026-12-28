/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaWeight
public import TopologyByExample.Cardinals.TinyBundle004

/-!
# An exact test size at the empty support

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable (A : Type) [Nonempty A] (q : Rule)

/-- At the empty point one must test every coordinate to exclude all singletons. -/
theorem pseudo_at_empty :
    Cardinals.localPseudocharacter (Model A q)
      (smallPoint A q ⟨∅, countable_empty, empty_subset _⟩) = size A := by
  let x := smallPoint A q ⟨∅, countable_empty, empty_subset _⟩
  refine le_antisymm (le_trans (b := Cardinals.pseudocharacter (Model A q)) ?_ ?_) ?_
  · exact (le_ciSup (f := Cardinals.localPseudocharacter (Model A q))
      bddAbove_of_small x).trans (le_max_right _ _)
  · exact (Cardinals.pseudocharacter_le_character _).trans
      ((Cardinals.character_le_weight _).trans_eq (weight A q))
  obtain ⟨U, ho, hi, he⟩ := Cardinals.exists_sInter_eq_singleton_mk_eq_localPseudocharacter x
  have hx : x ∈ ⋂₀ U := hi.symm ▸ mem_singleton x
  choose K hk hs using fun u : U ↦ RankedP.isOpen_iff.mp (ho _ u.property) x
    (mem_sInter.mp hx _ u.property)
  refine le_trans (b := #U) (labels_cover (q := q) K (fun u ↦ countable_le (hk u)) ?_) he.le
  intro i h
  by_contra hn
  let y := smallPoint A q ⟨{i}, countable_singleton _, singleton_subset_iff.mpr h⟩
  have hy : y ∈ ⋂₀ U := by
    refine mem_sInter.mpr fun u hu ↦ hs ⟨u, hu⟩ (fun j hj ↦ ⟨fun e ↦ ?_, False.elim⟩)
    subst j
    exact (hn (mem_iUnion.mpr ⟨⟨u, hu⟩, hj⟩)).elim
  rw [hi, mem_singleton_iff] at hy
  exact (show i ∉ x.val from notMem_empty _) (hy ▸ (show i ∈ y.val from mem_singleton _))

theorem pseudocharacter : Cardinals.pseudocharacter (Model A q) = size A := by
  refine le_antisymm ((Cardinals.pseudocharacter_le_character _).trans
    ((Cardinals.character_le_weight _).trans_eq (weight A q))) ?_
  rw [← pseudo_at_empty A q]
  exact (le_ciSup (f := Cardinals.localPseudocharacter (Model A q))
    bddAbove_of_small _).trans (le_max_right _ _)

end TopologyByExample.RankedSigma
