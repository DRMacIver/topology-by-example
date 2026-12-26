/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.CalendarProfile
public import TopologyByExample.Forcing.Capture.Steps.Wide.GraphGround
public import TopologyByExample.Forcing.Capture.Steps.Wide.GraphService
public import TopologyByExample.Forcing.Capture.Steps.Wide.Rules
public import TopologyByExample.Forcing.Constructible.Axioms

/-!
# An uncountable Q-set and the Souslin hypothesis with large splitting number

First prepare the wide iteration, then force with the iteration chosen
by the ground calendar. The same localized sequence supplies the
coding and prediction stages and disposes of every possible Souslin
tree. Retain the two-step forcing history for use over other grounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel
open CaptureIteration CaptureWide CaptureTraces

/-- Over any ground satisfying diamond and small power at the first uncountable
ordinal, the two forcing steps give the desired model. -/
theorem history_capture_qset_noTree {M : CTM.{u}} (hd : DiamondIn M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) :
    ∃ N : CTM.{u}, (withQSet false true true false true false false true).Holds N.carrier ∧
      Nonempty (CTM.History M N) := by
  obtain ⟨X, S, d, h, hf, hb, ⟨D⟩, ⟨P⟩, cal⟩ := graph_ground hd hp
  obtain ⟨m, hm⟩ := exists_numbering M.carrier
  have r := graph_service D P hb hm
  exact (r.rules h.ch cal.mem).history D P (comparisonSpace_mem aleph2In_mem true)
    (parameters_mem cal.labels cal.mem r.parameter) h.mem (Full.initial h hf) h.localizes cal h.ch

/-- The Q-set profile with large splitting and bounding numbers and no Souslin tree. -/
theorem realised_capture_qset_noTree :
    (withQSet false true true false true false false true).Realised.{u} := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨N, h, -⟩ := history_capture_qset_noTree hd
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
  exact ⟨N, h⟩

end TopologyByExample.Forcing.UniverseProfile
