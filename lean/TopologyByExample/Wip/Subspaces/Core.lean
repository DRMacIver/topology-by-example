/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.GDelta.Basic

/-!
# Discrete images in the elementary inclusion problem

A locally closed set with somewhere dense image contains a nonempty open set.
For a discrete subspace this gives an isolated point of the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SubspaceExperiment

variable {X : Type*} [TopologicalSpace X] {s : Set X}

/-- Local closedness lets us detect nowhere density by the interior of the set itself. -/
theorem nowhereDense_iff_interior (hl : IsLocallyClosed s) :
    IsNowhereDense s ↔ interior s = ∅ := by
  refine ⟨fun h ↦ eq_empty_of_subset_empty
    ((interior_mono subset_closure).trans (show interior (closure s) ⊆ ∅ from h.subset)), ?_⟩
  intro he
  obtain ⟨U, ho, hU⟩ := ((isLocallyClosed_tfae _).out 1 5).mp hl
  refine eq_empty_of_subset_empty fun x hx ↦ ?_
  obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp (interior_subset hx) _ isOpen_interior hx
  have sub : U ∩ interior (closure s) ⊆ s :=
    (inter_subset_inter_right U interior_subset).trans hU.symm.subset
  exact notMem_empty y (he.subset (interior_maximal sub (ho.inter isOpen_interior)
    (show y ∈ U ∩ interior (closure s) from ⟨(hU.subset hys).1, hy⟩)))

/-- An open part of a discrete subspace yields an open singleton in the ambient space. -/
theorem isolated_of_discrete (hd : IsDiscrete s) (hl : IsLocallyClosed s)
    (hn : ¬ IsNowhereDense s) : ∃ x ∈ s, IsOpen ({x} : Set X) := by
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp (mt (nowhereDense_iff_interior hl).mpr hn)
  have hs := interior_subset hx
  obtain ⟨U, ho, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hs
  have eq : U ∩ interior s = {x} := Subset.antisymm
    ((inter_subset_inter_right U interior_subset).trans hU.subset)
    (singleton_subset_iff.mpr ⟨(hU.symm.subset (mem_singleton x)).1, hx⟩)
  exact ⟨x, hs, eq ▸ ho.inter isOpen_interior⟩

/-- In particular, a locally closed subsingleton is open or nowhere dense. -/
theorem open_or_nowhereDense (hs : s.Subsingleton) (hl : IsLocallyClosed s) :
    IsOpen s ∨ IsNowhereDense s := by
  refine or_iff_not_imp_right.mpr fun hn ↦ ?_
  obtain ⟨x, hx, ho⟩ := isolated_of_discrete hs.isDiscrete hl hn
  rwa [hs.eq_singleton_of_mem hx]

/-- A proper discrete subspace of a connected space is nowhere dense if the
subspace is closed or the ambient space is T₁. -/
theorem nowhereDense_of_discrete [PreconnectedSpace X] (hd : IsDiscrete s)
    (hp : s ≠ univ) (h : IsClosed s ∨ T1Space X) : IsNowhereDense s := by
  have hl : IsLocallyClosed s := by
    rcases h with hc | ht
    · exact hc.isLocallyClosed
    · exact hd.isLocallyClosed
  by_contra hn
  obtain ⟨x, hx, ho⟩ := isolated_of_discrete hd hl hn
  have hc : IsClosed ({x} : Set X) := by
    rcases h with hc | ht
    · exact isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hx) hd hc
    · exact isClosed_singleton
  exact hp (eq_univ_of_univ_subset ((IsClopen.eq_univ ⟨hc, ho⟩
    (singleton_nonempty x)).symm.subset.trans (singleton_subset_iff.mpr hx)))

end TopologyByExample.SubspaceExperiment
