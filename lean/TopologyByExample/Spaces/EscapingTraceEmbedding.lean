/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceTopology
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Order.Interval.Finset.Nat

/-!
# The closed embedded copy and density of the integers

Tails miss the entire embedded space. Every tail and every patch
through an old point contains arbitrarily late integers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem old_injective : Function.Injective (old (M := M)) := fun _ _ h ↦ Space.old.inj h

theorem old_continuous : Continuous (old (M := M)) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨i, k, hi, hs⟩ := patch_of_open ho hx
  exact Filter.mem_of_superset ((M.core.basis.isOpen i.property).mem_nhds hi)
    fun _ h ↦ hs (old_patch.mpr h)

theorem old_closed : IsClosedMap (old (M := M)) := by
  intro C hc
  rw [← isOpen_compl_iff, isOpen_iff]
  constructor
  · intro x hx
    have hn : x ∈ Cᶜ := fun h ↦ hx (mem_image_of_mem _ h)
    obtain ⟨U, hu, hp, hs⟩ := M.core.basis.exists_subset_of_mem_open hn hc.isOpen_compl
    refine ⟨⟨U, hu⟩, 0, hp, fun p h ↦ ?_⟩
    rintro ⟨y, hy, rfl⟩
    exact hs (old_patch.mp h) hy
  refine fun _ _ ↦ ⟨0, fun p h ↦ ?_⟩
  rintro ⟨y, _, rfl⟩
  exact old_tail h

theorem embedding : IsClosedEmbedding (old (M := M)) :=
  .of_continuous_injective_isClosedMap M.old_continuous M.old_injective M.old_closed

theorem integers_dense : Dense (range (added (M := M))) := by
  rintro (x | n | a)
  · refine mem_closure_iff.mpr fun U ho hx ↦ ?_
    obtain ⟨i, k, hi, hs⟩ := patch_of_open ho hx
    obtain ⟨n, hn, h⟩ := M.core.valid.infinite i ⟨x, hi⟩ k
    exact ⟨added n, hs (added_patch.mpr ⟨h, hn⟩), mem_range_self _⟩
  · exact subset_closure (mem_range_self n)
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨k, hk⟩ := tail_of_open ho hx
  obtain ⟨n, hn, h⟩ := a.property.1.exists_gt k
  exact ⟨added n, hk (added_tail.mpr ⟨hn, h.le⟩), mem_range_self _⟩

instance : SeparableSpace M.Space := ⟨_, countable_range added, M.integers_dense⟩

end TopologyByExample.EscapingTraces.Data
