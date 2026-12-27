/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Run
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Present

/-!
# Serving every request of the two schedules

A prediction task can always be met. For the combined schedule
localization at the prefix also ensures that the parameters for
coding subsets of the graph family remain valid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureModels

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureFrame CaptureFormula CaptureBorel
open CreatureQSet

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k f p q r a b s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {V : Set ZFSet.{u}} [TransitiveModel V] {aux : Auxiliary.{u}}

/-- A criterion together with existence at prefixes suffices to
run either of the schedules. -/
theorem runs (s : Source.{u}) (K : s.base.Calendar T d) (hz : Z ∈ s.middle.carrier)
    (a : Criterion s.middle s.X S (jobs aux) Z)
    (serve : ∀ V : Set ZFSet.{u}, ∀ [TransitiveModel V],
      Present s.middle.carrier V s.X S → ∀ j W, W ∈ V →
      ∃ U ∈ V, Narrow.IsUltra V U ∧ Stage aux V U Z j W) :
    s.Runs aux Z d := by
  have o := origin s.generic isOrdinal_aleph2In s.setup
  refine ⟨?_, fun _ B _ hg ↦ CaptureWords.localizesIn a o B hg⟩
  intro j hj f B G hg
  have h := present a o B (s.length ▸ hj) hg
  exact serve _ h j _ (((K.schedule hz).name B.iter hj).value hg)

/-- Readiness and preservation for the pure prediction schedule. -/
theorem idle_runs (s : Source.{u}) (S : ZFSet.{u}) (hb : Base s.middle.carrier s.X S)
    (D : s.Parameters S) (d : ZFSet.{u}) (K : s.base.Calendar speeds d) :
    s.Runs idle (D.token ∅) d := by
  refine runs s K (D.token_mem (empty_mem _)) (criterion hb D (empty_mem _)) ?_
  intro V _ h j W hw
  exact D.serve_idle (j := j) h.sub h.one h.gen (h.base.frame h.sections)
    (h.base.stored h.ch) h.configurations hw

/-- Readiness and preservation for the schedule with graph coding. -/
theorem graph_runs (s : Source.{u}) (S : ZFSet.{u}) (hb : Base s.middle.carrier s.X S)
    (D : s.Parameters S) (P : Params s.middle.carrier) (d : ZFSet.{u})
    (K : s.base.Calendar (requests s.middle.carrier) d) :
    s.Runs graph (D.token (D.graphs P)) d := by
  refine runs s K (D.token_mem (D.graphs_mem P)) (criterion hb D (D.graphs_mem P)) ?_
  intro V _ h j W hw
  exact D.serve_graph (j := j) h.sub h.one h.gen (h.base.frame h.sections)
    (h.base.stored h.ch) h.configurations hw (valid P h.sub h.one h.reals)

end TopologyByExample.Forcing.CaptureModels
