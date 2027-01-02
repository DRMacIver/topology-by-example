/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Sections
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Reading the row spectrum in the sequence of graph quotients

The extra points in a slice lie in the fully collapsed fibre, so
the nodes alone suffice for the selection problem. This identifies
the success sets literally, with no change of labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.SequenceGraph

open RowSpectrum

variable {Y : Type*} {s : ℕ → Set Y}

/-- Obtain a labelling from a partition. -/
theorem partition (hd : Pairwise (Disjoint on s)) (he : (⋃ i, s i) = univ) :
    ∃ r : Y → ℕ, ∀ i, r ⁻¹' {i} = s i := by
  choose r hr using fun a ↦ mem_iUnion.mp (he.symm.subset (mem_univ a))
  refine ⟨r, fun i ↦ Set.ext fun a ↦ ?_⟩
  constructor
  · intro h
    rw [← show r a = i from h]
    exact hr a
  exact fun ha ↦ show r a = i from by_contra fun he ↦ disjoint_left.mp (hd he) (hr a) ha

variable [TopologicalSpace Y] [T2Space Y] {y : Y} {r : Y → ℕ}

theorem base (ho : ∀ b ≠ y, IsOpen ({b} : Set Y)) (he : ∀ i, r ⁻¹' {i} = s i)
    (hb : BaseOne y s) :
    @BaseOne (Source y r) (Along.induced (apex y r) (tip y r) univ) (apex y r) (slice y r) := by
  apply @base_section (Source y r) Y (Along.induced (apex y r) (tip y r) univ) _
    (apex y r) y (node y r) (node_injective _ _) (convergence r ho)
  simpa only [node_slice, he] using hb

/-- Realize the whole profile of arbitrary unions of rows by
collapsing precisely the corresponding terms of a single sequence. -/
theorem read (ho : ∀ b ≠ y, IsOpen ({b} : Set Y)) (he : ∀ i, r ⁻¹' {i} = s i)
    (hs : ∀ i, Converges y (s i)) (hb : BaseOne y s) :
    Along.success (apex y r) (tip y r) = RowSpectrum.success y s := by
  have h := blocks (y := y) (r := r) fun i ↦ (he i).symm ▸ hs i
  refine funext fun k ↦ Set.ext fun L ↦ (h.success_iff (base ho he hb)).trans ?_
  let u := Along.induced (apex y r) (tip y r) univ
  have ht := @selectsOn_section (Source y r) Y u _ (apex y r) y k (node y r)
    (node_injective _ _) (convergence r ho) (block (slice y r) L)
  simpa only [success, mem_ofPred_eq, block, preimage_iUnion, node_slice, he] using ht

/-- The original point passes the first property, even if collapsing
the entire sequence will lose the fourth. -/
theorem top (ho : ∀ b ≠ y, IsOpen ({b} : Set Y)) (he : ∀ i, r ⁻¹' {i} = s i)
    (hs : ∀ i, Converges y (s i)) (hb : BaseOne y s) : Selects .one (apex y r) := by
  apply (Along.empty (tends _ _)).mp
  rw [read ho he hs hb]
  intro t ht hd _
  exact ((ht 0).2.1 (finite_empty.subset fun a ha ↦ by
    obtain ⟨i, hi, _⟩ := mem_iUnion₂.mp (hd 0 ha)
    exact hi)).elim

end TopologyByExample.Alpha.SequenceGraph
