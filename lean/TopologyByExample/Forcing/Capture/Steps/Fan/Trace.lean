/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.LinkedProjection
public import TopologyByExample.Forcing.Capture.Frame.Rank.Successor

/-!
# Borel projection to the stems of an ultrafilter fan

At each stem the pure answers to disjoint tests are disjoint. The
countably many linked parts of the forcing thus preserve the trace
chain condition and Borel replacement rules.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.System

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CaptureRank CaptureTransport

variable {M : CTM.{u}} {F : System M.carrier} {G : Set ZFSet.{u}} {X : ZFSet.{u}}

/-- The stems form a countable cover by linked sets with Borel projections. -/
theorem linkedProjection (hx : X ∈ M.carrier) (hc : TraceCCC M.carrier X)
    (hl : ∀ m ∈ ZFSet.omega, Limits F X m) :
    LinkedProjection F.poset X (finSeqs ZFSet.omega) F.Stem := by
  refine ⟨finSeqs_mem_of_mem omega_mem, isCountableIn_finSeqs_omega, F.definable_stem,
    ?_, fun _ _ _ _ hp hq hs hs' ↦ hs.compat hp hs' hq, ?_⟩
  · intro p hp
    obtain ⟨hL, s, hs⟩ := F.mem_trees.mp hp
    exact ⟨s, hL.2.1 hs.1, hs⟩
  intro m hm E he s hs
  exact (successor hx hm hc (hl _ hm) he hs).of_iff fun _ _ ↦ value_iff

/-- A fan with Borel ultrafilter limits at all finite arities preserves the
chain condition for vertex traces. -/
theorem traceCCC (hx : X ∈ M.carrier) (hc : TraceCCC M.carrier X)
    (hl : ∀ m ∈ ZFSet.omega, Limits F X m) (hG : IsGeneric F.poset G) :
    TraceCCC (M.extend _ hG).carrier X :=
  (linkedProjection hx hc hl).traceCCC hx hc hG

end TopologyByExample.Forcing.CaptureFan.System
