/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.GaussA
public import MLC.HypJC
public import MLC.MilSTop
public import MLC.MrB
public import MLC.QchA

public section

/-! # The top theorem without [McM94, Theorem 8.1] and [Sch04]

What the chain uses of these two sources is one statement: a parameter that is the only one with its itinerary is not joined to another parameter in its rational fiber `RFiber`. This is the field `rfiber` of `LiteratureB`; it is proved in `MLC/FbrK.lean`
(`Fbr.itin_fiber`), paper proof in `notes-review/Fibers-proof.md`. The theorems of the two sources themselves are NOT proved: see Section 10 of the note.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
open MLC.Fib MLC.StarRot
open scoped Real
open MLC.Annul MLC.Primitive MLC.SatFam MLC.Prim MLC.PrimCopy MLC.NoSize
open MLC.Lit

/-- the surface and plane facts, all proved -/
lemma Fbr.base : BaseFacts :=
  have hUn := Uz.planeUnif
  have hRM := MilS.itf.riem
  ⟨hUn, hRM, Mr.smoothMRMT, Cara.caratheodory schoenflies, HypJ.hypJordan hRM schoenflies, schoenflies, Gauss.area hUn, Gauss.gaussBonnet fun S hS => (Gauss.area hUn S hS).le, Near.schottky hUn, Flw.flower, Qch.charts⟩

end MLC
