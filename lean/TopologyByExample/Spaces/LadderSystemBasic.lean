/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.DiscreteSubset

/-!
# Ladders of isolated points and their limits

Each tip has a neighbourhood basis consisting of the tip and
the tails of its ladder. The condition on two different ladders
expresses almost disjointness of their ranges.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set

/-- A ladder at each tip, with nodes from an arbitrary set. -/
structure Data (I N : Type) where
  /-- The node at the given rung. -/
  s : I → ℕ → N
  /-- A node occurs at most once on a ladder. -/
  inj (i : I) : Function.Injective (s i)
  /-- A tail of one ladder misses the entire other ladder. -/
  apart {i j : I} : i ≠ j → ∃ k, ∀ n ≥ k, s i n ∉ range (s j)

namespace Data

variable {I N : Type}

/-- The tips of the ladders and their isolated nodes. -/
inductive Space (A : Data I N)
  | tip : I → Space A
  | node : N → Space A

open Space

variable (A : Data I N)

/-- A tip and the nodes on a tail of its ladder. -/
def basic (i : I) (k : ℕ) : Set A.Space :=
  {p | match p with
    | tip j => j = i
    | node u => ∃ n ≥ k, A.s i n = u}

variable {A} {i j : I} {u : N} {k l : ℕ}

@[simp] theorem tip_mem_basic : tip j ∈ A.basic i k ↔ j = i := Iff.rfl

@[simp] theorem node_mem_basic : node u ∈ A.basic i k ↔ ∃ n ≥ k, A.s i n = u := Iff.rfl

theorem basic_mono (h : k ≤ l) : A.basic i l ⊆ A.basic i k := by
  rintro (j | u) hp
  · exact tip_mem_basic.mpr (tip_mem_basic.mp hp)
  obtain ⟨n, hn, he⟩ := node_mem_basic.mp hp
  exact node_mem_basic.mpr ⟨n, h.trans hn, he⟩

instance : TopologicalSpace A.Space where
  IsOpen U := ∀ i, tip i ∈ U → ∃ k, A.basic i k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ h g i hi := by
    obtain ⟨k, hk⟩ := h i hi.1
    obtain ⟨l, hl⟩ := g i hi.2
    exact ⟨max k l, subset_inter ((basic_mono (le_max_left _ _)).trans hk)
      ((basic_mono (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion _ h i hi := by
    obtain ⟨V, hv, hp⟩ := hi
    obtain ⟨k, hk⟩ := h V hv i hp
    exact ⟨k, hk.trans (subset_sUnion_of_mem hv)⟩

theorem isOpen_iff {U : Set A.Space} :
    IsOpen U ↔ ∀ i, tip i ∈ U → ∃ k, A.basic i k ⊆ U := Iff.rfl

theorem basic_of_open {U : Set A.Space} (hu : IsOpen U) (hi : tip i ∈ U) :
    ∃ k, A.basic i k ⊆ U := isOpen_iff.mp hu i hi

variable (A)

theorem isOpen_node (u : N) : IsOpen ({node u} : Set A.Space) := by
  simp [isOpen_iff]

theorem isOpen_basic (i : I) (k : ℕ) : IsOpen (A.basic i k) := by
  intro j hj
  obtain rfl := tip_mem_basic.mp hj
  exact ⟨k, Subset.rfl⟩

/-- Basic neighbourhoods at every point. -/
def cell (k : ℕ) : A.Space → Set A.Space
  | tip i => A.basic i k
  | node u => {node u}

theorem cell_open (k : ℕ) (p : A.Space) : IsOpen (A.cell k p) ∧ p ∈ A.cell k p := by
  cases p with
  | tip i => exact ⟨A.isOpen_basic i k, rfl⟩
  | node u => exact ⟨A.isOpen_node u, rfl⟩

theorem cell_basis (p : A.Space) :
    (nhds p).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ A.cell n p) := by
  refine ⟨fun U ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp h
    cases p with
    | tip i =>
      obtain ⟨k, hk⟩ := basic_of_open ho hp
      exact ⟨k, trivial, hk.trans hv⟩
    | node u => exact ⟨0, trivial, singleton_subset_iff.mpr (hv hp)⟩
  rintro ⟨k, _, hk⟩
  exact Filter.mem_of_superset ((A.cell_open k p).1.mem_nhds (A.cell_open k p).2) hk

instance : FirstCountableTopology A.Space :=
  ⟨fun p ↦ (A.cell_basis p).isCountablyGenerated⟩

end Data

end TopologyByExample.LadderSystems
