/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.SparseTwin013

/-!
# Category in nodec spaces of countable extent

Nowhere dense sets are closed discrete, hence countable. If countable
sets are closed, every meagre set then has empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every meagre subset of a nodec space of countable extent is countable. -/
theorem countable_meagre (hn : NodecSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    {M : Set X} (hm : IsMeagre M) : M.Countable := by
  obtain ⟨S,h,hc,hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  exact (hc.sUnion fun N hN ↦ countableExtent_iff.mp he N (hn _ (h N hN))
    (NodecSpace.iff_discrete.mp hn N (h N hN))).mono hs

/-- A meagre nodec space with countable extent is countable. -/
theorem countable_of_meagre (hn : NodecSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    (hm : IsMeagre (univ : Set X)) : Countable X :=
  countable_univ_iff.mp (hn.countable_meagre he hm)

/-- If countable subsets are closed, every such space is Baire. -/
theorem baire_of_countableExtent [CountableSetsClosed X] (hn : NodecSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    BaireSpace X := by
  refine baireSpace_iff_interior_iUnion_eq_empty.mpr fun F _ hf ↦ ?_
  have h : (⋃ n, F n).Countable :=
    hn.countable_meagre he (isMeagre_iUnion fun n ↦ (hf n).isMeagre)
  apply not_nonempty_iff_eq_empty.mp
  rintro ⟨x,hx⟩
  have hu := mem_interior_iff_mem_nhds.mp hx
  have hv :=
    (CountableSetsClosed.out ((⋃ n, F n) \ {x}) (h.mono sdiff_subset)).isOpen_compl
  obtain ⟨n,hm⟩ := mem_iUnion.mp (interior_subset hx)
  apply isNowhereDense_iff_forall_notMem_nhds.mp (hf n) x hm
  filter_upwards [hu,hv.mem_nhds (show x ∉ (⋃ n, F n) \ {x} from fun h ↦ h.2 rfl)] with y hy hz
  have : y = x := by_contra fun h ↦ hz ⟨hy,h⟩
  exact this.symm ▸ subset_closure hm

end TopologyByExample.NodecSpace
