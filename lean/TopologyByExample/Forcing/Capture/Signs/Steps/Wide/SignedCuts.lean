/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.SignedMarkers
public import TopologyByExample.Forcing.Capture.Iteration.Wide.LocalPresent
public import TopologyByExample.Forcing.Capture.Interface.LocalizedSequence

/-!
# Testing the signs at a proper cut

CH and the localization conclusions hold in the extension by this
cut. It remains to compare the grades in the model carrying the
generic pattern and the model lifted by the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureFrame CaptureSmall
open CaptureSmall.Check Capture.Trace Elementary GuidedIter

variable {M : CTM.{u}} {i B Z X S U r f A T σ : ZFSet.{u}} {α : Requirement.{u}}
  {G H : Set ZFSet.{u}}

/-- At a given proper cut only the transfer of grades needs verification. -/
theorem LocalizedSequence.splitsAt (hi : i ∈ aleph2In M.carrier)
    {hg : IsGeneric (prep (trans aleph2In_mem hi) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hi) α B Z X f)
    (hh : IsGeneric s.iter.poset H) (hCH : CHIn M.carrier)
    (b : Base M.carrier X S) (rows : Origin.Rows M.carrier S (tests M.carrier X S) r U)
    (hσ : σ ∈ M.carrier) (hst : IsStationaryIn M.carrier σ)
    (ha : A ∈ (M.extend _ hg).carrier) (ht : T ∈ ((M.extend _ hg).extend _ hh).carrier)
    (transfer : ∀ θ, ∀ a : GoodModel M (trans aleph2In_mem hi) hg θ,
      a.height ∈ σ → ForcingModel s.iter.poset θ a.K → A ∈ a.K → r ∈ a.K →
      T ∈ genericSubmodel s.iter.poset a.K H →
      Graded S (tests M.carrier X S) (a.K ∩ tests M.carrier X S) S (apply U a.height) →
      let C := tests ((M.extend _ hg).extend _ hh).carrier X S
      ∃ Y, ZFSet.omega ⊆ Y ∧
        Graded S C (genericSubmodel s.iter.poset a.K H ∩ C) Y (apply U a.height)) :
    SplitsAt ((M.extend _ hg).extend _ hh).carrier U := by
  have hv : ClosedOver M (M.extend _ hg) :=
    ⟨_, chain_prep (trans aleph2In_mem hi), _, hg, rfl⟩
  exact rows.splitsAt hσ hst s.localizing.here.ccc hh
    (s.localizing.present hv.fixed hCH hi b hh)
    ha ht transfer

end TopologyByExample.Forcing.CaptureWide
