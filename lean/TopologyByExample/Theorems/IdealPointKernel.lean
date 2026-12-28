/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointCompact
import all TopologyByExample.Theorems.AlmostDiscreteStructure

/-!
# Compact control outside the intersection of neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace AlmostDiscreteSpace

variable {X : Type*} [TopologicalSpace X] {p : X}

private theorem large_complement (hn : ¬CompactSpace X) (p : X) :
    ∃ U ∈ 𝓝 p, Uᶜ.Infinite := by
  by_contra! hm
  refine hn ⟨isCompact_iff_ultrafilter_le_nhds.mpr fun f _ ↦ ?_⟩
  by_cases h : ↑f ≤ 𝓝 p
  · exact ⟨p, trivial, h⟩
  obtain ⟨V, hv, he⟩ := Filter.not_le.mp h
  obtain ⟨x, _, hx⟩ := Ultrafilter.eq_pure_of_finite_mem (hm V hv)
    (Ultrafilter.compl_mem_iff_notMem.mpr he)
  exact ⟨x, trivial, hx ▸ pure_le_nhds x⟩

theorem finite_outside (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X))
    (hg : CompactOpenHomeoGroup X) (hn : ¬CompactSpace X)
    (K : Set X) (hk : IsCompact K) : (K \ (𝓝 p).ker).Finite := by
  by_contra h
  obtain ⟨V, hv, he⟩ := large_complement hn p
  let e := he.natEmbedding
  let u := (show (K \ (𝓝 p).ker).Infinite from h).natEmbedding
  have hu : Injective fun n ↦ (u n : X) := Subtype.val_injective.comp u.injective
  have ht : Injective fun n ↦ (e n : X) := Subtype.val_injective.comp e.injective
  apply CompactOpenShifts.not_compactOpenHomeoGroup_of_isClopen hu ht
    (fun n ↦ isClopen_singleton hi (u n).property.2)
    (fun n ↦ isClopen_singleton hi fun h ↦ (e n).property (Filter.mem_ker.mp h _ hv))
    (tendsto_of_injective hi hk hu fun n ↦ (u n).property.1) _ _ hg
  · intro x hx
    refine ⟨{x}, (hi x hx).mem_nhds rfl, ?_⟩
    rw [← Nat.cofinite_eq_atTop]
    exact ((finite_singleton x).preimage hu.injOn).eventually_cofinite_notMem
  · intro x
    by_cases hx : x = p
    · exact ⟨V, hx ▸ hv, finite_empty.subset fun n h ↦ (e n).property h⟩
    exact ⟨{x}, (hi x hx).mem_nhds rfl, (finite_singleton x).preimage ht.injOn⟩

end AlmostDiscreteSpace

end TopologyByExample
