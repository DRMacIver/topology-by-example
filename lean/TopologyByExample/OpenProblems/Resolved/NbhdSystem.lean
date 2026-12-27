/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.Regular

/-!
# Topologies given by countable neighbourhood systems

A small interface for spaces that are described by a decreasing sequence of basic open sets at
each point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved

/-- Decreasing sequences of sets `g n z` containing `z`, each a neighbourhood of its points. -/
structure NbhdSystem (T : Type) where
  /-- The basic sets. -/
  g : ℕ → T → Set T
  /-- Each point lies in its basic sets. -/
  self : ∀ n z, z ∈ g n z
  /-- The basic sets decrease. -/
  anti : ∀ z, Antitone fun n ↦ g n z
  /-- The basic sets are neighbourhoods of their points. -/
  nbhd : ∀ n z, ∀ w ∈ g n z, ∃ k, g k w ⊆ g n z

namespace NbhdSystem

variable {T : Type} (S : NbhdSystem T)

/-- The topology in which the sets `g n z` form a base at `z`. -/
@[implicit_reducible]
def topology : TopologicalSpace T where
  IsOpen U := ∀ z ∈ U, ∃ n, S.g n z ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV z hz := by
    obtain ⟨m, hm⟩ := hU z hz.1
    obtain ⟨n, hn⟩ := hV z hz.2
    exact ⟨max m n, subset_inter ((S.anti z (le_max_left m n)).trans hm)
      ((S.anti z (le_max_right m n)).trans hn)⟩
  isOpen_sUnion F hF z := by
    rintro ⟨U, hU, hz⟩
    obtain ⟨n, hn⟩ := hF U hU z hz
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

variable [t : TopologicalSpace T]

/-- The space carries the topology of the system. -/
class Compatible : Prop where
  /-- The two topologies agree. -/
  eq : t = S.topology

variable [h : S.Compatible]

include h

theorem isOpen_iff {U : Set T} : IsOpen U ↔ ∀ z ∈ U, ∃ n, S.g n z ⊆ U := by
  cases h.eq
  exact Iff.rfl

theorem isOpen (n : ℕ) (z : T) : IsOpen (S.g n z) := S.isOpen_iff.mpr (S.nbhd n z)

theorem mem_nhds (n : ℕ) (z : T) : S.g n z ∈ 𝓝 z := (S.isOpen n z).mem_nhds (S.self n z)

theorem hasBasis (z : T) : (𝓝 z).HasBasis (fun _ : ℕ ↦ True) fun n ↦ S.g n z := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (S.mem_nhds n z) hn⟩⟩
  obtain ⟨V, hV, ho, hz⟩ := mem_nhds_iff.mp hU
  obtain ⟨n, hn⟩ := S.isOpen_iff.mp ho z hz
  exact ⟨n, trivial, hn.trans hV⟩

theorem t1Space (hs : ∀ z w, z ≠ w → ∃ n, w ∉ S.g n z) : T1Space T := by
  refine ⟨fun w ↦ isOpen_compl_iff.mp (S.isOpen_iff.mpr fun z hz ↦ ?_)⟩
  obtain ⟨n, hn⟩ := hs z w hz
  exact ⟨n, fun y hy hyw ↦ hn (hyw ▸ hy)⟩

theorem isClosed {n : ℕ} {z : T} (hd : ∀ w ∉ S.g n z, ∃ k, Disjoint (S.g k w) (S.g n z)) :
    IsClosed (S.g n z) := by
  refine isOpen_compl_iff.mp (S.isOpen_iff.mpr fun w hw ↦ ?_)
  obtain ⟨k, hk⟩ := hd w hw
  exact ⟨k, hk.subset_compl_right⟩

theorem regularSpace (hd : ∀ n z, ∀ w ∉ S.g n z, ∃ k, Disjoint (S.g k w) (S.g n z)) :
    RegularSpace T := by
  refine .of_exists_mem_nhds_isClosed_subset fun z U hU ↦ ?_
  obtain ⟨n, -, hn⟩ := (S.hasBasis z).mem_iff.mp hU
  exact ⟨S.g n z, S.mem_nhds n z, S.isClosed (hd n z), hn⟩

theorem isTopologicalBasis : IsTopologicalBasis {U | ∃ n z, U = S.g n z} := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z U hz hU ↦ ?_
  · rintro _ ⟨n, z, rfl⟩
    exact S.isOpen n z
  · obtain ⟨n, hn⟩ := S.isOpen_iff.mp hU z hz
    exact ⟨_, ⟨n, z, rfl⟩, S.self n z, hn⟩

end NbhdSystem

end TopologyByExample.OpenProblems.Resolved
