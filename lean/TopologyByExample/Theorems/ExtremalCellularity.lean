/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Tactic.TypeStar

/-!
# Cellularity of weakly Lindelöf extremally disconnected spaces

Cover the closure of an open union by closures of countable subunions.
Since these closures are open, weak Lindelöfness reduces the family
to countably many subunions with dense union in the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WeaklyLindelofSpace

variable {X : Type*} [TopologicalSpace X]

private theorem subunion {S : Set (Set X)} {x : X} {C : Set X}
    (hs : C ⊆ ⋃₀ S) (hc : C.Countable) (hx : x ∈ closure C) :
    ∃ T ⊆ S, T.Countable ∧ x ∈ closure (⋃₀ T) := by
  have : Countable C := hc.to_subtype
  choose f hf hmem using fun y : C ↦ mem_sUnion.mp (hs y.property)
  refine ⟨range f, range_subset_iff.mpr hf, countable_range _, closure_mono ?_ hx⟩
  exact fun y hy ↦ mem_sUnion.mpr ⟨_, mem_range_self ⟨y, hy⟩, hmem _⟩

variable [WeaklyLindelofSpace X] [ExtremallyDisconnected X]

private theorem ccc_of_subunions (S : Set (Set X)) (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id)
    (h : ∀ x ∈ closure (⋃₀ S), ∃ T ⊆ S, T.Countable ∧ x ∈ closure (⋃₀ T)) :
    S.Countable := by
  have aux (x : X) : ∃ T ⊆ S, T.Countable ∧ x ∈ closure (⋃₀ T) ∪ (closure (⋃₀ S))ᶜ := by
    by_cases hx : x ∈ closure (⋃₀ S)
    · obtain ⟨T, ht, hc, hm⟩ := h x hx
      exact ⟨T, ht, hc, .inl hm⟩
    · exact ⟨∅, empty_subset _, countable_empty, .inr hx⟩
  choose T ht hc hm using aux
  have hop (x : X) : IsOpen (⋃₀ T x) := isOpen_sUnion fun s hs ↦ (ho s (ht x hs)).1
  obtain ⟨A, ha, hA⟩ := elim (fun x ↦ closure (⋃₀ T x) ∪ (closure (⋃₀ S))ᶜ)
    (fun x ↦ (ExtremallyDisconnected.open_closure _ (hop x)).union isClosed_closure.isOpen_compl)
    (fun x ↦ ⟨x, hm x⟩)
  refine (ha.biUnion fun x _ ↦ hc x).mono fun s hs ↦ ?_
  obtain ⟨hso, hsn⟩ := ho s hs
  obtain ⟨y, hys, hy⟩ := hA.inter_open_nonempty s hso hsn
  obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp hy
  have hcl : y ∈ closure (⋃₀ T x) :=
    hm.resolve_right fun hn ↦ hn (subset_closure (mem_sUnion.mpr ⟨s, hs, hys⟩))
  obtain ⟨z, hzs, hz⟩ := mem_closure_iff.mp hcl s hso hys
  obtain ⟨t, htx, hzt⟩ := mem_sUnion.mp hz
  have he : s = t := by
    by_contra hne
    exact disjoint_left.mp (hd hs (ht x htx) hne) hzs hzt
  exact mem_iUnion₂.mpr ⟨x, hx, he.symm ▸ htx⟩

/-- Countable tightness suffices for the countable chain condition in a weakly
Lindelöf extremally disconnected space. -/
theorem ccc_of_ed_tight [CountablyTightSpace X] (S : Set (Set X))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  apply ccc_of_subunions S ho hd
  intro x hx
  obtain ⟨C, hs, hc, hx⟩ := CountablyTightSpace.out _ _ hx
  exact subunion hs hc hx

/-- Countable π-character suffices for the countable chain condition in a weakly
Lindelöf extremally disconnected space. -/
theorem ccc_of_ed_pi [CountablePiCharacter X] (S : Set (Set X))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  apply ccc_of_subunions S ho hd
  intro x hx
  obtain ⟨B, hb, hc⟩ := CountablePiCharacter.out x
  have hop := ExtremallyDisconnected.open_closure _ (isOpen_sUnion fun s hs ↦ (ho s hs).1)
  let C := {b ∈ B | (b ∩ ⋃₀ S).Nonempty}
  have : Countable C := (hc.mono (sep_subset _ _)).to_subtype
  choose y hy using fun b : C ↦ b.property.2
  refine subunion (C := range y) (range_subset_iff.mpr fun b ↦ (hy b).2)
    (countable_range _) (mem_closure_iff.mpr fun U hu hxu ↦ ?_)
  obtain ⟨b, hB, hs⟩ := hb.2 _ (hu.inter hop) ⟨hxu, hx⟩
  obtain ⟨hbo, z, hz⟩ := hb.1 _ hB
  have hbc : b ∈ C := ⟨hB, mem_closure_iff.mp (hs hz).2 b hbo hz⟩
  exact ⟨_, (hs (hy ⟨b, hbc⟩).1).1, mem_range_self _⟩

/-- Open components suffice for the countable chain condition in a weakly Lindelöf
extremally disconnected space. -/
theorem ccc_of_ed_components (h : LocalHomotopy.OpenComponents X) (S : Set (Set X))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  apply ccc_of_subunions S ho hd
  intro x hx
  obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hx _ (LocalHomotopy.components_iff.mp h x)
    mem_connectedComponent
  obtain ⟨s, hs, hsy⟩ := mem_sUnion.mp hys
  have cl : IsClopen (closure s) :=
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (ho _ hs).1⟩
  refine ⟨{s}, singleton_subset_iff.mpr hs, countable_singleton _, ?_⟩
  rw [sUnion_singleton]
  exact cl.connectedComponent_subset (subset_closure hsy)
    (connectedComponent_eq hy ▸ mem_connectedComponent)

end TopologyByExample.WeaklyLindelofSpace
