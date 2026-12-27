/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyMonotone.Limit
public import TopologyByExample.Theorems.BellamyMonotone.Quotient

/-!
# An open decomposition with a monotone collapse

Collapsing the bottom section of the square inverse limit to a point is a monotone
surjection. Jones's set function is continuous on the source. At the collapsed point
of the target even its restriction to singletons fails the lower Vietoris test.

The negative answer to Bellamy's question is due to A. Illanes and R. Leonel,
*Continuity of Jones' function is not preserved under monotone mappings* (2017).
The proof here uses the explicit square maps developed in this construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.BellamyMonotone

open Jones

/-- Each continuum in the square inverse limit contains every fiber through one
of its interior points. -/
theorem containsFibers_base : ContainsFibers base :=
  fun _ hc hk _ _ hx he ↦ mem_of_base_eq hc hk hx he

/-- Jones's set function in the example is exactly vertical saturation on closed sets. -/
theorem T_eq {A : Set Space} (ha : IsClosed A) : T A = base ⁻¹' (base '' A) := by
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  exact containsFibers_base.T_eq continuous_base surjective_base connectedFibers_base ha

/-- The source has continuous Jones set function on its full hyperspace. -/
theorem continuous_hyperspace : Continuous (hyperspace (X := Space)) := by
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  exact containsFibers_base.continuous_hyperspace continuous_base surjective_base
    connectedFibers_base isOpenMap_base

/-- The arc formed by the bottom edges of the squares. -/
def arc : Set Space := range sectionMap

/-- The arc is closed. -/
theorem isClosed_arc : IsClosed arc := (isCompact_range continuous_sectionMap).isClosed

/-- The arc is connected. -/
theorem isConnected_arc : IsConnected arc := isConnected_range continuous_sectionMap

/-- Every continuum neighborhood in the source meets the arc. -/
theorem T_arc : T arc = univ := by
  rw [T_eq isClosed_arc]
  exact eq_univ_of_forall fun x ↦ ⟨sectionMap (base x), mem_range_self _, rfl⟩

/-- Collapse the arc to one point. -/
abbrev Target := Collapse arc

/-- The monotone map from the inverse limit onto the quotient by the arc. -/
abbrev collapse : Space → Target := Collapse.mk arc

/-- The source is nondegenerate. -/
theorem nontrivial_space : Nontrivial Space := surjective_base.nontrivial

/-- The target is metrizable. -/
theorem metrizable_target : MetrizableSpace Target := Collapse.metrizable isClosed_arc

/-- The target is nondegenerate. -/
theorem nontrivial_target : Nontrivial Target := by
  obtain ⟨x, _, hx⟩ := exists_off_section 0
  exact ⟨collapse x, collapse (sectionMap 0), fun h ↦
    hx (Collapse.mem_of_mk_eq_mk_of_mem h (mem_range_self _))⟩

/-- The quotient map is a continuous surjection with connected fibers. -/
theorem monotone_collapse : Continuous collapse ∧ Surjective collapse ∧
    ∀ z, IsConnected (collapse ⁻¹' {z}) :=
  ⟨Collapse.continuous_mk, Collapse.surjective_mk, Collapse.isConnected_fiber isConnected_arc⟩

/-- Bellamy's monotone-image preservation fails. The leftmost fiber meets the arc,
while the continuum over the right half of the interval has interior outside the arc. -/
theorem not_continuous_hyperspace : ¬ Continuous (hyperspace (X := Target)) := by
  obtain ⟨x, hx, hx'⟩ := exists_off_section 0
  obtain ⟨y, hy, hy'⟩ := exists_off_section 1
  obtain ⟨c, hc₀, hc₁⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  have hmem : y ∈ interior (base ⁻¹' Ici c) := by
    apply interior_maximal (preimage_mono Ioi_subset_Ici_self) (isOpen_Ioi.preimage continuous_base)
    exact (show c < base y by rw [hy]; exact hc₁)
  apply not_continuous_collapse isClosed_arc isConnected_arc T_arc (connectedFibers_base 0)
    ⟨sectionMap 0, rfl, mem_range_self _⟩ ⟨x, hx, hx'⟩
    (isClosed_Ici.preimage continuous_base).isCompact _ ⟨y, hmem, hy'⟩
  · exact Set.disjoint_left.mpr fun z hz₀ hz₁ ↦
      hc₀.not_ge (show c ≤ (0 : I) from (show base z = 0 from hz₀) ▸
        (show c ≤ base z from hz₁))
  · exact ⟨⟨y, interior_subset hmem⟩,
      isPreconnected_preimage_of_connectedFibers continuous_base.isClosedMap
        connectedFibers_base isPreconnected_Ici (fun _ _ ↦ surjective_base _)⟩

end TopologyByExample.BellamyMonotone
