/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Separable
import all TopologyByExample.Theorems.AlphaMoving.Quotients

/-!
# The hierarchy of restrictions on proper image tests

For the third and fourth properties nothing is lost even with
sequence tests. For the second one can stop at separable fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {k : Kind}

theorem SeparableImages.metric (h : SeparableImages k X) : MetricImages k X := by
  intro Y _ f hp hm
  refine h _ _ hp fun y ↦ ?_
  have := hm y
  have : CompactSpace (f ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp (hp.proper.isCompact_preimage isCompact_singleton)
  infer_instance

variable [T2Space X]

theorem MetricImages.countable (h : MetricImages k X) : CountableImages k X := by
  intro Y _ f hp hc
  refine h _ _ hp fun y ↦ ?_
  have := hc y
  have : CompactSpace (f ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp (hp.proper.isCompact_preimage isCompact_singleton)
  have : SecondCountableTopology (f ⁻¹' {y}) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  infer_instance

theorem CountableImages.sequence (h : CountableImages k X) : SequenceQuotients k X := by
  intro x z hz
  let D := insert x (range z)
  have hc : Countable D := (countable_range z).insert _
  have : CompactSpace D := isCompact_iff_compactSpace.mp hz.isCompact_insert_range
  have : SecondCountableTopology D :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  exact (fibreImages_iff (C := fun A _ ↦ Countable A) (fun _ ↦ inferInstance)).mp h D
    hz.isCompact_insert_range inferInstance hc x (mem_insert _ _)

theorem fibre_hierarchy (X : Type*) [TopologicalSpace X] [T2Space X] (k : Kind) :
    (ProperImages k X → SeparableImages k X) ∧ (SeparableImages k X → MetricImages k X) ∧
    (MetricImages k X → CountableImages k X) ∧ (CountableImages k X → Motion.Level X k) ∧
    (Motion.Level X k → Space k X) :=
  ⟨ProperImages.restrict, SeparableImages.metric, MetricImages.countable,
    fun h ↦ Motion.sequence_iff.mp h.sequence, (Motion.hierarchy X).2.2.2.2 k⟩

theorem fibre_lower (hk : k = .three ∨ k = .four) :
    [ProperImages k X, SeparableImages k X, MetricImages k X, CountableImages k X,
      Motion.Level X k].TFAE := by
  obtain ⟨h₁, h₂, h₃, h₄, _⟩ := fibre_hierarchy X k
  tfae_have 1 → 2 := h₁
  tfae_have 2 → 3 := h₂
  tfae_have 3 → 4 := h₃
  tfae_have 4 → 5 := h₄
  tfae_have 5 → 1 := (Motion.proper_iff hk).mpr
  tfae_finish

end TopologyByExample.Alpha
