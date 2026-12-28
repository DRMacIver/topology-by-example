/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Door
import all TopologyByExample.Theorems.LeafBundle020

/-!
# The topology of a countably complete free ultrafilter

The nonempty open sets are closed under countable intersections and
form an ultrafilter. A single point therefore meets any sequence of
nonempty open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.BelowMeasurable

universe u

/-- A hyperconnected, compact-bounded T₁ door P-space above the
measurable cardinal bound exists precisely when a measurable cardinal does. -/
theorem exists_ultrafilter :
    (∃ (X : Type u) (_ : TopologicalSpace X), DoorSpace X ∧ T1Space X ∧
      PreirreducibleSpace X ∧ PSpace X ∧ CompactBoundedSpace X ∧ ¬ BelowMeasurable X) ↔
    ∃ A : Type u, MeasurableSize A := by
  rw [← exists_not_below_iff]
  constructor
  · exact fun ⟨X, _, _, _, _, _, _, h⟩ ↦ ⟨X, h⟩
  rintro ⟨A, ha⟩
  have hex : ∃ v : Ultrafilter A, CountableInterFilter (v : Filter A) ∧ ∀ x, {x} ∉ v := by
    by_contra! h
    exact ha ⟨h⟩
  obtain ⟨v, hv, hf⟩ := hex
  let : TopologicalSpace A := DoorSpace.topology v
  have hm {U : Set A} (ho : IsOpen U) (he : U.Nonempty) : U ∈ v :=
    (show U ∈ v ∨ U = ∅ from ho).resolve_right he.ne_empty
  have hi (U : ℕ → Set A) (ho : ∀ n, IsOpen (U n)) (hn : ∀ n, (U n).Nonempty) :
      (⋂ n, U n) ∈ (v : Filter A) :=
    countable_iInter_mem.mpr fun n ↦ hm (ho n) (hn n)
  refine ⟨A, DoorSpace.topology v, ⟨fun S ↦ ?_⟩, ⟨fun x ↦ ?_⟩, ⟨?_⟩, ⟨?_⟩, ?_, ha⟩
  · exact (v.mem_or_compl_mem S).imp (fun h ↦ .inl h)
      (fun h ↦ isOpen_compl_iff.mp (.inl h))
  · exact isOpen_compl_iff.mp (.inl (Ultrafilter.compl_mem_iff_notMem.mpr (hf x)))
  · intro U W hu hw hU hW
    rw [univ_inter] at hU hW ⊢
    exact Ultrafilter.nonempty_of_mem (inter_mem (hm hu hU) (hm hw hW))
  · intro S hg
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact isOpen_empty
    obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
    exact .inl (hi U ho fun n ↦ ⟨x, mem_iInter.mp hx n⟩)
  intro U ho hn
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (hi U ho hn)
  exact ⟨{x}, isCompact_singleton, fun n ↦ ⟨x, mem_iInter.mp hx n, rfl⟩⟩

end TopologyByExample.BelowMeasurable
