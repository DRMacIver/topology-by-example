/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointKernel
import all TopologyByExample.Theorems.AlmostDiscreteStructure

/-!
# When inversion is continuous on an almost discrete space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace AlmostDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [AlmostDiscreteSpace X]

/-- Characterisation of the compact-open group property using the
points in every neighbourhood of the exceptional point. -/
theorem compact_open_iff {p : X} (hp : ¬IsOpen ({p} : Set X)) :
    CompactOpenHomeoGroup X ↔ CompactSpace X ∨
      ∀ K : Set X, IsCompact K → (K \ (𝓝 p).ker).Finite := by
  obtain ⟨q, _, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  have he : p = q := by_contra fun h ↦ hp (hi p h)
  subst q
  refine ⟨fun h ↦ or_iff_not_imp_left.mpr (finite_outside hi h), ?_⟩
  rintro (h | h)
  · exact compactOpenHomeoGroup_of_compact
  refine compactOpenHomeoGroup_of_finite fun g K U hk ho hg ↦ ?_
  by_cases hpk : p ∈ K
  · refine ⟨_, h K hk, fun f hf x hx ↦ ?_⟩
    by_cases hxx : x ∈ (𝓝 p).ker
    · have hpu : g p ∈ U := hg hpk
      have hfp : f p ∈ U := by rwa [apply_eq hp hi f, ← apply_eq hp hi g]
      exact Filter.mem_ker.mp hxx _ ((ho.preimage f.continuous).mem_nhds hfp)
    exact (hf x ⟨hx, hxx⟩).symm ▸ hg hx
  exact ⟨K, finite_of_isCompact hi hk hpk, fun f hf x hx ↦ (hf x hx).symm ▸ hg hx⟩

/-- In a T₁ almost discrete space, compact-open inversion and
multiplication are continuous exactly in the two extreme cases. -/
theorem t1_criterion [T1Space X] :
    CompactOpenHomeoGroup X ↔ CompactSpace X ∨ AnticompactSpace X := by
  obtain ⟨p, hp, _⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  rw [compact_open_iff hp]
  apply or_congr Iff.rfl
  refine ⟨fun h ↦ ⟨fun K hk ↦ ?_⟩, fun h K hk ↦ (h.finite_of_isCompact K hk).subset
    sdiff_subset⟩
  apply ((h K hk).insert p).subset
  intro x hx
  by_cases he : x = p
  · exact Or.inl he
  exact Or.inr ⟨hx, fun h ↦ Filter.mem_ker.mp h _ (isOpen_compl_singleton.mem_nhds
    (show p ∈ ({x} : Set X)ᶜ from Ne.symm he)) rfl⟩

theorem anticompact_of_compactOpen [T1Space X] [CompactOpenHomeoGroup X]
    (h : ¬CompactSpace X) : AnticompactSpace X :=
  (t1_criterion.mp inferInstance).resolve_left h

end AlmostDiscreteSpace

end TopologyByExample
