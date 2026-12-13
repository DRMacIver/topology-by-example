/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces

/-!
# TBE-OP-5686: `ω₁` tail extension of the long circle is not separable

`OmegaOneTailLongCircle` is `RightOrderOmegaOneTail (OnePoint OpenLongRay)`. Both
`RightOrderOmegaOneTail.inl` and `OnePoint.coe` are open embeddings, so separability of
`OmegaOneTailLongCircle` would imply separability of `OpenLongRay`. However, any countable subset
of `OpenLongRay` is bounded above in `LongRay`, leaving a nonempty open ray `Ioi b` disjoint from
it. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5686

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5686: `OmegaOneTailLongCircle` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchOmegaOneTailLongCircleHasSeparable := by
  intro h
  have : SeparableSpace OmegaOneTailLongCircle := h
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense OmegaOneTailLongCircle
  let f : OpenLongRay → OmegaOneTailLongCircle :=
    fun x ↦ RightOrderOmegaOneTail.inl (x : OnePoint OpenLongRay)
  have hfopen : IsOpenEmbedding f :=
    RightOrderOmegaOneTail.isOpenEmbedding_inl.comp OnePoint.isOpenEmbedding_coe
  have hScount : (Subtype.val '' (f ⁻¹' D) : Set LongRay).Countable :=
    (hDcount.preimage hfopen.injective).image Subtype.val
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hScount
  obtain ⟨c, hbc⟩ := exists_gt b
  have hc_pos : (⊥ : LongRay) < c := bot_le.trans_lt hbc
  let U : Set OpenLongRay := { x | b < x.val }
  have hUopen : IsOpen U := isOpen_Ioi.preimage continuous_subtypeVal
  have hUne : U.Nonempty := ⟨⟨c, hc_pos⟩, hbc⟩
  obtain ⟨z, ⟨x, hxU, rfl⟩, hzD⟩ :=
    hDdense.inter_open_nonempty (f '' U) (hfopen.isOpenMap U hUopen) (hUne.image f)
  have hxle : x.val ≤ b := hb ⟨x, hzD, rfl⟩
  exact (not_lt.2 hxle) hxU

end TopologyByExample.OpenProblems.Solutions.TbeOp5686
