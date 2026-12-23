/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Basic

/-!
# Lindelöf cones and separability

A space of Lindelöf cones is not separable: each of the `ℵ₁` clopen sets of the family contains a
member of a dense set, and each point is in countably many of them. As the space is hereditarily
Lindelöf, it is a perfectly normal compact Hausdorff space which is not separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.ConeSpaces

/-- A space of Lindelöf cones is not separable. -/
theorem IsConeSpace.not_separableSpace {Y : Type} [TopologicalSpace Y] {C : OmegaOne → Set Y}
    {B : ℕ → Set Y} (h : IsConeSpace Y C B) : ¬SeparableSpace Y := by
  rintro ⟨D, hD, hd⟩
  have hU : (univ : Set OmegaOne) ⊆ ⋃ y ∈ D, {a | y ∈ C a} := fun a _ ↦ by
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty _ (h.clopen a).isOpen (h.nonempty a)
    exact mem_biUnion hyD hy
  have hc := (hD.biUnion fun y _ ↦ h.countable y).mono hU
  exact aleph0_lt_aleph_one.not_ge (mk_omegaOne ▸ mk_univ.symm.trans_le hc.le_aleph0)

/-- If there are Lindelöf cones, then some perfectly normal compact Hausdorff space is not
separable. -/
theorem LindelofCones.exists_not_separableSpace (h : LindelofCones) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧ PerfectlyNormalSpace Y ∧
      ¬SeparableSpace Y := by
  obtain ⟨Y, _, C, B, h⟩ := h
  have := h.compact
  have := h.haus
  have := h.lindelof
  exact ⟨Y, _, h.compact, h.haus,
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace, h.not_separableSpace⟩

end TopologyByExample.ConeSpaces
