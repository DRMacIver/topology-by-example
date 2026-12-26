/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Fresh
public import TopologyByExample.Forcing.Capture.Frame.Start.Setup

/-!
# Initial data for positive sections

Diamond gives uniform supports for thin sections on the same vertex set
that has the trace chain condition and localization. When an extension
preserves countable subsets of old sets, both the tests and the allowable
countable exclusions stay the same. Thus the supports still work.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces PartitionForcing

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {X : ZFSet.{u}}

/-- Diamond supplies uniform supports simultaneously with the initial data. -/
theorem exists_setup_fresh (h : DiamondIn V) : ∃ X, Setup V X ∧ FreshSections V X := by
  obtain ⟨c⟩ := exists_construction h
  exact ⟨_, ⟨diamondIn_implies_chIn h, c.mem_X, c.reals, c.uncountable, indexed c, traceCCC c,
    sections c, localizes c⟩, freshSections c⟩

/-- No new countable subsets of old sets implies preservation of uniform supports. -/
theorem FixedCounts.freshSections (h : FixedCounts V W) (hx : X ∈ V) (hf : FreshSections V X) :
    FreshSections W X := by
  intro n hn A ha
  rw [h.borel_eq hx (ZFSet.omega_succ hn)] at ha
  obtain ⟨D, hd, hs, hc, he⟩ := hf _ hn _ ha
  refine ⟨_, h.sub hd, hs, h.up hc, ?_⟩
  unfold SupportsLast FreshAt LargeLast
  rw [h.countable_subsets hx]
  exact he

end TopologyByExample.Forcing.CaptureStart
