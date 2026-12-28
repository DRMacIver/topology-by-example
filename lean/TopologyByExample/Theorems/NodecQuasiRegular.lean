/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecPart
public import TopologyByExample.Theorems.QuasiRegular
public import Mathlib.Topology.Sober

/-!
# Irreducible closed sets in quasi-regular nodec spaces

If the interior is empty, irreducibility and discreteness force
a singleton. Otherwise every neighbourhood of every point contains
a dense subset whose closure it also contains.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a quasi-regular nodec space every point of an irreducible closed
set is generic. -/
theorem generic_of_quasiRegular (h : NodecSpace X) (hq : QuasiRegularSpace X)
    {F : Set X} (hc : IsClosed F) (hi : IsPreirreducible F) {x : X} (hx : x ∈ F) :
    IsGenericPoint x F := by
  refine isGenericPoint_def.mpr (Subset.antisymm
    (closure_minimal (singleton_subset_iff.mpr hx) hc) fun y hy ↦ ?_)
  refine mem_closure_iff.mpr fun U hu hyu ↦ ?_
  rcases (interior F).eq_empty_or_nonempty with he | ⟨z, hz⟩
  · have hn := hc.isNowhereDense_iff.mpr he
    have ho := (h _ (hn.mono (sdiff_subset (t := {x})))).isOpen_compl
    obtain ⟨w, hw, hwu, he⟩ := hi U _ hu ho ⟨y, hy, hyu⟩ ⟨x, hx, fun hn ↦ hn.2 rfl⟩
    exact ⟨w, hwu, by_contra fun h ↦ he ⟨hw, h⟩⟩
  obtain ⟨w, -, hw⟩ := hi U _ hu isOpen_interior ⟨y, hy, hyu⟩ ⟨z, interior_subset hz, hz⟩
  obtain ⟨V, hv, ⟨v, hvv⟩, hs⟩ := hq _ (hu.inter isOpen_interior) ⟨w, hw⟩
  have hxf : x ∈ closure V :=
    (subset_closure_inter_of_isPreirreducible_of_isOpen hi hv
      ⟨v, interior_subset (hs (subset_closure hvv)).2, hvv⟩).trans
        (closure_mono inter_subset_right) hx
  exact ⟨x, (hs hxf).1, rfl⟩

/-- Quasi-regular nodec spaces are quasi-sober. -/
theorem quasiSober_of_quasiRegular (h : NodecSpace X) (hq : QuasiRegularSpace X) :
    QuasiSober X := by
  constructor
  intro F hi hc
  obtain ⟨x, hx⟩ := hi.1
  exact ⟨x, h.generic_of_quasiRegular hq hc hi.2 hx⟩

/-- Specialisation is symmetric in quasi-regular nodec spaces. -/
theorem r0_of_quasiRegular (h : NodecSpace X) (hq : QuasiRegularSpace X) :
    R0Space X where
  specializes_symm.symm x y hxy := by
    have he := h.generic_of_quasiRegular hq isClosed_closure
      isPreirreducible_singleton.closure (specializes_iff_mem_closure.mp hxy)
    exact specializes_iff_mem_closure.mpr
      ((isGenericPoint_def.mp he).symm.subset (subset_closure (mem_singleton _)))

end TopologyByExample.NodecSpace
