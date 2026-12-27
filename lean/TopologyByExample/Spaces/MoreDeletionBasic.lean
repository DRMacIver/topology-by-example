/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin062

/-!
# Closed discrete kernels after countable deletions

Each countable set in the refinement is closed and discrete. A countable
subcover by old neighbourhoods and its exceptions therefore give a
kernel for any neighbourhood assignment over a Lindelöf space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- Every countable subset is discrete in the refinement. -/
theorem discrete_countable {S : Set (CountableDeletion X)} (hs : S.Countable) :
    IsDiscrete S := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨(S \ {x})ᶜ, (isClosedOfCountable (hs.mono sdiff_subset)).isOpen_compl, ?_⟩
  ext y
  exact ⟨fun h ↦ by_contra fun e ↦ h.1 ⟨h.2, e⟩, fun h ↦
    ⟨fun e ↦ e.2 h, (show y = x from h).symm ▸ hx⟩⟩

/-- A Lindelöf original suffices for the van Douwen D property. -/
theorem d_space [LindelofSpace X] : VanDouwenDSpace (CountableDeletion X) := by
  intro N hN
  choose V ho hx hc using fun x ↦ near_open (hN x).2 (hN x).1
  have hU : (univ : Set X) ⊆ ⋃ x, V x := fun x _ ↦ mem_iUnion.mpr ⟨mk x, hx _⟩
  obtain ⟨I, hi, he⟩ := isLindelof_univ.elim_countable_subcover V ho hU
  let E := ⋃ x ∈ I, out ⁻¹' V x \ N x
  have hd : (I ∪ E).Countable := hi.union (hi.biUnion fun x _ ↦ hc x)
  refine ⟨_, isClosedOfCountable hd, discrete_countable hd, eq_univ_of_forall fun y ↦ ?_⟩
  obtain ⟨x, hxi, hy⟩ := mem_iUnion₂.mp (he (mem_univ (out y)))
  by_cases h : y ∈ N x
  · exact mem_iUnion₂.mpr ⟨x, Or.inl hxi, h⟩
  exact mem_iUnion₂.mpr ⟨y, Or.inr (mem_iUnion₂.mpr ⟨x, hxi, hy, h⟩), (hN y).1⟩

/-- When nonempty old opens are uncountable, no compact set is a neighbourhood. -/
theorem nowhere (h : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable) :
    NowhereLocallyCompactSpace (CountableDeletion X) where
  out K hk := by
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨V, hv, hm, C, hc, ht⟩ := isOpenIff.mp isOpen_interior x hx
    have hf := anticompactSpace.finite_of_isCompact K hk
    refine h V hv ⟨_, hm⟩ ((hc.union (hf.countable.image out)).mono fun y hy ↦ ?_)
    exact or_iff_not_imp_left.mpr fun hn ↦
      ⟨mk y, interior_subset (ht (mk y) hy hn), rfl⟩

end TopologyByExample.CountableDeletion
