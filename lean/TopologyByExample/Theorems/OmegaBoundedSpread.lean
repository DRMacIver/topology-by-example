/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalContractionCompact
public import TopologyByExample.Theorems.CountableSpread

/-!
# Compactness from ω-boundedness and countable spread

A free sequence produced by a cover without a finite subcover would
have uncountable discrete range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

variable {X : Type*} [TopologicalSpace X]

/-- A free sequence in a space of countable spread has countable
index order. The cuts before and after each point isolate it. -/
theorem countable_of_free [CountableSpread X] {ι : Type*} [LinearOrder ι]
    [SuccOrder ι] [NoMaxOrder ι] (x : ι → X)
    (hf : ∀ i, Disjoint (closure (x '' Iio i)) (closure (x '' Ici i))) :
    Countable ι := by
  let U (i : ι) := (closure (x '' Iio i))ᶜ ∩ (closure (x '' Ici (Order.succ i)))ᶜ
  refine CountableSpread.countable_index x U
    (fun i ↦ isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl) ?_
  intro i j
  constructor
  · intro h
    exact le_antisymm (le_of_not_gt fun hl ↦ h.1 (subset_closure ⟨j, hl, rfl⟩))
      (le_of_not_gt fun hl ↦ h.2 (subset_closure ⟨j, Order.succ_le_of_lt hl, rfl⟩))
  rintro rfl
  exact ⟨fun h ↦ disjoint_left.mp (hf i) h (subset_closure ⟨i, le_rfl, rfl⟩),
    fun h ↦ disjoint_left.mp (hf (Order.succ i)) (subset_closure ⟨i, Order.lt_succ i, rfl⟩) h⟩

/-- In an ω-bounded space, countable spread rules out every obstruction
to compactness. -/
theorem compact_of_spread (hw : ∀ s : Set X, s.Countable → IsCompact (closure s))
    [CountableSpread X] : CompactSpace X :=
  compact_of_no_free hw fun x hx ↦ not_countable (countable_of_free x hx)

end TopologyByExample.OrdinalContraction
