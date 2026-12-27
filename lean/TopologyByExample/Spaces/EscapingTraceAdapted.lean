/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceQuasi
public import TopologyByExample.Spaces.EscapingTraceCompletelyRegular
public import TopologyByExample.Spaces.EscapingTraceBasis
public import TopologyByExample.Spaces.MooreTraceSupplements

/-!
# Choosing a base for three simultaneous transfers

Apply the suitable-base lemma before assigning traces and supports.
No increase in an infinite bound on the base is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Cardinal TopologicalSpace

variable {X : Type} [TopologicalSpace X] {B : Set (Set X)} {κ : Cardinal}

/-- Separation and local base properties transferred by this choice of data. -/
structure Data.Adapted (M : Data X) : Prop where
  /-- A clopen base on the original space gives a clopen base on the extension. -/
  zero : ZeroDimensionalSpace X → ZeroDimensionalSpace M.Space
  /-- Continuous separation of points from closed sets lifts. -/
  regular : CompletelyRegularSpace X → CompletelyRegularSpace M.Space
  /-- A quasi-development of the original space lifts. -/
  quasi : MooreTraces.QuasiDevelopable X → MooreTraces.QuasiDevelopable M.Space

theorem adapted (hb : IsTopologicalBasis B) (hs : #B ≤ κ) (hk : ℵ₀ ≤ κ)
    (h : ∀ D : Set (Set X), IsTopologicalBasis D → #D ≤ κ → ∃ M : Data X, M.core.base = D) :
    ∃ M : Data X, #M.core.base ≤ κ ∧ M.Adapted := by
  obtain ⟨D, hd, hc, hz, hcr, hq⟩ := MooreTraces.suitable hb hs hk
  obtain ⟨M, rfl⟩ := h D hd hc
  refine ⟨M, hc, fun hx ↦ M.zero_dimensional (hz hx), fun hx ↦ ?_, fun hx ↦ ?_⟩
  · have : Nontrivial MooreTraces.Cuts := MooreTraces.cuts_nontrivial
    refine M.completely_regular (J := MooreTraces.Cuts) ?_
    intro x i hi
    obtain ⟨V, hv, hV⟩ := hcr hx x i.val i.property hi
    exact ⟨fun r ↦ ⟨V r, (hv r).1⟩, fun r ↦ (hv r).2, hV⟩
  obtain ⟨E, he, he'⟩ := hq hx
  exact M.quasi he he'

end TopologyByExample.EscapingTraces
