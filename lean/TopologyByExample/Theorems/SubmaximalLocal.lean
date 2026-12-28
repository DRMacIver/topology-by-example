/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalExtent
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.LocalMeagre
public import TopologyByExample.Theorems.NodecCompactSets

/-!
# Local criteria for σ-discreteness in submaximal spaces

The nonisolated part of a locally σ-discrete submaximal space
is locally meagre. Its meagreness gives a countable cover by
discrete sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a submaximal space σ-discreteness follows from the local condition. -/
theorem sigmaDiscrete_of_local (h : SubmaximalSpace X)
    (hl : ∀ x : X, ∃ U ∈ 𝓝 x, SigmaDiscreteSpace U) : SigmaDiscreteSpace X := by
  have : TDSpace X := h.tHalf.td
  let D := {x : X | ¬ IsOpen ({x} : Set X)}
  have hm : IsMeagre D := by
    refine isMeagre_of_locally ?_
    rintro O ho ⟨x, hx⟩
    obtain ⟨U, hu, hs⟩ := hl x
    obtain ⟨V, hv, hv', hxv⟩ := mem_nhds_iff.mp (Filter.inter_mem (ho.mem_nhds hx) hu)
    refine ⟨V, hv.trans inter_subset_left, hv', ⟨x, hxv⟩, ?_⟩
    obtain ⟨A, he, hd⟩ := hs
    let E (n : ℕ) := D ∩ (Subtype.val '' A n)
    have hn (n) : IsNowhereDense (E n) :=
      TDSpace.nowhereDense_of_discrete
        (((hd n).image IsInducing.subtypeVal).mono inter_subset_right) (fun _ hy ↦ hy.1)
    refine (isMeagre_iUnion fun n ↦ (hn n).isMeagre).mono fun y hy ↦ ?_
    let u : U := ⟨y, (hv hy.1).2⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ u))
    exact mem_iUnion.mpr ⟨n, hy.2, u, hn, rfl⟩
  obtain ⟨S, hd, hc, he⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  have ht : (insert Dᶜ S).Nonempty := ⟨_, mem_insert _ _⟩
  obtain ⟨A, ha⟩ := (hc.insert Dᶜ).exists_eq_range ht
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · rw [← sUnion_range, ← ha, sUnion_insert]
    exact or_iff_not_imp_left.mpr fun hx ↦ he (by_contra hx)
  have hh : A n ∈ insert Dᶜ S := ha.symm ▸ mem_range_self n
  rcases hh with hh | hh
  · rw [hh]
    exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, by_contra hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  exact NodecSpace.iff_discrete.mp h.nodec _ (hd _ hh)

/-- A locally Lindelöf submaximal space is σ-discrete. -/
theorem sigmaDiscrete_of_locallyLindelof [hl : LocallyLindelofSpace X]
    (h : SubmaximalSpace X) : SigmaDiscreteSpace X := by
  refine h.sigmaDiscrete_of_local fun x ↦ ?_
  obtain ⟨U, hu, hs⟩ := hl.out x
  have := isLindelof_iff_lindelofSpace.mp hs
  exact ⟨U, hu, (h.of_isEmbedding .subtypeVal).sigmaDiscrete_of_extent
    countableExtent_of_lindelofSpace⟩

/-- A locally separable submaximal space is σ-discrete. -/
theorem sigmaDiscrete_of_locallySeparable [hl : LocallySeparableSpace X]
    (h : SubmaximalSpace X) : SigmaDiscreteSpace X := by
  refine h.sigmaDiscrete_of_local fun x ↦ ?_
  obtain ⟨U, hu, hs⟩ := hl.out x
  exact ⟨U, hu, (h.of_isEmbedding .subtypeVal).sigmaDiscrete⟩

end TopologyByExample.SubmaximalSpace
