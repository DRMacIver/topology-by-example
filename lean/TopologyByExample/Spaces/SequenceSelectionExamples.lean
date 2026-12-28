/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.SparseTwin046
import Mathlib.Tactic.TypeStar

/-!
# Selection properties of the cocountable topology and principal ultrafilters

Countably many nonempty open sets of an uncountable cocountable
space have a common point. At the opposite extreme, singleton tests
at principal ultrafilters force convergence along those points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CocountableTopology

variable {A : Type*} [Uncountable A]

/-- Countably many nonempty cocountable opens have a common point. -/
theorem exists_common {U : ℕ → Set (CocountableTopology A)} (ho : ∀ n, IsOpen (U n))
    (hn : ∀ n, (U n).Nonempty) : ∃ x, ∀ n, x ∈ U n := by
  have := uncountable (X := A)
  by_contra! he
  apply not_countable_univ (α := CocountableTopology A)
  refine (countable_iUnion fun n ↦ isOpen_iff.mp (ho n) (hn n)).mono ?_
  intro x _
  obtain ⟨n, hx⟩ := he x
  exact mem_iUnion.mpr ⟨n, hx⟩

/-- The common point gives a constant choice. -/
theorem selectivelySequentially :
    SelectivelySequentiallyPseudocompactSpace (CocountableTopology A) := by
  intro U ho hn
  obtain ⟨x, hx⟩ := exists_common ho hn
  exact ⟨fun _ ↦ x, hx, x, id, strictMono_id, tendsto_const_nhds⟩

/-- The compact singleton meets all the open sets. -/
theorem compactBounded : CompactBoundedSpace (CocountableTopology A) := by
  intro U ho hn
  obtain ⟨x, hx⟩ := exists_common ho hn
  exact ⟨{x}, isCompact_singleton, fun n ↦ ⟨x, hx n, rfl⟩⟩

end CocountableTopology

/-- Principal ultrafilters are dense and isolated for any index set. -/
theorem ultrafilter_denseIsolated {ι : Type*} : DenseIsolatedPoints (Ultrafilter ι) := by
  have hd : Dense (range (pure : ι → Ultrafilter ι)) := denseRange_pure
  refine hd.mono ?_
  rintro _ ⟨n, rfl⟩
  change IsOpen ({pure n} : Set (Ultrafilter ι))
  have he : ({pure n} : Set (Ultrafilter ι)) = {u : Ultrafilter ι | {n} ∈ u} := by
    ext u
    constructor
    · rintro rfl
      simp
    · intro hu
      obtain ⟨m, hm, h⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hu
      rw [mem_singleton_iff.mp hm] at h
      exact h
  rw [he]
  exact ultrafilter_isOpen_basic _

/-- The principal ultrafilters on the natural numbers form a dense set of isolated points. -/
theorem StoneCechNaturals.denseIsolated : DenseIsolatedPoints (Ultrafilter ℕ) :=
  ultrafilter_denseIsolated

end TopologyByExample
