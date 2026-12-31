/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointDenseImages

/-!
# Endpoint evaluation with prescribed parameters

An isotopy fixed outside U and on Q keeps an arc inside U. It
preserves the full set of parameters at which the arc meets Q,
including the values at those parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [MetricSpace X]

/-- The arc b lies in U and meets Q exactly at the parameters S,
where its values agree with p. -/
@[expose] def MeetsAt (U Q : Set X) (S : Set I) (p : I → X) (b : I → X) : Prop :=
  range b ⊆ U ∧ (∀ s, b s ∈ Q ↔ s ∈ S) ∧ EqOn b p S

namespace MeetsAt

variable {U Q : Set X} {S : Set I} {p b : I → X}

theorem move (hb : MeetsAt U Q S p b) {F : Isotopy X}
    (hf : F ∈ Isotopy.supportedIn (U ∩ Qᶜ)) :
    MeetsAt U Q S p (F.map 1 ∘ b) := by
  have hout (s) (hs : s ∈ S) : F.map 1 (b s) = b s :=
    hf 1 _ fun h ↦ h.2 ((hb.2.1 s).mpr hs)
  refine ⟨range_subset_iff.mpr fun s ↦ ?_, fun s ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
    fun s hs ↦ (hout s hs).trans (hb.2.2 hs)⟩
  · exact Isotopy.mapsTo_supportedIn (H := F)
      (fun t x hx ↦ hf t x fun h ↦ hx h.1) 1 (hb.1 (mem_range_self s))
  · have heq := (F.map 1).injective (hf 1 (F.map 1 (b s)) (fun h' ↦ h'.2 h))
    change F.map 1 (b s) ∈ Q at h
    rw [heq] at h
    exact (hb.2.1 s).mp h
  · rw [Function.comp_apply, hout s h]
    exact (hb.2.1 s).mpr h

variable {c : C(I, X)}

/-- Endpoint evaluation with values in the space of continuous maps
agreeing with the prescribed parameters. -/
@[expose] def evaluation (hc : MeetsAt U Q S p c)
    (F : Isotopy.supportedIn (U ∩ Qᶜ)) : {g : C(I, X) // EqOn g p S} :=
  ⟨Isotopy.endOn _ c F, (hc.move F.property).2.2⟩

theorem continuous_evaluation [CompactSpace X] (hc : MeetsAt U Q S p c) :
    Continuous hc.evaluation :=
  (Isotopy.continuous_endOn _ c).subtype_mk _

end MeetsAt

end TopologyByExample.FixedPointIndex
