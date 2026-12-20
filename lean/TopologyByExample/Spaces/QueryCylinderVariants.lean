/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.QueryCylinder
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Independent choices for coherent core-compact examples

Starting from the query cylinder hyperspace, sums with the real line and with
the Scott chain ω + 1 control countability and Tᴅ. Adjoining a greatest or a least
point controls the Baire property and compactness. The point adjunctions parallel
the reductions directed by Evgenii Pavlov.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.QueryCylinder

private def Example (c d k b : Prop) : Prop :=
  ∃ Y : Type, ∃ _ : TopologicalSpace Y,
    T0Space Y ∧ SecondCountableTopology Y ∧ CoherentSpace Y ∧ CoreCompactSpace Y ∧
    ¬ LocallyCompactSpace Y ∧ ¬ DSpace Y ∧ ¬ ScottTopologySpace Y ∧
    (Countable Y ↔ c) ∧ (TDSpace Y ↔ d) ∧ (CompactSpace Y ↔ k) ∧ (BaireSpace Y ↔ b)

private theorem initial : Example True True False False :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    not_locallyCompactSpace, not_dSpace, not_scottTopologySpace,
    iff_true_intro inferInstance, iff_true_intro inferInstance,
    iff_false_intro not_compactSpace, iff_false_intro not_baireSpace⟩

private theorem add {c d : Prop} (h : Example c d False False)
    (Z : Type) [TopologicalSpace Z] [T0Space Z] [SecondCountableTopology Z]
    [CoherentSpace Z] [CoreCompactSpace Z] :
    Example (c ∧ Countable Z) (d ∧ TDSpace Z) False False := by
  obtain ⟨Y, _, _, _, _, _, hl, hn, hs, hc, hd, hk, hb⟩ := h
  exact ⟨Y ⊕ Z, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    fun e ↦ hl (locallyCompactSpace_sum_iff.mp e).1, fun e ↦ hn (dSpace_sum_iff.mp e).1,
    fun e ↦ hs (scottTopologySpace_sum_iff.mp e).1,
    countable_sum_iff.trans (and_congr_left' hc),
    tdSpace_sum_iff.trans (and_congr_left' hd),
    iff_false_intro fun _ ↦ hk.mp (IsClosedEmbedding.inl (Y := Z)).compactSpace,
    iff_false_intro fun _ ↦ hb.mp (IsOpenEmbedding.inl (Y := Z)).baireSpace⟩

private theorem choose_countable (c : Prop) : Example c True False False := by
  by_cases h : c
  · rw [propext (iff_true_intro h)]
    exact initial
  have : TDSpace ℝ := tdSpace_of_t1Space
  have : CoreCompactSpace ℝ := coreCompactSpace_of_locallyCompactSpace
  have : CoherentSpace ℝ := ⟨fun _ _ h _ h' _ ↦ h.inter_right h'.isClosed⟩
  have hn : ¬ Countable ℝ := not_countable
  simpa only [true_and, hn, ‹TDSpace ℝ›, h] using add initial ℝ

private theorem choose_td (c d : Prop) : Example c d False False := by
  by_cases h : d
  · rw [propext (iff_true_intro h)]
    exact choose_countable c
  simpa only [NatTopScottSpace.instCountable, and_true, true_and,
    NatTopScottSpace.not_tdSpace, h] using add (choose_countable c) NatTopScottSpace

private theorem choose_baire (c d b : Prop) : Example c d False b := by
  by_cases h : b
  · obtain ⟨Y, _, _, _, _, _, hl, hn, hs, hc, hd, hk, _⟩ := choose_td c d
    exact ⟨ClosedExtension Y, inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, fun e ↦ hl (ClosedExtension.locallyCompactSpace_iff.mp e),
      fun e ↦ hn (ClosedExtension.dSpace_iff.mp e),
      fun _ ↦ hs ClosedExtension.scottTopologySpace_of_closedExtension,
      ClosedExtension.countable_iff.trans hc, ClosedExtension.tdSpace_iff.trans hd,
      ClosedExtension.compactSpace_iff.trans hk, iff_of_true inferInstance h⟩
  rw [propext (iff_false_intro h)]
  exact choose_td c d

/-- Countability, Tᴅ, compactness and the Baire property can be specified independently
among second countable coherent core-compact T₀ spaces lacking local compactness, the
d-space property and the Scott topology. -/
theorem exists_variants (c d k b : Prop) :
    ∃ Y : Type, ∃ _ : TopologicalSpace Y,
      T0Space Y ∧ SecondCountableTopology Y ∧ CoherentSpace Y ∧ CoreCompactSpace Y ∧
      ¬ LocallyCompactSpace Y ∧ ¬ DSpace Y ∧ ¬ ScottTopologySpace Y ∧
      (Countable Y ↔ c) ∧ (TDSpace Y ↔ d) ∧ (CompactSpace Y ↔ k) ∧ (BaireSpace Y ↔ b) := by
  change Example c d k b
  by_cases h : k
  · obtain ⟨Y, _, _, _, _, _, hl, hn, hs, hc, hd, _, hb⟩ := choose_baire c d b
    exact ⟨OpenExtension Y, inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, fun e ↦ hl (OpenExtension.locallyCompactSpace_iff.mp e),
      fun e ↦ hn (OpenExtension.dSpace_iff.mp e),
      fun e ↦ hs (OpenExtension.scottTopologySpace_iff.mp e),
      OpenExtension.countable_iff.trans hc, OpenExtension.tdSpace_iff.trans hd,
      iff_of_true inferInstance h, OpenExtension.baireSpace_iff.trans hb⟩
  rw [propext (iff_false_intro h)]
  exact choose_baire c d b

end TopologyByExample.QueryCylinder
