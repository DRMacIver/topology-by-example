/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.BorelReplacement
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Fresh

/-!
# The two replacement rules for sections

An inhabited section must meet the constants or the entries of its
parameter. Whenever it has an element outside both sets, it must also
escape any countable set. Both assertions are instances of the same
replacement criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices CaptureIteration
open CaptureEvents (BorelReplacement Replacement)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n : ZFSet.{u}}

/-- Use a constant or one of the entries of the prefix. -/
def reuseRule (n D _ t u : ZFSet.{u}) : Prop :=
  Same n t u ∧ (apply u n ∈ D ∨ ∃ i ∈ n, apply u n = apply t i)

/-- When the last entry is new over the prefix and constants, replace it
with an entry outside the given countable set. -/
def freshRule (n D A t u : ZFSet.{u}) : Prop :=
  apply t n ∉ D → (∀ i ∈ n, apply t n ≠ apply t i) → Same n t u ∧ apply u n ∉ A

/-- The rule for reusing entries is monotone and first order. -/
theorem reuse_rule (hn : n ∈ V) : Replacement V (reuseRule n) where
  definable := by unfold reuseRule; bookdef [def_same, def_app, app_mem]
  mono := fun _ _ _ _ _ _ hd _ h ↦ ⟨h.1, h.2.imp_left fun hx ↦ hd hx⟩

/-- The rule for choosing a fresh entry is monotone and first order. -/
theorem fresh_rule (hn : n ∈ V) : Replacement V (freshRule n) where
  definable := by unfold freshRule; bookdef [def_same, def_app, app_mem]
  mono := by
    intro D D' A A' t u hd ha h hnew hne
    obtain ⟨he, hn⟩ := h (fun hx ↦ hnew (hd hx)) hne
    exact ⟨he, fun hx ↦ hn (ha hx)⟩

/-- The ordinary section property is the rule for reusing entries. -/
theorem sections_iff (hx : X ∈ V) :
    Sections V X ↔ ∀ n ∈ ZFSet.omega.{u}, BorelReplacement V X (more n) (reuseRule n) := by
  constructor
  · intro h n hn B hb
    obtain ⟨D, hd, hdx, hc, hh⟩ := h n hn B hb
    exact ⟨D, (mem_cntSubsetsIn hx).mpr ⟨hd, hdx, hc⟩, fun t ht _ _ ↦ hh t ht⟩
  intro h n hn B hb
  obtain ⟨D, hd, hh⟩ := h n hn B hb
  obtain ⟨hd', hdx, hc⟩ := (mem_cntSubsetsIn hx).mp hd
  exact ⟨D, hd', hdx, hc, fun t ht ↦ hh t ht D hd⟩

/-- Uniform support for small sections is the fresh entry rule. -/
theorem freshSections_iff (hx : X ∈ V) :
    FreshSections V X ↔ ∀ n ∈ ZFSet.omega.{u}, BorelReplacement V X (more n) (freshRule n) := by
  constructor
  · intro h n hn B hb
    obtain ⟨D, hd, hdx, hc, hh⟩ := h n hn B hb
    refine ⟨D, (mem_cntSubsetsIn hx).mpr ⟨hd, hdx, hc⟩, fun t ht A ha ↦ ?_⟩
    by_cases h : apply t n ∉ D ∧ ∀ i ∈ n, apply t n ≠ apply t i
    · obtain ⟨u, hu, hr⟩ := hh t ht h.1 h.2 A ha
      exact ⟨u, hu, fun _ _ ↦ hr⟩
    exact ⟨t, ht, fun hd hn ↦ (h ⟨hd, hn⟩).elim⟩
  intro h n hn B hb
  obtain ⟨D, hd, hh⟩ := h n hn B hb
  obtain ⟨hd, hdx, hc⟩ := (mem_cntSubsetsIn hx).mp hd
  refine ⟨D, hd, hdx, hc, fun t ht hnew hne A ha ↦ ?_⟩
  obtain ⟨u, hu, hr⟩ := hh t ht A ha
  exact ⟨u, hu, hr hnew hne⟩

end TopologyByExample.Forcing.CaptureTraces
