/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Escape
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Defs

/-!
# The ideal of sets with compact closure

A single infinite closed discrete subset of an unbounded set tests
every bounded set. In particular, a network modulo bounded sets gives
a strict vD-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {X : Type} [TopologicalSpace X]

open QagtPartQ3

/-- A closed discrete set meets each relatively compact set in a finite set. -/
theorem finite_inter {D A : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (ha : Bounded A) : (D ∩ A).Finite := by
  have hk : IsCompact (D ∩ closure A) := (show IsCompact (closure A) from ha).inter_left hc
  exact (hk.finite (hd.mono inter_subset_left)).subset (inter_subset_inter_right D subset_closure)

variable [Countable X] [T3Space X]

/-- A single set of indices suffices to test the whole ideal. -/
theorem tests {A : Set X} (ha : ¬ Bounded A) (N : ℕ → Set X)
    (hn : ∀ j, Bounded (N j)) (h : A ⊆ ⋃ j, N j) :
    ∃ Z : ℕ → Set ℕ, (∀ i, (Z i).Infinite) ∧
      ∀ Y, Bounded Y → ∃ i, (Z i \ {j | ∃ k ∈ A \ Y, k ∈ N j}).Finite := by
  obtain ⟨D, hD, hi, hc, hd⟩ := discrete_of_unbounded ha
  choose! f hf using fun x (hx : x ∈ D) ↦ mem_iUnion.mp (h (hD hx))
  refine ⟨fun _ ↦ f '' D, fun _ hfin ↦ ?_, fun Y hy ↦ ?_⟩
  · refine hi ((hfin.biUnion fun j _ ↦ finite_inter hc hd (hn j)).subset ?_)
    exact fun x hx ↦ mem_biUnion (mem_image_of_mem f hx) ⟨hx, hf x hx⟩
  refine ⟨0, ((finite_inter hc hd hy).image f).subset ?_⟩
  rintro _ ⟨⟨x, hx, rfl⟩, hn⟩
  exact ⟨x, ⟨hx, Classical.byContradiction fun h' ↦ hn ⟨x, ⟨hD hx, h'⟩, hf x hx⟩⟩, rfl⟩

variable {G : Type} [Group G] [TopologicalSpace G] [Countable G] [T2Space G]
  [IsTopologicalGroup G]

/-- Relatively compact sets form a suitable ideal on a noncompact group. -/
theorem suitable_bounded (hn : ¬ IsCompact (univ : Set G)) :
    Suitable (Bounded (X := G)) where
  proper := by simpa [Bounded] using hn
  small _ h := by simpa [Bounded, h.isClosed.closure_eq] using h.isCompact
  lower _ h _ hs := IsCompact.of_isClosed_subset h isClosed_closure (closure_mono hs)
  union _ h _ k := by rw [Bounded, closure_union]; exact IsCompact.union h k
  closed _ h := by rwa [Bounded, closure_closure]
  right A h b := by
    rw [Bounded, show (· * b) = (Homeomorph.mulRight b : G → G) from rfl,
      ← (Homeomorph.mulRight b).image_closure]
    exact IsCompact.image h (Homeomorph.mulRight b).continuous
  tests _ h := tests h

/-- Closed discrete witnesses chosen inside each unbounded set give a strict network. -/
theorem strict_of_almost (h : AlmostNetwork (Bounded (X := G))) :
    ∃ D, IsStrictVDNetworkAt (1 : G) D := by
  obtain ⟨A, ha, hn⟩ := h
  choose D hd hi hc he using fun i ↦ discrete_of_unbounded (ha i)
  refine ⟨range D, countable_range _, forall_mem_range.mpr fun i ↦ ⟨hi i, hc i, he i⟩,
    fun U ho hx ↦ ?_⟩
  obtain ⟨i, h⟩ := hn U (ho.mem_nhds hx)
  exact ⟨D i, mem_range_self _, (finite_inter (hc i) (he i) h).subset fun _ hm ↦
    ⟨hm.1, hd i hm.1, hm.2⟩⟩

end TopologyByExample.OpenProblems.Resolved.IdealGroups
