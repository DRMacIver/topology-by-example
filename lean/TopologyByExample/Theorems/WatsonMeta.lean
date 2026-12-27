/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.Refinements

/-!
# Meta-Lindelöf and metacompact forms of the Fleissner–Watson theorem

The indexed open refinement used in the cardinal induction is supplied by
the subtype of members of a point-countable open refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Watson

open Set OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
  [NormalSpace X]

/-- Diamond for stationary systems gives paracompactness in normal, locally
compact Hausdorff meta-Lindelöf spaces. -/
theorem paracompact_meta (h : DiamondForStationarySystemsUniv.{u})
    [hm : MetaLindelofSpace X] : ParacompactSpace X := by
  apply CompactHausdorff.diamondStat_normal_locallyCompact_t2_metalindelof_paracompact h
  intro A ha hcov
  obtain ⟨V, hv, hp⟩ := hm.refineCover A ha hcov
  refine ⟨V 0, Subtype.val, fun i ↦ (hv 0).isOpen i i.property,
    fun i ↦ (hv 0).refines i i.property, fun x ↦ ?_, ?_⟩
  · refine ((hp x).preimage (f := Subtype.val) Subtype.val_injective).mono ?_
    exact fun i hi ↦ ⟨i.property, hi⟩
  · exact eq_univ_iff_forall.mpr fun x ↦ by
      obtain ⟨U, hu, hx⟩ := Refinements.member (hv 0).cover x
      exact mem_iUnion.mpr ⟨⟨U, hu⟩, hx⟩

/-- In particular, metacompactness suffices. -/
theorem paracompact_metacompact (h : DiamondForStationarySystemsUniv.{u})
    [MetacompactSpace X] : ParacompactSpace X := by
  have : MetaLindelofSpace X := meta_of_metacompact
  exact paracompact_meta h

end TopologyByExample.Watson
