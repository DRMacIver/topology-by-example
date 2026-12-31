/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalStars
import TopologyByExample.Theorems.FunctionallyCountablePSpace

/-!
# Discrete closed families in normal pseudocompact spaces

The union of a discrete family of closed sets maps locally constantly onto
the indices of its nonempty members. Normality and pseudocompactness make
that index set finite, so ordinary normal separations suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] [PseudocompactSpace X]

/-- A discrete family of distinct closed subsets of a normal pseudocompact space is finite. -/
theorem IsDiscreteFamily.finite_of_normal_pseudocompact {S : Set (Set X)}
    (hd : IsDiscreteFamily (fun s : S ↦ s.val)) (hc : ∀ s ∈ S, IsClosed s) : S.Finite := by
  let I := S \ {∅}
  let f (i : I) : S := ⟨i.val, i.property.1⟩
  have hf : Function.Injective f := fun _ _ e ↦ Subtype.ext (congrArg (fun s : S ↦ s.val) e)
  obtain ⟨Z, hz, g, hg, hs⟩ := (hd.comp_injective hf).closed_onto
    (fun i ↦ hc _ i.property.1) (fun i ↦ ne_empty_iff_nonempty.mp i.property.2)
  have := PseudocompactSpace.closed hz
  have hi : (univ : Set I).Finite := hs.range_eq ▸ PseudocompactSpace.finite_range hg
  have hI : I.Finite := finite_coe_iff.mp (finite_univ_iff.mp hi)
  exact (hI.insert ∅).subset fun s h ↦ (eq_or_ne s ∅).imp_right fun e ↦ ⟨h, e⟩

/-- Normal pseudocompact spaces are collectionwise normal, with no point separation assumed. -/
theorem collectionwiseNormal_of_normal_pseudocompact : CollectionwiseNormalSpace X where
  expand S hc hd := by
    have := (hd.finite_of_normal_pseudocompact hc).to_subtype
    have sep (i : S) : SeparatedNhds i.val (⋃ j ∈ ({i} : Set S)ᶜ, j.val) := by
      apply normal_separation (hc _ i.property) (hd.isClosed_biUnion (fun j ↦ hc _ j.property) _)
      refine disjoint_left.mpr fun x hx h ↦ ?_
      obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hjx hx
    choose U V hu hv hsub hrest hdis using sep
    let W (i : S) := U i ∩ ⋂ j ∈ ({i} : Set S)ᶜ, V j
    refine ⟨W, fun i ↦ (hu i).inter ?_, fun i x hx ↦ ⟨hsub i hx, ?_⟩, fun i j h ↦ ?_⟩
    · exact (Set.toFinite _).isOpen_biInter fun j _ ↦ hv j
    · exact mem_iInter₂.mpr fun j hj ↦ hrest j (mem_iUnion₂.mpr ⟨i, Ne.symm hj, hx⟩)
    · exact (hdis i).mono inter_subset_left (inter_subset_right.trans (iInter₂_subset i h))

end TopologyByExample
