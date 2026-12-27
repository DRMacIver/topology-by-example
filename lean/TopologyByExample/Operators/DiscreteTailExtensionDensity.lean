/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.IsolatedComplement
import Mathlib.Tactic.TypeStar

/-!
# Density and π-bases in a discrete tail extension

Each row of isolated singletons is locally finite. The rows together form
a π-base, and the individual column at a root gives a local π-base there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DiscreteTailExtension

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- There is a root for every old point and every point projects to an old point. -/
theorem empty_iff : IsEmpty (DiscreteTailExtension X) ↔ IsEmpty X :=
  ⟨fun h ↦ ⟨fun x ↦ h.false (root x)⟩, fun h ↦ ⟨fun z ↦ h.false (proj z)⟩⟩

/-- The isolated points are dense. -/
theorem denseIsolated : DenseIsolatedPoints (DiscreteTailExtension X) :=
  dense_leaves.mono fun z hz ↦ open_off_root z hz

/-- Nodec holds precisely over a discrete space. -/
theorem nodec_iff : NodecSpace (DiscreteTailExtension X) ↔ DiscreteTopology X :=
  NodecSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_root

/-- Submaximality holds precisely over a discrete space. -/
theorem submaximal_iff : SubmaximalSpace (DiscreteTailExtension X) ↔ DiscreteTopology X :=
  SubmaximalSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_root

/-- The half separation axiom holds precisely over a T₁ space. -/
theorem tHalf_iff : THalfSpace (DiscreteTailExtension X) ↔ T1Space X :=
  THalfSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_root

/-- The almost P property fails whenever the roots are nonempty. -/
theorem almostP_iff : AlmostPSpace (DiscreteTailExtension X) ↔ IsEmpty X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun h _ _ hn ↦ ?_⟩
  · have he := h _ isGδ_roots ⟨root x, mem_range_self _⟩
    rw [interior_eq_empty_iff_dense_compl.mpr dense_leaves] at he
    exact not_nonempty_empty he
  exact ((empty_iff.mpr h).false hn.some).elim

/-- Each point has a convergent sequence of isolated points, possibly constant. -/
theorem countablePiCharacter : CountablePiCharacter (DiscreteTailExtension X) := by
  have h (z : DiscreteTailExtension X) : ∃ p : ℕ → DiscreteTailExtension X,
      (∀ n, IsOpen ({p n} : Set (DiscreteTailExtension X))) ∧ Tendsto p atTop (𝓝 z) := by
    induction z using induction with
    | root x => exact ⟨_, open_leaf x, tendsto_leaf x⟩
    | leaf x n => exact ⟨fun _ ↦ leaf x n, fun _ ↦ open_leaf _ _, tendsto_const_nhds⟩
  constructor
  intro z
  obtain ⟨p, ho, ht⟩ := h z
  refine ⟨range (fun n ↦ {p n}), ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨ho n, singleton_nonempty _⟩
  intro U hu hz
  obtain ⟨n, hn⟩ := (ht.eventually (hu.mem_nhds hz)).exists
  exact ⟨_, mem_range_self n, singleton_subset_iff.mpr hn⟩

/-- The singletons in each individual row form a locally finite family. -/
theorem locallyFinite_row (n : ℕ) :
    LocallyFinite (fun x : X ↦ ({leaf x n} : Set (DiscreteTailExtension X))) := by
  intro z
  by_cases h : z ∈ range fun x ↦ leaf x n
  · obtain ⟨x, rfl⟩ := h
    refine ⟨_, (open_leaf x n).mem_nhds rfl, (finite_singleton x).subset ?_⟩
    rintro y ⟨w, hwy, hwx⟩
    exact (leaf_inj ((show w = leaf y n from hwy).symm.trans hwx)).1
  refine ⟨_, (closed_row_subset (X := X) n Subset.rfl).isOpen_compl.mem_nhds h,
    finite_empty.subset ?_⟩
  rintro y ⟨w, hw, hn⟩
  exact (hn ⟨y, Eq.symm hw⟩).elim

/-- Every discrete tail extension admits a σ-locally finite π-base. -/
theorem sigmaLocallyFinitePiBase : SigmaLocallyFinitePiBase (DiscreteTailExtension X) := by
  refine SigmaLocallyFinitePiBase.of_indexed (fun n x ↦ open_leaf x n) locallyFinite_row ?_
  intro U hu hn
  obtain ⟨x, n, hx⟩ := exists_leaf hu hn
  exact ⟨n, x, singleton_nonempty _, singleton_subset_iff.mpr hx⟩

end TopologyByExample.DiscreteTailExtension
