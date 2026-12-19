/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Tactic.TypeStar

/-!
# Regular open sets in cut-point spaces

Every connected open subset of a cut-point space is regular open.
Consequently a locally connected cut-point space is semiregular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CutPointSpace

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X]

/-- In a cut-point space a preconnected set contains the interior of its closure. -/
theorem interior_closure_subset_of_preconnected {V : Set X} (hv : IsPreconnected V) :
    interior (closure V) ⊆ V := by
  intro x hx
  by_contra hn
  have h := cut x
  unfold IsPreconnected at h
  push Not at h
  obtain ⟨A, B, ha, hb, hc, ⟨a, -, ha'⟩, ⟨b, -, hb'⟩, hd⟩ := h
  have hsub : A ∩ B ⊆ {x} := by
    intro z hz
    by_contra hzx
    exact notMem_empty z (hd ▸ (show z ∈ ({x} : Set X)ᶜ ∩ (A ∩ B) from ⟨hzx, hz⟩))
  have meet (S T : Set X) (hs : IsOpen S) (ht : IsOpen T) (hns : S.Nonempty)
      (hst : S ∩ T ⊆ {x}) (hcov : {x}ᶜ ⊆ S ∪ T) : (V ∩ S).Nonempty := by
    have hall : univ ⊆ S ∪ (T ∪ interior (closure V)) := by
      intro z _
      by_cases he : z = x
      · exact Or.inr (Or.inr (he.symm ▸ hx))
      exact (hcov he).imp_right Or.inl
    obtain ⟨z, -, hzs, hz⟩ := isPreconnected_univ _ _ hs (ht.union isOpen_interior) hall
      (by rwa [univ_inter]) ⟨x, mem_univ _, Or.inr hx⟩
    have hzv : z ∈ interior (closure V) := hz.elim
      (fun h ↦ (show z = x from hst ⟨hzs, h⟩).symm ▸ hx) id
    obtain ⟨w, hws, hwv⟩ := mem_closure_iff.mp (interior_subset hzv) S hs hzs
    exact ⟨w, hwv, hws⟩
  have hV : V ⊆ A ∪ B := fun w hw ↦ hc (fun he ↦ hn ((show w = x from he) ▸ hw))
  obtain ⟨w, hwv, hwab⟩ := hv A B ha hb hV (meet A B ha hb ⟨a, ha'⟩ hsub hc)
    (meet B A hb ha ⟨b, hb'⟩ ((inter_comm ..).subset.trans hsub) (hc.trans (union_comm ..).subset))
  exact hn ((show w = x from hsub hwab) ▸ hwv)

/-- In a locally connected cut-point space the connected open neighbourhoods
give a basis of regular open sets. -/
theorem semiregular_of_locallyConnected [LocallyConnectedSpace X] : SemiregularSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun S hs ↦ ?_) fun x U hx hu ↦ ?_⟩
  · rw [← (show interior (closure S) = S from hs)]
    exact isOpen_interior
  have ho : IsOpen (connectedComponentIn U x) := hu.connectedComponentIn
  have hc : IsPreconnected (connectedComponentIn U x) := isPreconnected_connectedComponentIn
  exact ⟨_, (interior_closure_subset_of_preconnected hc).antisymm
    (interior_maximal subset_closure ho), mem_connectedComponentIn hx,
      connectedComponentIn_subset _ _⟩

end TopologyByExample.CutPointSpace
