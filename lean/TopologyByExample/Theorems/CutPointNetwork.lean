/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.Networks
import Mathlib.Tactic.TypeStar

/-!
# Networks from pairs in a dense set

Every open neighbourhood of a cut point meets both sides of any cut.
If the neighbourhood is connected, then the points required to connect two
of its members on opposite sides form a network member at the cut point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CutPointSpace

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X] [LocallyConnectedSpace X]

/-- The points common to all connected sets containing a given pair, for pairs
from a dense set, form a network in a locally connected cut-point space. -/
theorem network_of_dense {D : Set X} (hD : Dense D) :
    Cardinals.IsNetwork (range fun p : D × D ↦
      {x : X | ∀ V : Set X, IsPreconnected V → p.1.val ∈ V → p.2.val ∈ V → x ∈ V}) := by
  intro x U hu hx
  let V := connectedComponentIn U x
  have hv : IsOpen V := hu.connectedComponentIn
  have hxv : x ∈ V := mem_connectedComponentIn hx
  have h := cut x
  unfold IsPreconnected at h
  push Not at h
  obtain ⟨A, B, ha, hb, hc, ⟨a, -, ha'⟩, ⟨b, -, hb'⟩, hd⟩ := h
  have hsub : A ∩ B ⊆ {x} := by
    intro z hz
    by_contra hn
    exact notMem_empty z (hd ▸ (show z ∈ ({x} : Set X)ᶜ ∩ (A ∩ B) from ⟨hn, hz⟩))
  have meet (S T : Set X) (hs : IsOpen S) (ht : IsOpen T) (hns : S.Nonempty)
      (hst : S ∩ T ⊆ {x}) (hcov : {x}ᶜ ⊆ S ∪ T) : (V ∩ S).Nonempty := by
    have hall : univ ⊆ S ∪ (T ∪ V) := by
      intro z _
      by_cases he : z = x
      · exact Or.inr (Or.inr (he.symm ▸ hxv))
      exact (hcov he).imp_right Or.inl
    obtain ⟨z, -, hzs, hzt | hzv⟩ := isPreconnected_univ _ _ hs (ht.union hv) hall
      (by rwa [univ_inter]) ⟨x, mem_univ _, Or.inr hxv⟩
    · exact ⟨x, hxv, (show z = x from hst ⟨hzs, hzt⟩) ▸ hzs⟩
    exact ⟨z, hzv, hzs⟩
  obtain ⟨y, hy, hyv, hya⟩ := hD.exists_mem_open (hv.inter ha)
    (meet A B ha hb ⟨a, ha'⟩ hsub hc)
  obtain ⟨z, hz, hzv, hzb⟩ := hD.exists_mem_open (hv.inter hb)
    (meet B A hb ha ⟨b, hb'⟩ ((inter_comm ..).subset.trans hsub) (hc.trans (union_comm ..).subset))
  refine ⟨_, ⟨(⟨y, hy⟩, ⟨z, hz⟩), rfl⟩, ?_, fun w hw ↦
    connectedComponentIn_subset _ _ (hw V isPreconnected_connectedComponentIn hyv hzv)⟩
  intro W hw hyw hzw
  by_contra hn
  have hW : W ⊆ A ∪ B := fun w h ↦ hc (fun he ↦ hn ((show w = x from he) ▸ h))
  obtain ⟨w, hww, hwab⟩ := hw A B ha hb hW ⟨y, hyw, hya⟩ ⟨z, hzw, hzb⟩
  exact hn ((show w = x from hsub hwab) ▸ hww)

/-- A separable locally connected cut-point space has a countable network. -/
theorem countableNetwork_of_separable [SeparableSpace X] : CountableNetwork X := by
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  have : Countable D := hd
  exact ⟨_, countable_range _, network_of_dense hD⟩

end TopologyByExample.CutPointSpace
