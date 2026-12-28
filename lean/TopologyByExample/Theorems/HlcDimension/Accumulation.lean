/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Hereditary
import Mathlib.Tactic.TypeStar

/-!
# Disjoint connected crossings cannot accumulate away from their common end

If disjoint open sets meet a fixed connected set, and their union with
it is connected, then any limit point away from the fixed set must be
in the closure of an individual piece. Adjoining that point still gives
a connected space, so it has connected neighborhoods away from the
fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

/-- Adjoining connected sets all meeting the same connected set. -/
theorem connected_adjoin (ha : IsConnected A) (hb : ∀ x ∈ B,
    ∃ C : Set X, IsConnected C ∧ x ∈ C ∧ C ⊆ B ∧ (C ∩ A).Nonempty) :
    IsConnected (A ∪ B) := by
  obtain ⟨a, haa⟩ := ha.1
  have he : A ∪ B = connectedComponentIn (A ∪ B) a := by
    refine Subset.antisymm ?_ (connectedComponentIn_subset _ _)
    rintro x (hx | hx)
    · exact ha.2.subset_connectedComponentIn haa subset_union_left hx
    obtain ⟨C, hc, hxc, hcb, hca⟩ := hb x hx
    exact (hc.union hca ha).2.subset_connectedComponentIn (Or.inr haa)
      (union_subset (hcb.trans subset_union_right) subset_union_left) (Or.inl hxc)
  rw [he]
  exact isConnected_connectedComponentIn_iff.mpr (Or.inl haa)

/-- A family of relatively clopen pieces accumulating off the common
connected set must contain one piece accumulating there. -/
theorem Hereditary.no_limit (h : Hereditary X) (hc : IsConnected (A ∪ B))
    (hxa : x ∉ closure A)
    (hp : ∀ y ∈ B, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ x ∉ closure U ∧ closure U ∩ B ⊆ U) :
    x ∉ closure B := by
  intro hx
  have hi := connected_insert hc (closure_mono subset_union_right hx)
  obtain ⟨V, hv, hxv, hsub, hk⟩ :=
    h.shrink hi (mem_insert _ _) isClosed_closure.isOpen_compl hxa
  obtain ⟨y, hyv, hyb⟩ := mem_closure_iff.mp hx _ hv hxv
  obtain ⟨U, hu, hyu, hxu, hcl⟩ := hp y hyb
  have hl : closure U ∩ (insert x (A ∪ B) ∩ V) ⊆ U := by
    rintro z ⟨hz, (rfl | hz' | hz'), hvz⟩
    · exact (hxu hz).elim
    · exact (hsub hvz (subset_closure hz')).elim
    · exact hcl ⟨hz, hz'⟩
  have hs := hk.2.subset_of_closure_inter_subset hu ⟨y, ⟨Or.inr (Or.inr hyb), hyv⟩, hyu⟩ hl
  exact hxu (subset_closure (hs ⟨mem_insert _ _, hxv⟩))

variable {ι : Type*}

/-- Pairwise disjoint open connected sets intersecting a common connected
set have no additional limit points off its closure. -/
theorem Hereditary.no_limit_iUnion (h : Hereditary X) (ha : IsConnected A)
    {V : ι → Set X} (ho : ∀ i, IsOpen (V i)) (hc : ∀ i, IsConnected (V i))
    (hv : ∀ i, (V i ∩ A).Nonempty) (hd : Pairwise fun i j ↦ Disjoint (V i) (V j))
    (hxa : x ∉ closure A) (hx : ∀ i, x ∉ closure (V i)) : x ∉ closure (⋃ i, V i) := by
  refine h.no_limit (connected_adjoin ha ?_) hxa ?_
  · intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact ⟨_, hc i, hi, subset_iUnion V i, hv i⟩
  · intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    refine ⟨V i, ho i, hi, hx i, fun z hz ↦ ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hz.2
    by_cases he : i = j
    · exact he.symm ▸ hj
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz.1 _ (ho j) hj
    exact (disjoint_left.mp (hd he) hw' hw).elim

end TopologyByExample.HlcDimension
