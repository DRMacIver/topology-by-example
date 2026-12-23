/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSchedule.Covering
public import TopologyByExample.Forcing.CaptureFrame.Seeds
import TopologyByExample.Forcing.CaptureFrame.Frame

/-!
# Choosing the data for a scheduled iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

open CaptureFrame CaptureFormula CreatureQSet

namespace Source

variable (s : Source.{u}) {S : ZFSet.{u}} {L : Auxiliary.{u}}

/-- The fixed parameters over the configuration space of the prepared model. -/
abbrev Parameters (S : ZFSet.{u}) :=
  Data s.middle.carrier S s.X (seeds s.middle.carrier s.X S)

/-- There is a configuration space and a choice of all needed parameters. -/
theorem data :
    ∃ S, Base s.middle.carrier s.X S ∧ Nonempty (s.Parameters S) := by
  have h := s.prepared
  obtain ⟨S, hb⟩ := exists_base h.mem h.reals
  obtain ⟨f, hf, -, hs⟩ := h.indexed
  have hi := hasInjectionIn_of_hasSurjectionIn h.mem aleph1In_mem ⟨f, hf, hs⟩
  obtain ⟨r, hr⟩ := Capture.exists_recoding h.mem h.reals hi h.uncountable
  exact ⟨S, hb, CaptureFormula.data hb.mem_S hb.seeds_mem hr⟩

/-- The two preservation inputs for the iteration construction and the final covering. -/
structure Runs (L : Auxiliary.{u}) (Z d : ZFSet.{u}) : Prop where
  /-- The requirements can be met in each prefix extension. -/
  ready : s.base.Ready (jobs L) Z d
  /-- A completed iteration localizes functions with the ground bounds. -/
  localizes : ∀ f, ∀ B : s.base.Built (jobs L) Z d f s.base.κ,
    ∀ G, ∀ hG : IsGeneric B.iter.poset G, LocalizesIn (widths s.middle.carrier)
      (Bound s.middle.carrier) s.middle.carrier (s.middle.extend _ hG).carrier

/-- In the presence of these inputs one can construct the whole iteration and
obtain a small covering by meagre sets. -/
theorem build (D : s.Parameters S) (hZ : Z ∈ s.middle.carrier) (K : s.base.Calendar T d)
    (h : s.Runs L (D.token Z) d) :
    ∃ f, ∃ B : s.base.Built (jobs L) (D.token Z) d f s.base.κ,
      ∃ G, ∃ hG : IsGeneric B.iter.poset G,
        MeagreCoveringEqAleph1In (s.middle.extend _ hG).carrier := by
  obtain ⟨f, B⟩ := (K.schedule (D.token_mem hZ)).construct s.prepared.ch
    (fun _ h ↦ s.length ▸ h) s.ccc h.ready
  obtain ⟨G, hG, -⟩ := exists_generic s.middle B.iter.poset B.iter.poset.one_mem_P
  exact ⟨f, B, G, hG, B.iter.covering s.prepared.ch s.ccc hG (h.localizes f B G hG)⟩

/-- Supply of the preservation inputs for the function schedule. -/
def IdleRuns : Prop :=
  ∀ (s : Source.{u}) (S : ZFSet.{u}), Base s.middle.carrier s.X S →
    ∀ (D : s.Parameters S) (d : ZFSet.{u}), s.base.Calendar speeds d →
      s.Runs idle (D.token ∅) d

/-- Supply of the preservation inputs for both kinds of tasks. -/
def GraphRuns : Prop :=
  ∀ (s : Source.{u}) (S : ZFSet.{u}), Base s.middle.carrier s.X S →
    ∀ (D : s.Parameters S) (P : Params s.middle.carrier) (d : ZFSet.{u}),
      s.base.Calendar (requests s.middle.carrier) d →
      s.Runs graph (D.token (D.graphs P)) d

end Source

end Plan

end TopologyByExample.Forcing.CaptureIteration
