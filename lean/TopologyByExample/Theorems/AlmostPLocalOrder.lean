/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlmostPOrdered
public import TopologyByExample.Theorems.LocalOrder
import TopologyByExample.Theorems.LocalVolterra

/-!
# Local orders in an almost P-space

Apply the countability theorem for generalized ordered spaces inside each
ordered neighbourhood and use the countable basis of the embedded space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlmostPSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LocallyOrderableSpace Y]

/-- The interiors of ordered neighbourhoods meet each second countable subspace
in countable sets, so it is countable. -/
theorem countable_of_localOrder (h : AlmostPSpace Y)
    [SecondCountableTopology X] {f : X → Y} (hf : IsEmbedding f) : Countable X := by
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis X
  let C := {U ∈ B | U.Countable}
  have hc : (⋃₀ C).Countable := (hb.mono (show C ⊆ B from fun _ hu ↦ hu.1)).sUnion
    fun _ hu ↦ hu.2
  apply countable_univ_iff.mp
  refine hc.mono fun x _ ↦ ?_
  obtain ⟨U, hu, ho⟩ := LocallyOrderableSpace.out (f x)
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  have : GeneralizedOrderedSpace (interior U) :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion interior_subset)
  have hi : AlmostPSpace (interior U) :=
    h.of_isOpenEmbedding isOpen_interior.isOpenEmbedding_subtypeVal
  have hh : (f ⁻¹' interior U).Countable :=
    countable_coe_iff.mp (hi.countable_of_go (hf.restrictPreimage _))
  obtain ⟨W, hw, hx, hs⟩ := hbase.exists_subset_of_mem_open
    (show x ∈ f ⁻¹' interior U from mem_interior_iff_mem_nhds.mpr hu)
    (isOpen_interior.preimage hf.continuous)
  exact mem_sUnion.mpr ⟨W, ⟨hw, hh.mono hs⟩, hx⟩

/-- A locally orderable almost P-space contains no Cantor set. -/
theorem not_containsCantor_of_localOrder (h : AlmostPSpace Y) :
    ¬ContainsCantorSet Y := by
  rintro ⟨f, hf⟩
  have := h.countable_of_localOrder hf
  exact (show ContainsCantorSet (ℕ → Bool) from ⟨id, .id⟩).not_small
    (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)

end TopologyByExample.AlmostPSpace
