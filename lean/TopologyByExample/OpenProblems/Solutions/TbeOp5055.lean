/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
public import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace

/-!
# TBE-OP-5055: compact, not compact-open topological homeomorphism group, no fixed-point property

We prove
`HomeomorphismGroupsRowMUA3x042NotCompactOpenHomeoGroupAndNotHomeomorphismHB3F264`.
The witness is `P ⊕ P`, where `P := CompactT1NonCompactOpenHomeoSpace.Point`. It is compact and
`T₁`, its homeomorphism group is not compact-open topological (by reflection to the left summand),
and swapping the two summands is a fixed-point-free autohomeomorphism. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5055

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

private abbrev P : Type := TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

private theorem not_hfpp_sum : ¬HomeomorphismFixedPointProperty (P ⊕ P) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm P P)
  cases x with
  | inl a => exact Sum.inr_ne_inl hx
  | inr a => exact Sum.inl_ne_inr hx

/-- TBE-OP-5055 holds, witnessed by `P ⊕ P` for `P := CompactT1NonCompactOpenHomeoSpace.Point`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x042NotCompactOpenHomeoGroupAndNotHomeomorphismHB3F264 :=
  ⟨P ⊕ P, inferInstance, inferInstance,
    not_compactOpenHomeoGroup_sum_left
      TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.inversion_fails,
    not_hfpp_sum, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5055
