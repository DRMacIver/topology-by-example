/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# A totally separated linearly orderable space is zero-dimensional

Let `X` carry the order topology of a linear order and be totally separated. For `a < x` choose
a clopen set `C` containing `x` but not `a`; then `C ∩ Ioi a = C ∩ Ici a` is clopen, contains
`x` and lies in `Ioi a`. Symmetrically for `x < b`. Since the rays `Ioi a` (`a < x`) and
`Iio b` (`x < b`) generate the neighbourhood filter of `x`, and finite intersections of clopen
sets are clopen, the clopen neighbourhoods of `x` form a neighbourhood basis.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- In a totally separated space with the order topology of a linear order, the clopen
neighbourhoods of every point form a basis of its neighbourhood filter. -/
theorem zeroDimensionalSpace_of_orderTopology_of_totallySeparated {X : Type*}
    [TopologicalSpace X] [LinearOrder X] [OrderTopology X] [TotallySeparatedSpace X] :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  have hB : (⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C).HasBasis
      (fun C ↦ IsClopen C ∧ x ∈ C) id :=
    hasBasis_biInf_principal' (fun C hC D hD ↦ ⟨C ∩ D, ⟨hC.1.inter hD.1, hC.2, hD.2⟩,
      inter_subset_left, inter_subset_right⟩) ⟨univ, isClopen_univ, mem_univ x⟩
  have hle : (⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C) ≤ 𝓝 x := by
    rw [nhds_eq_order]
    refine le_inf (le_iInf₂ fun a ha ↦ ?_) (le_iInf₂ fun b hb ↦ ?_)
    · obtain ⟨C, hC, hxC, haC⟩ := exists_isClopen_of_totally_separated (ne_of_gt ha)
      have hEq : C ∩ Ioi a = C ∩ Ici a := by
        ext y
        refine ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩, fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 ?_⟩⟩
        rintro rfl
        exact haC h.1
      have hcl : IsClopen (C ∩ Ioi a) :=
        ⟨hEq ▸ hC.1.inter isClosed_Ici, hC.2.inter isOpen_Ioi⟩
      exact (iInf₂_le (C ∩ Ioi a) ⟨hcl, hxC, ha⟩).trans
        (principal_mono.2 inter_subset_right)
    · obtain ⟨C, hC, hxC, hbC⟩ := exists_isClopen_of_totally_separated (ne_of_lt hb)
      have hEq : C ∩ Iio b = C ∩ Iic b := by
        ext y
        refine ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩, fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 ?_⟩⟩
        rintro rfl
        exact hbC h.1
      have hcl : IsClopen (C ∩ Iio b) :=
        ⟨hEq ▸ hC.1.inter isClosed_Iic, hC.2.inter isOpen_Iio⟩
      exact (iInf₂_le (C ∩ Iio b) ⟨hcl, hxC, hb⟩).trans
        (principal_mono.2 inter_subset_right)
  have hge : 𝓝 x ≤ ⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C :=
    le_iInf₂ fun C hC ↦ le_principal_iff.2 (hC.1.isOpen.mem_nhds hC.2)
  rwa [le_antisymm hge hle]

end TopologyByExample
