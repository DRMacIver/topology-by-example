/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceTopology
public import Mathlib.Topology.Maps.Basic

/-!
# The closed copy and the countable dense subset

The original space is closed in its extension. The added integers
form a countable dense set of isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem old_injective : Function.Injective (old (M := M)) := fun _ _ h ↦ Space.old.inj h

theorem old_continuous : Continuous (old (M := M)) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨i, k, hi, hs⟩ := patch_of_open ho hx
  exact Filter.mem_of_superset ((M.basis.isOpen i.property).mem_nhds hi)
    fun _ h ↦ hs (old_patch.mpr h)

theorem old_closed : IsClosedMap (old (M := M)) := by
  intro C hc
  rw [← isOpen_compl_iff, isOpen_iff]
  intro x hx
  have hn : x ∈ Cᶜ := fun h ↦ hx (mem_image_of_mem _ h)
  obtain ⟨U, hu, hp, hs⟩ := M.basis.exists_subset_of_mem_open hn hc.isOpen_compl
  refine ⟨⟨U, hu⟩, 0, hp, fun p h ↦ ?_⟩
  rintro ⟨y, hy, rfl⟩
  exact hs (old_patch.mp h) hy

theorem embedding : IsClosedEmbedding (old (M := M)) :=
  .of_continuous_injective_isClosedMap M.old_continuous M.old_injective M.old_closed

theorem integers_dense : Dense (range (added (M := M))) := by
  rintro (x | n)
  · refine mem_closure_iff.mpr fun U ho hx ↦ ?_
    obtain ⟨i, k, hi, hs⟩ := patch_of_open ho hx
    obtain ⟨n, hn, h⟩ := M.valid.infinite i ⟨x, hi⟩ k
    exact ⟨added n, hs (added_patch.mpr ⟨h, hn⟩), mem_range_self _⟩
  exact subset_closure (mem_range_self n)

instance : SeparableSpace M.Space := ⟨_, countable_range added, M.integers_dense⟩

end TopologyByExample.MooreTraces.Data
