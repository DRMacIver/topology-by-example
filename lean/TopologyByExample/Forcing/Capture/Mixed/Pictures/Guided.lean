/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Stage
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset

/-!
# Recognising a marking stage

A stage may use different marking orders in different extensions. Its guide and
the family of trees need only exist in each such extension. Choosing them
externally suffices to apply the uniform reservation argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open NoNewReals

/-- A marking poset guided by a ccc forcing adding no countable sets of old elements. -/
def CaptureMarks.Guided (M : CTM.{u}) (R : ForcingPoset M.carrier) : Prop :=
  ∃ Q : ForcingPoset M.carrier, ∃ A, ∃ h : CaptureMarks.Sound Q A,
    CaptureMarks.Quiet Q ∧ R = CaptureMarks.poset Q h.mem

namespace CaptureLift

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {R : ForcedPosetData M P}
  {C θ θ' K N g : ZFSet.{u}}

/-- The interpreted second forcing is a sound marking order. -/
def Marking (R : ForcedPosetData M P) :=
  ∀ G, ∀ hg : IsGeneric P G, CaptureMarks.Guided (M.extend P hg) (R.eval hg)

/-- Interpret a marking order from a name for its set of conditions and two
countable submodels containing the parameters. -/
theorem Marking.scope (hr : Marking R) (hf : CaptureMarks.Quiet P)
    (hc : IsName P.P C) (hv : ∀ G (hg : IsGeneric P G), val G C = (R.eval hg).P)
    (hK : Base P C θ K) (hN : Base P C θ' N) (hi : K ∈ N)
    (hu : CaptureMarks.tablesIn M.carrier K ∈ N) (ht : MeetsDense P K g) :
    ∃ S : CaptureMarks.Scope P C θ θ' K N g,
      ∀ G (hg : Suits P K N g G), R.eval hg.generic = S.order hg := by
  unfold Marking CaptureMarks.Guided at hr
  choose Q A hs he hq using hr
  have hval (G) (hg : IsGeneric P G) : val G C = CaptureMarks.conditions (Q G hg) (A G hg) := by
    rw [hv G hg, hq G hg]
    rfl
  exact ⟨⟨⟨hf, hc, Q, A, hs, he, hval⟩, hK, hN, hi, hu, ht⟩, fun _ hg ↦ hq _ hg.generic⟩

end CaptureLift

end TopologyByExample.Forcing
