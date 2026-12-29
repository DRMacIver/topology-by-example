/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Joint
public import TopologyByExample.Forcing.Tracked.Persists
public import TopologyByExample.Forcing.CompactChains.Order
import TopologyByExample.Forcing.Tracked.TrackFree
import TopologyByExample.Forcing.Tracked.Descend.Result
import TopologyByExample.Forcing.Tracked.Closed

/-!
# The jointly prepared point stage

Transfer along the coding of the preparatory forcing. Its countable
closure keeps the assumptions on the tracked space and the ultrafilter
list. If there is still no free sequence, the track argument applies
in that extension, giving the simultaneous closure required for the
second forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel TreePoset FarRelationRows CompactPoints

open CompactPoints.Cells

variable {T : Space.{u}} {N : CTM.{u}} {Q : ForcingPoset N.carrier} {H : Set ZFSet.{u}}

/-- The preparatory forcing supplies jointly prepared levels if the free
sequence is still absent. -/
theorem prepared_joint (A : Preparation Q) (hCH : CHIn N.carrier) (hT : T.Good N.carrier)
    (hc : T.Close N.carrier) (hl : T.Persists N.carrier) (hH : IsGeneric Q H)
    (hn : NoFree (N.extend Q hH).carrier A.R) :
    ∃ k I, Prepared (N.extend Q hH).carrier A.R k I ∧
      Joint (N.extend Q hH).carrier T A.R k I := by
  obtain ⟨H', hH', he⟩ := A.copy.exists_extend hH
  have key {U U' : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel U'] (e : U = U')
      (h : NoFree U A.R → ∃ k I, Prepared U A.R k I ∧ Joint U T A.R k I) :
      NoFree U' A.R → ∃ k I, Prepared U' A.R k I ∧ Joint U' T A.R k I := e ▸ h
  refine key he (fun hn' ↦ ?_) hn
  have hP := descend_isCountablyClosed A.start.points A.start.mem A.start.ultra A.start.noFree
  have hw : realsIn (N.extend _ hH').carrier = realsIn N.carrier :=
    countablyClosed_powersetIn_omega_eq N _ hP hH'
  have hT' := hl.of_closed hP hH'
  have hc' := close_of_closed hT hc hP hH'
  have hz := subset_genericExtension _ hH'.one_mem A.start.mem
  have hu := reachesUltra hT' hc' (PointList.extend A.start.points hP hH') hn' hz
    (isUltra_iff hw A.start.ultra)
  exact ⟨A.k, exists_joint hCH A.start.points A.start.mem A.start.ultra A.start.away
    A.start.noFree hH' hT hT' hc' hn' hu⟩

end TopologyByExample.Forcing.Tracked
