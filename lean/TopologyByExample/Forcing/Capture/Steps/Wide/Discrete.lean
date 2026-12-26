/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.SeedQuotient
public import TopologyByExample.Forcing.Capture.Steps.Wide.AtomicCover
public import TopologyByExample.Forcing.Capture.Steps.Wide.Localizing
public import TopologyByExample.Forcing.Capture.Steps.Branch.Chain

/-!
# Countable discrete choices in the localization induction

In particular this allows a redundant stage at which all guide
indices represent the same choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.Localizing

open TransitiveModel CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {j f X Y : ZFSet.{u}}
  {I : C.Iter f (insert j j)}

/-- A discrete seed on a countable order supplies the successor case. -/
theorem discrete {P : ForcingPoset M.carrier} {S : Seed P true}
    (h : Localizing I.prev X) (p : Presentation I X) (hd : S.Discrete)
    (hf : apply f j = S.row C j) (hc : IsCountableIn M.carrier P.P) :
    Preserved I X ∧ CaptureStep.LocalEstimate I X := by
  have hi := CaptureBranch.successor_ccc I h.here.ccc fun _ hg ↦ S.quotient_ccc I hf hg hc
  have ha := hd.atomic (J := I) hf
  exact ⟨h.here.atomic p hi (S.mixes hf) ha (hd.cover hf h.here.safe.stable),
    ha.estimate p.vertices⟩

/-- Choosing an element of a countable set preserves localization. -/
theorem selector {hy : Y ∈ M.carrier} {S : Seed (Lottery.selector hy) true}
    (h : Localizing I.prev X) (p : Presentation I X) (hd : S.Discrete)
    (hf : apply f j = S.row C j) (hc : IsCountableIn M.carrier Y) :
    Preserved I X ∧ CaptureStep.LocalEstimate I X :=
  h.discrete p hd hf (isCountableIn_insert hy hy hc)

end TopologyByExample.Forcing.CaptureWide.Localizing
