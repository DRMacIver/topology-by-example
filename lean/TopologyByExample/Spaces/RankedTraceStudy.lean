/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceAscending
public import TopologyByExample.Spaces.RankedTraceBaire
public import TopologyByExample.Spaces.RankedTraceBinary
public import TopologyByExample.Spaces.RankedTraceCapped
public import TopologyByExample.Spaces.RankedTraceDescending
public import TopologyByExample.Spaces.RankedTraceDimension
public import TopologyByExample.Spaces.RankedTraceGradedBasic
public import TopologyByExample.Spaces.RankedTraceImagesRegular
public import TopologyByExample.Spaces.RankedTraceLocalConnection
public import TopologyByExample.Spaces.RankedTracePaths
public import TopologyByExample.Spaces.RankedTraceSymmetry
public import TopologyByExample.Spaces.RankedTraceTight
public import TopologyByExample.Spaces.RankedTraceUniversal
public import TopologyByExample.Spaces.RankedTraceWeight
public import TopologyByExample.Spaces.TraceSeqTransfer

/-!
# Analytic trace extensions

Profiles for five refinements of the trace and consequences of the general results.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

open Cardinal Cardinals

theorem preconnected : PreconnectedSpace (Space r) :=
  connected.toPreconnectedSpace

theorem weight_bound [FirstCountableTopology X] : WeightAtMostContinuum (Space r) :=
  weight_le_continuum_iff.mp weight_upper

theorem character_weight (hr : Continuous r) [FirstCountableTopology X] (hn : ¬ CompactSpace X) :
    character (Space r) = 𝔠 ∧ weight (Space r) = 𝔠 :=
  ⟨((character_le_weight _).trans weight_upper).antisymm (character_lower hr hn),
    weight_upper.antisymm ((character_lower hr hn).trans (character_le_weight _))⟩

theorem no_hl (hr : Continuous r) (hn : ¬HereditarilyLindelofSpace X) :
    ¬ HereditarilyLindelofSpace (Space r) :=
  mt (hl_iff hr).mp hn

/-- A decreasing grading into the dual of the countable ordinals. -/
noncomputable def reverseGrade : Branch → OmegaOneᵒᵈ := OrderDual.toDual ∘ grading

theorem rev_no_separable : ¬ SeparableSpace (Graded reverseGrade) :=
  Graded.no_separable onto

theorem ascending_no_lindelof : ¬ LindelofSpace (Graded grading) := Graded.no_lindelof onto

omit [TopologicalSpace X] in
theorem nontrivial : Nontrivial (Space r) := out.symm.injective.nontrivial

omit [TopologicalSpace X] in
theorem nonempty : Nonempty (Space r) := ⟨out.symm 0⟩

theorem code_profile : IsClosedEmbedding code ∧
    ∀ a b n, First a b n → |code a - code b| ∈ Icc (scale n / 2) (2 * scale n) :=
  ⟨code_continuous.isClosedEmbedding code_injective, fun _ _ _ h ↦ ⟨h.lower, near h.1⟩⟩

theorem capped_profile : LindelofSpace (Graded cap) ∧ HereditarilySeparableSpace (Graded cap) ∧
    ¬HereditarilyLindelofSpace (Graded cap) :=
  ⟨Graded.capped_cover, Graded.capped_hs, Graded.capped_no_hl⟩

theorem binary_profile : HereditarilyLindelofSpace (Graded binary) ∧
    HereditarilySeparableSpace (Graded binary) ∧ ¬CompactSpace (Graded binary) :=
  ⟨Graded.binary_hl, Graded.binary_hs, Graded.binary_not_compact⟩

theorem graded_base {I : Type} [LinearOrder I] (a : Branch → I) :
    Continuous (Graded.forget a) ∧ FirstCountableTopology (Graded a) :=
  ⟨Graded.continuous a, inferInstance⟩

theorem acts (r : X ≃ Branch) (g : Motion) :
    ∃ u : Space r ≃ₜ Space r, ∀ x, out (u x) = g.val (out x) :=
  ⟨lift r g, fun _ ↦ rfl⟩

theorem lines (r : X ≃ Branch) :
    ∃ h : ℝ ≃ Space r, Continuous h.symm ∧
      ∀ W : Set (Space r), IsOpen W → W.Nonempty →
        ∃ U : Set ℝ, IsOpen U ∧ U.Nonempty ∧ h.symm ⁻¹' U ⊆ W :=
  ⟨out.symm, continuous_out, fun _ ↦ inside⟩

end TopologyByExample.RankedTrace
