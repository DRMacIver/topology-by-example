/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects

/-!
# Pure projection of configuration tests

Checking the projection on every chart reduces the problem to the
projection on finite powers. The two events are equivalent column by
column even though the pullbacks may have different open codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel CaptureFrame CaptureVertices CaptureTraces CaptureRank
open CaptureIteration CaptureIteration.Plan CaptureEvents

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {S X E f i j : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}

/-- Borel preservation on every finite power implies Borel preservation on
configuration parameters, with no assumption on the arity of the latter. -/
theorem project_configuration (hi : i ⊆ j) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hp : ∀ m ∈ ZFSet.omega.{u}, Projects I J X m)
    (he : Named J.augmented S (tests M.carrier X S) E) :
    Named I.augmented S (tests M.carrier X S) (C.rho f i j S E) := by
  have hc := I.rho_code J h.mem_S he.mem
  refine (configuration_iff h hs).mpr ⟨hc, fun G hg ↦ ?_⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hw := h.lift hv
  refine hw.mem_tests.mpr ⟨eval_mem hg h.mem_S hc.mem, ZFSet.sep_subset, fun m hm b hb ↦ ?_⟩
  rw [← h.absolute hw hm] at hb
  have hv' := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ h.mem_X _ hv'
  have hb' := he.chart h hs hm hb
  refine ((hp m hm _ hb').happens h.mem_X hm hg).of_iff fun t hu ↦ ?_
  rw [tuples_ext hv h.mem_X hm] at hu
  exact (I.rho_iff J hi hg ht hu hb'.toCode h.mem_S (h.value hv' hb hu) he.toCode
    (fun _ hh ↦ happens_pull hh hu)).trans hc.eval_iff.symm

end TopologyByExample.Forcing.CaptureLocate
