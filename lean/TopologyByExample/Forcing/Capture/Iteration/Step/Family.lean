/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Code
public import TopologyByExample.Forcing.Definability.ChoiceTables

/-!
# Collecting families of open names

For each possible letter, the relevant event is specified by an
internal open code. Uniform definability of the columns suffices
to collect all these codes into a single word name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureEvents

variable {M : CTM.{u}} {H T : ZFSet.{u}}

/-- Pack a family of open event codes into a function on the alphabet. -/
theorem pack {P : ForcingPoset M.carrier} {g : ZFSet.{u} → ZFSet.{u}}
    (hH : H ∈ M.carrier) (hT : T ∈ M.carrier) (hg : ∀ a ∈ H, Code P T (g a))
    (hd : Definable3 M.carrier fun a p t ↦ At (g a) p t) :
    ∃ D ∈ M.carrier, ∀ a ∈ H, apply D a = g a :=
  exists_relation_table hH P.P_mem hT (fun i _ ↦ g i) (fun _ ha ↦ (hg _ ha).mem)
    (fun _ ha ↦ (hg _ ha).sub) hd (fun _ _ _ _ _ _ ↦ Iff.rfl)

end TopologyByExample.Forcing.CaptureStep
