/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Numbers
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Outcome
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Run
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Universe.Partition

/-!
# The cardinal characteristics after a scheduled iteration

Every schedule that serves the prediction tasks gives `𝔟`, `𝔰` and `non(ℳ)` above `ℵ₁`, keeps
`cov(ℳ) = ℵ₁` and refutes Borel's conjecture. Only `2^ℵ₁` depends on the ground and on the
other tasks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {f p B T Z d : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

open CaptureFormula UniverseProfile CreatureQSet

namespace Source

/-- The values of the cardinal characteristics and of Borel's conjecture, for either value of
`2^ℵ₁ > 𝔠`. -/
theorem cell (s : Source.{u}) {S : ZFSet.{u}} {L : Auxiliary.{u}}
    (D : s.Parameters S) (K : s.base.Calendar T d) (hsp : natPairs ⊆ T)
    (B : s.base.Built (jobs L) (D.token Z) d f s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric B.iter.poset G)
    (hcov : MeagreCoveringEqAleph1In (s.middle.extend _ hG).carrier)
    (p : Bool) (hp : p ↔ ¬ PowerAleph1EqContinuumIn (s.middle.extend _ hG).carrier) :
    (withTree p false true true false true false false).Cell (s.middle.extend _ hG).carrier := by
  have hb := B.not_bounding s.length s.ccc hG
  have hc := mt chIn_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hs := B.not_splitting s.length s.ccc hG
  have hB := B.not_borel D (fun _ h ↦ h) rfl s.length s.ccc hG K hsp
  constructor <;> simp [withTree, hb, hc, hd, hn, hP, hs, hB, hcov, hp]

end Source

end Plan

end TopologyByExample.Forcing.CaptureIteration
