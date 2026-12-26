/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Names

/-!
# A discrepancy bound at one guide

At a fixed guide, one list must work simultaneously at every
parameter. For any particular parameter and any list omitting only
finitely many relevant entries, a condition at the guide ensures
that every letter outside this replacement list can itself be
forced at the same guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureLists CaptureEvents PartitionForcing
open Capture.Trace (Alphabet Budget)

/-- The one-guide estimate intrinsic to a forcing order. The predicate
`R` specifies which conditions are recognized by the guide. -/
def GuideEstimate (M : Set ZFSet.{u}) [TransitiveModel M] {V : CTM.{u}}
    (Q : ForcingPoset V.carrier) (X : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ c, Budget M c → ∀ Y H, Alphabet M Y H →
    ∀ E, Names Q X m H E → ∃ L, Slim V.carrier Y c L ∧
      ∀ t ∈ tuples V.carrier X m, ∀ D, ((L ∩ H) \ D).toSet.Finite →
        ∃ p ∈ Q.P, R p ∧ ∀ K, IsGeneric Q K → p ∈ K → ∀ a ∈ H, a ∉ D →
          Happens (apply E a) K t →
            ∃ q ∈ Q.P, R q ∧ CaptureEvents.Forces Q (apply E a) q t

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}} {Q : ForcingPoset V.carrier}
  {X : ZFSet.{u}} {R S : ZFSet.{u} → Prop}

/-- It suffices to recognize all the conditions used by an estimate. -/
theorem GuideEstimate.mono (h : GuideEstimate M Q X R)
    (hs : ∀ p ∈ Q.P, R p → S p) : GuideEstimate M Q X S := by
  intro m hm c hc Y H ha E he
  obtain ⟨L, hL, hh⟩ := h _ hm _ hc _ _ ha _ he
  refine ⟨_, hL, fun t ht D hd ↦ ?_⟩
  obtain ⟨p, hp, hr, hq⟩ := hh _ ht _ hd
  refine ⟨_, hp, hs _ hp hr, fun K hk hpk a had hda hat ↦ ?_⟩
  obtain ⟨q, hq, hr, hf⟩ := hq _ hk hpk _ had hda hat
  exact ⟨_, hq, hs _ hq hr, hf⟩

end TopologyByExample.Forcing.CaptureStep
