/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceSupplements
public import TopologyByExample.Spaces.MooreTraceExistence
public import TopologyByExample.Spaces.MooreTraceQuasiLift
public import TopologyByExample.Spaces.MooreTraceCompletelyRegular
public import TopologyByExample.Spaces.MooreTraceBasis
public import TopologyByExample.Spaces.MooreTraceCompact

/-!
# Choosing a single extension with the prescribed transfers

For a nonempty space with a base of size at most the first uncountable
cardinal, one choice of base and integer traces suffices simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace

variable {X : Type} [TopologicalSpace X] [Nonempty X] {B : Set (Set X)}

theorem adapted (hb : IsTopologicalBasis B) (hs : #B ≤ ℵ₁) :
    ∃ M : Data X, #M.base ≤ ℵ₁ ∧
      Represents (fun i : M.base ↦ i.val) M.trace univ ∧
      (CompactSpace X → CompactSpace M.Space) ∧
      (ZeroDimensionalSpace X → ZeroDimensionalSpace M.Space) ∧
      (CompletelyRegularSpace X → CompletelyRegularSpace M.Space) ∧
      (QuasiDevelopable X → QuasiDevelopable M.Space) := by
  obtain ⟨D, hd, hc, hz, hcr, hq⟩ := suitable hb hs aleph0_lt_aleph_one.le
  let M := represented hd hc
  have h := represented_patterns hd hc
  refine ⟨M, hc, h, fun _ ↦ M.compact_of_patterns h, fun h ↦ M.zero_dimensional (hz h),
    fun hr ↦ ?_, fun hqd ↦ ?_⟩
  · have : Nontrivial Cuts := cuts_nontrivial
    refine M.completely_regular (J := Cuts) ?_
    intro x i hx
    obtain ⟨V, hv, hV⟩ := hcr hr x i.val i.property hx
    exact ⟨fun r ↦ ⟨V r, (hv r).1⟩, fun r ↦ (hv r).2, hV⟩
  obtain ⟨E, he, he'⟩ := hq hqd
  exact M.quasi he he'

end TopologyByExample.MooreTraces
