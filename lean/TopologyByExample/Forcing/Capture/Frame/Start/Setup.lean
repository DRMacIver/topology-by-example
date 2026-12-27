/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Bounds
public import TopologyByExample.Forcing.Capture.Frame.Start.Positive
public import TopologyByExample.Forcing.Capture.Frame.Traces.Ground

/-!
# The initial trace properties

Diamond gives a set of vertices with the required chain condition,
section witnesses and localization. These properties persist together
in any larger model with the same countable subsets of old sets and
with the same chain condition for the ground ccc orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {X : ZFSet.{u}}

/-- Initial data for the trace construction. -/
structure Setup (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop where
  /-- The continuum hypothesis. -/
  ch : CHIn V
  /-- The vertices form a set in the model. -/
  mem : X ∈ V
  /-- Each vertex is a real. -/
  reals : X ⊆ omegaFunsIn V
  /-- Uncountability of the vertex set. -/
  uncountable : ¬ IsCountableIn V X
  /-- A bijection with the first uncountable ordinal. -/
  indexed : HasBijectionIn V (aleph1In V) X
  /-- The chain condition on every finite power. -/
  ccc : TraceCCC V X
  /-- Countable sets of witnesses to sections. -/
  sections : CaptureTraces.Sections V X
  /-- Localization for every allowed alphabet in the model. -/
  localizes : Localizes V V X

/-- A choice of initial data from diamond. -/
theorem exists_setup (h : DiamondIn V) : ∃ X, Setup V X := by
  obtain ⟨X, hx, hr, hu, hi, hc, hs, hl⟩ := exists_vertices h
  exact ⟨_, diamondIn_implies_chIn h, hx, hr, hu, hi, hc, hs, hl⟩

/-- Preservation of all the initial data under the two preservation hypotheses. -/
theorem Setup.lift (s : Setup V X) (h : FixedCounts V W)
    (hp : ∀ P : ForcingPoset V, HasCCC V P → ThinIn W P) : Setup W X := by
  refine ⟨h.ch s.ch, h.sub s.mem, fun x hx ↦ ?_, fun hc ↦ s.uncountable (h.down s.mem hc), ?_,
    h.traceCCC s.mem s.ccc hp, h.sections s.mem s.sections, h.localizes_self s.mem s.localizes⟩
  · obtain ⟨hx, hf⟩ := mem_omegaFunsIn.mp (s.reals hx)
    exact mem_omegaFunsIn.mpr ⟨h.sub hx, hf⟩
  rw [h.aleph1]
  obtain ⟨f, hf, hi⟩ := s.indexed
  exact ⟨_, h.sub hf, hi⟩

end TopologyByExample.Forcing.CaptureStart
