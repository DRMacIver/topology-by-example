/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Requests
public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionStep

/-!
# Node filters for the coding stages

The guide can impose all coding and localization requests and carry an
additional family of tasks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}


variable {M : Set ZFSet.{u}} [TransitiveModel M] {L x Y U J : ZFSet.{u}}
  {Δ : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The two properties of a node ultrafilter used for coding. -/
structure Codes (V : Set ZFSet.{u}) [TransitiveModel V] (L x Y U : ZFSet.{u}) : Prop where
  /-- Places of the letters tend to infinity. -/
  high : ∀ n ∈ ZFSet.omega, Large U (Later L n)
  /-- The sign selected by the indexed column agrees with the given set. -/
  right : ∀ α ∈ aleph1In V, Large U (Right L x Y α)

namespace Data

variable (h : Data V L x Y)

include h in
/-- Meet the coding requirements and any additional tasks. -/
theorem node_tasks (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hΔ : Tasks V J Δ) :
    ∃ U, NodeFilter M V S B U ∧ Codes V L x Y U ∧
      Meets S B (PositiveFor V L x Y) (realized S B U) J Δ := by
  obtain ⟨I, hi⟩ := h.presents hs.domain F.alg.toDomain
  obtain ⟨U, hu, hh, hm⟩ := guide_lists hmv F hs (h.positive hmv F hs hl) hi
    (h.addsLists hmv F hs hl) (h.scheme F hs) (escapes L F.alg.toDomain) hΔ
  exact ⟨U, ⟨hu.mem, hu.ultra, hu.limits, hh⟩, ⟨fun _ hn ↦ hu.initial _ (F.alg.nat hn),
    fun _ hα ↦ h.guide_right hα hu⟩, hm⟩

include h in
/-- A filter at a coding node. -/
theorem node (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) :
    ∃ U, NodeFilter M V S B U ∧ Codes V L x Y U := by
  obtain ⟨U, hu, hc, -⟩ := h.node_tasks hmv F hs hl (decision_tasks F hs)
  exact ⟨U, hu, hc⟩

end Data

end TopologyByExample.Forcing.CaptureSmall
