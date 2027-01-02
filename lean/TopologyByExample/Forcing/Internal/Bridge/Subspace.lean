/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Topology
public import TopologyByExample.Forcing.Internal.Traces
public import Mathlib.Topology.Constructions

/-!
# Decoding subspace topologies

The subspace operation commutes with the existing subtype coding. In
particular one can reuse the interpretation theorem for any property
of spaces on every internal subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Topology Internal

variable {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X)

/-- Taking the preimage along a subtype inclusion is taking a trace. -/
theorem subsetCode_preimage_val (Y U : Set α) :
    (c.restrict Y).subsetCode (Subtype.val ⁻¹' U) = c.subsetCode U ∩ c.subsetCode Y := by
  ext z
  rw [ZFSet.mem_inter, (c.restrict Y).mem_subsetCode]
  constructor
  · rintro ⟨⟨x, hx⟩, hu, rfl⟩
    exact ⟨c.enc_mem.mpr hu, c.enc_mem.mpr hx⟩
  · rintro ⟨hu, hy⟩
    obtain ⟨x, hx, rfl⟩ := c.mem_subsetCode.mp hy
    exact ⟨⟨x, hx⟩, c.enc_mem.mp hu, rfl⟩

/-- Computing a subspace in the full universe agrees with coding the subtype topology. -/
theorem subspaceOpens_eq [TopologicalSpace α] (Y : Set α) :
    subspaceOpens univ c.opens (c.subsetCode Y) = (c.restrict Y).opens := by
  ext z
  rw [mem_subspaceOpens (mem_univ _) (mem_univ _), c.ex_open]
  constructor
  · rintro ⟨U, hu, rfl⟩
    rw [← c.subsetCode_preimage_val]
    exact (c.restrict Y).mem_opens.mpr (hu.preimage continuous_subtypeVal)
  · intro h
    obtain ⟨W, hw, rfl⟩ := (c.restrict Y).pow.mem_subsetCode.mp h
    obtain ⟨U, hu, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp (show IsOpen W from hw)
    exact ⟨U, hu, c.subsetCode_preimage_val Y U⟩

end TopologyByExample.Forcing.UniverseCode
