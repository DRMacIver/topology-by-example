/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointOrthogonal
public import TopologyByExample.Theorems.IdealPointCompact

/-!
# Compact subsets of ideal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

theorem isolated (x : I.Domain) (hx : x ≠ I.star) : IsOpen ({x} : Set I.Domain) := by
  cases x with
  | none => exact (hx rfl).elim
  | some d => exact I.isOpen_point d

theorem compact_orthogonal {K : Set I.Domain} (hk : IsCompact K) :
    I.Orthogonal (I.point ⁻¹' K) := by
  intro A ha
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (I.neighbourhood ha)
  have hf := AlmostDiscreteSpace.finite_away I.isolated hk ho hx
  exact (hf.preimage I.injective.injOn).subset fun d hd ↦
    ⟨hd.1, fun h ↦ hu h (mem_image_of_mem _ hd.2)⟩

theorem compact_at_star {K : Set I.Domain} (hs : I.star ∈ K) :
    IsCompact K ↔ I.Orthogonal (I.point ⁻¹' K) := by
  refine ⟨I.compact_orthogonal, fun h ↦ isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_⟩
  by_cases ht : ↑f ≤ 𝓝 I.star
  · exact ⟨_, hs, ht⟩
  obtain ⟨V, hv, he⟩ := Filter.not_le.mp ht
  obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp hv
  have hfin : (K \ V).Finite := by
    apply ((h _ (I.isOpen_iff.mp ho hm)).image I.point).subset
    rintro (_ | d) hx
    · exact (hx.2 (hu hm)).elim
    exact ⟨d, ⟨hx.1, fun hy ↦ hx.2 (hu hy)⟩, rfl⟩
  obtain ⟨x, hx, hx'⟩ := Ultrafilter.eq_pure_of_finite_mem hfin
    (inter_mem hf (Ultrafilter.compl_mem_iff_notMem.mpr he))
  exact ⟨x, hx.1, hx' ▸ pure_le_nhds x⟩

theorem compact_iff : CompactSpace I.Domain ↔ ∀ A, I.Small A → A.Finite := by
  constructor
  · intro h A ha
    simpa using I.compact_orthogonal isCompact_univ _ ha
  exact fun h ↦ ⟨(I.compact_at_star (mem_univ _)).mpr fun A ha ↦
    (h _ ha).subset inter_subset_right⟩

end System

end TopologyByExample.IdealPoint
