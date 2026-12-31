/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.LayerProfile
public import TopologyByExample.Theorems.BoundaryGerms.Closed
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.UnitInterval

/-!
# Duplicating Cantor points on the lower edge of a square

A refinement of the Cantor set supplies the compact open patches.
The ordinary square is open, the additional points form a closed
copy of the refinement and all fibres have size at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval

/-- The unit square with its ordinary topology. -/
abbrev Base := I × I

/-- The Cantor set on the lower edge of the square. -/
def edge (x : Bits) : Base :=
  (⟨(cantorSetHomeomorphNatToBool.symm x).val,
    cantorSet_subset_unitInterval (cantorSetHomeomorphNatToBool.symm x).property⟩, 0)

theorem continuous_edge : Continuous edge :=
  (continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous).subtype_mk
    _ |>.prodMk continuous_const

theorem edge_injective : Injective edge :=
  fun _ _ h ↦ cantorSetHomeomorphNatToBool.symm.injective
    (Subtype.ext (congrArg (fun z : Base ↦ z.1.val) h))

/-- Duplicate exactly the points of the Cantor set using its finer topology. -/
def square : Attachment chosen.Layer Base where
  place := edge ∘ chosen.forget
  injection := edge_injective.comp chosen.forget_bijective.1
  continuous := continuous_edge.comp chosen.continuous_forget
  cover p :=
    let ⟨U, hx, ho, hc, _⟩ := chosen.small_patch p
    ⟨U, ho, hc, hx⟩

/-- The square with the points of the Cantor set on its lower edge duplicated. -/
abbrev Square := square.Space

instance : Nontrivial Square :=
  square.section_old.injective.nontrivial

theorem locus : range square.place = range edge := by
  change range (edge ∘ chosen.forget) = _
  rw [range_comp, chosen.forget_bijective.2.range_eq, image_univ]

theorem closed_locus : IsClosed (range square.place) :=
  locus.symm ▸ (isCompact_range continuous_edge).isClosed

theorem above {m : Base} (h : 0 < m.2.val) : m ∉ range square.place := by
  rintro ⟨x, rfl⟩
  exact lt_irrefl _ h

end TopologyByExample.BoundaryGerms
