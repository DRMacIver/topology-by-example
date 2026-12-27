/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanBasic

/-!
# The topology of a transversal fan

The sets at a given level, together with the isolated singletons,
are a convenient sequence of neighbourhood assignments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set TopologicalSpace Topology Space

variable {K : Type} {M : Data K} {x : ℕ → K}

instance : TopologicalSpace M.Space where
  IsOpen V := ∀ x, tip x ∈ V → ∃ k, M.basic x k ⊆ V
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

theorem isOpen_iff {V : Set M.Space} :
    IsOpen V ↔ ∀ y, tip y ∈ V → ∃ k, M.basic y k ⊆ V := Iff.rfl

theorem basic_of_open {V : Set M.Space} (hv : IsOpen V) (hx : tip x ∈ V) :
    ∃ k, M.basic x k ⊆ V := isOpen_iff.mp hv x hx

variable (M)

theorem isOpen_node (u : M.Node) : IsOpen ({node u} : Set M.Space) := by simp [isOpen_iff]

theorem isOpen_basic (x : ℕ → K) (k : ℕ) : IsOpen (M.basic x k) := by
  intro y hy
  obtain rfl := tip_mem_basic.mp hy
  exact ⟨k, Subset.rfl⟩

/-- The basic neighbourhood at stage k. -/
def cell (k : ℕ) : M.Space → Set M.Space
  | tip y => M.basic y k
  | node u => {node u}

theorem cell_open (k : ℕ) (p : M.Space) : IsOpen (M.cell k p) ∧ p ∈ M.cell k p := by
  cases p with
  | tip y => exact ⟨M.isOpen_basic _ _, rfl⟩
  | node u => exact ⟨M.isOpen_node _, rfl⟩

theorem cell_basis (p : M.Space) :
    (𝓝 p).HasBasis (fun _ : ℕ ↦ True) (fun k ↦ M.cell k p) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
    cases p with
    | tip y =>
      obtain ⟨k, hk⟩ := basic_of_open ho hp
      exact ⟨k, trivial, hk.trans hv⟩
    | node u => exact ⟨0, trivial, singleton_subset_iff.mpr (hv hp)⟩
  rintro ⟨k, _, hk⟩
  exact Filter.mem_of_superset ((M.cell_open k p).1.mem_nhds (M.cell_open k p).2) hk

instance : FirstCountableTopology M.Space :=
  ⟨fun p ↦ (M.cell_basis p).isCountablyGenerated⟩

/-- The family of all basic neighbourhoods at all points and levels. -/
def basis := ⋃ k, range (M.cell k)

theorem isBasis : IsTopologicalBasis M.basis := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro V hv
    obtain ⟨k, p, rfl⟩ := mem_iUnion.mp hv
    exact (M.cell_open k p).1
  intro p V hp hv
  obtain ⟨k, _, hk⟩ := (M.cell_basis p).mem_iff.mp (hv.mem_nhds hp)
  exact ⟨_, mem_iUnion.mpr ⟨k, mem_range_self p⟩, (M.cell_open k p).2, hk⟩

end TopologyByExample.TransversalFans.Data
